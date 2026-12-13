package sk.pizzeria.app.Services;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.CourierOrderCardDto;
import sk.pizzeria.app.Dtos.DeliveryAddressDto;
import sk.pizzeria.app.Dtos.OrderDto;
import sk.pizzeria.app.Dtos.OrderItemDto;
import sk.pizzeria.app.Dtos.StatusOptionDto;
import sk.pizzeria.app.Entities.*;
import sk.pizzeria.app.Exceptions.EmptyCartException;
import sk.pizzeria.app.Exceptions.UnavailableItemsException;
import sk.pizzeria.app.Repositories.CartRepository;
import sk.pizzeria.app.Repositories.OrderRepository;
import sk.pizzeria.app.Repositories.StatusRepository;
import sk.pizzeria.app.Repositories.UserRepository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class OrderService {

    private static final String STATUS_NEW = "new";
    private static final int MAX_NOTE_LENGTH = 500;
    private static final int SHORT_ID_LENGTH = 8;

    private final OrderRepository orderRepository;
    private final CartRepository cartRepository;
    private final StatusRepository statusRepository;
    private final UserRepository userRepository;


    @Transactional(noRollbackFor = UnavailableItemsException.class)
    public String placeOrder(String cartId, Long userId, DeliveryAddressDto address,
                             String note, String idempotencyKey) {


        Optional<Order> existing = orderRepository.findByIdempotencyKey(idempotencyKey);
        if (existing.isPresent()) {
            return existing.get().getIdentifier();
        }

        if (cartId == null || cartId.isBlank()) {
            throw new EmptyCartException();
        }
        Cart cart = cartRepository.findWithItemsByIdentifier(cartId)
                .orElseThrow(EmptyCartException::new);
        if (cart.getItems().isEmpty()) {
            throw new EmptyCartException();
        }

        List<CartItem> unavailable = cart.getItems().stream()
                .filter(i -> !isAvailable(i))
                .toList();
        if (!unavailable.isEmpty()) {
            List<String> titles = unavailable.stream()
                    .map(this::titleOf)
                    .distinct()
                    .toList();
            cart.getItems().removeAll(unavailable);
            boolean cartDeleted = cart.getItems().isEmpty();
            if (cartDeleted) {
                cartRepository.delete(cart);
            }
            throw new UnavailableItemsException(titles, cartDeleted);
        }

        Status status = statusRepository.findBySlug(STATUS_NEW)
                .orElseThrow(() -> new IllegalStateException("Chýba status so slugom " + STATUS_NEW));
        User user = userId != null ? userRepository.getReferenceById(userId) : null;

        Order order = new Order();
        order.setUser(user);
        order.setStatus(status);
        order.setIdempotencyKey(idempotencyKey);
        order.setCustomerName(address.getCustomerName());
        order.setCustomerSurname(address.getCustomerSurname());
        order.setCustomerEmail(address.getCustomerEmail());
        order.setCustomerTelephone(address.getCustomerTelephone());
        order.setDeliveryCity(address.getDeliveryCity());
        order.setDeliveryStreet(address.getDeliveryStreet());
        order.setDeliveryHouseNumber(address.getDeliveryHouseNumber());
        order.setDeliveryZip(address.getDeliveryZip());
        order.setCustomerNote(cleanNote(note));

        BigDecimal total = BigDecimal.ZERO;
        for (CartItem ci : cart.getItems()) {
            PizzaVariant variant = ci.getPizzaVariant();
            Pizza pizza = variant.getPizza();
            Size size = variant.getSize();

            OrderItem oi = new OrderItem();
            oi.setPizzaVariant(variant);
            oi.setPizzaTitle(pizza.getTitle());
            oi.setPizzaDescription(pizza.getMainDescription());
            oi.setPizzaHtmlDescription(pizza.getHtmlDescription());
            oi.setUnitPrice(variant.getPrice());
            oi.setQuantity(ci.getQuantity());
            oi.setSizeName(size.getName());
            oi.setSizeDiameterCm(size.getDiameterCm());
            order.addItem(oi);

            total = total.add(variant.getPrice().multiply(BigDecimal.valueOf(ci.getQuantity())));
        }
        order.setTotalPrice(total);

        OrderStatusHistory history = new OrderStatusHistory();
        history.setStatus(status);
        history.setChangedBy(user);
        order.addStatusHistory(history);

        orderRepository.save(order);
        cartRepository.delete(cart);

        return order.getIdentifier();
    }

    @Transactional(readOnly = true)
    public Optional<String> findIdentifierByIdempotencyKey(String key) {
        return orderRepository.findByIdempotencyKey(key).map(Order::getIdentifier);
    }

    @Transactional(readOnly = true)
    public OrderDto getByIdentifier(String identifier) {
        Order o = orderRepository.findWithItemsByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));

        List<OrderItemDto> items = o.getItems().stream()
                .map(i -> new OrderItemDto(
                        i.getPizzaTitle(), i.getSizeName(), i.getSizeDiameterCm(),
                        i.getUnitPrice(), i.getQuantity(),
                        i.getUnitPrice().multiply(BigDecimal.valueOf(i.getQuantity()))))
                .toList();

        return new OrderDto(o.getIdentifier(), o.getCustomerName(), o.getCustomerSurname(),
                o.getCustomerEmail(), o.getCustomerTelephone(),
                o.getDeliveryStreet(), o.getDeliveryHouseNumber(),
                o.getDeliveryZip(), o.getDeliveryCity(),
                o.getCustomerNote(), o.getTotalPrice(), items);
    }


    @Transactional(readOnly = true)
    public List<CourierOrderCardDto> getCourierOrders(Long courierId, String statusSlug, String query) {
        String slug = statusSlug == null ? "" : statusSlug.trim();
        String q = query == null ? "" : query.trim();

        return orderRepository.findForCourier(courierId, slug, q).stream()
                .map(this::toCourierCard)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<StatusOptionDto> getStatusOptions() {
        return statusRepository.findAll(Sort.by("id")).stream()
                .map(s -> new StatusOptionDto(s.getSlug(), s.getName()))
                .toList();
    }

    private CourierOrderCardDto toCourierCard(Order o) {
        String id = o.getIdentifier();
        String shortId = id.length() > SHORT_ID_LENGTH
                ? id.substring(0, SHORT_ID_LENGTH).toUpperCase()
                : id.toUpperCase();

        int itemCount = o.getItems().stream()
                .mapToInt(OrderItem::getQuantity)
                .sum();

        String address = o.getDeliveryStreet() + " " + o.getDeliveryHouseNumber()
                + ", " + o.getDeliveryZip() + " " + o.getDeliveryCity();

        return new CourierOrderCardDto(
                id,
                shortId,
                o.getCustomerName() + " " + o.getCustomerSurname(),
                address,
                o.getTotalPrice(),
                itemCount,
                o.getStatus().getName(),
                o.getStatus().getSlug(),
                o.getCreatedAt()
        );
    }

    private boolean isAvailable(CartItem item) {
        PizzaVariant v = item.getPizzaVariant();
        return v != null
                && v.getDeletedAt() == null
                && v.getPizza() != null
                && v.getPizza().getDeletedAt() == null
                && v.getPrice() != null
                && item.getQuantity() != null && item.getQuantity() > 0;
    }

    private String titleOf(CartItem item) {
        PizzaVariant v = item.getPizzaVariant();
        return v != null && v.getPizza() != null ? v.getPizza().getTitle() : "Neznáma pizza";
    }

    private String cleanNote(String note) {
        if (note == null) return null;
        String t = note.trim();
        if (t.isEmpty()) return null;
        return t.length() > MAX_NOTE_LENGTH ? t.substring(0, MAX_NOTE_LENGTH) : t;
    }
}