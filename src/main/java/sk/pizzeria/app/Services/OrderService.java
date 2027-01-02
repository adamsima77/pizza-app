package sk.pizzeria.app.Services;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.*;
import sk.pizzeria.app.Entities.*;
import sk.pizzeria.app.Exceptions.EmptyCartException;
import sk.pizzeria.app.Exceptions.OrderNotCancellableException;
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

    public static final List<Integer> PAGE_SIZES = List.of(5, 10, 20, 50);

    private static final String STATUS_NEW = "new";
    private static final String STATUS_CANCELLED = "cancelled";
    private static final int MAX_NOTE_LENGTH = 500;
    private static final int SHORT_ID_LENGTH = 8;
    private static final int DEFAULT_PAGE_SIZE = 10;
    private static final int SUMMARY_MAX_ITEMS = 3;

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
    public OrderDto getByIdentifier(String identifier, Long userId) {
        Order o = orderRepository.findWithItemsByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));

        if (userId == null || o.getUser() == null || !o.getUser().getId().equals(userId)) {
            throw new org.springframework.security.access.AccessDeniedException(
                    "Nemáte oprávnenie zobraziť túto objednávku.");
        }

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

    @Transactional(readOnly = true)
    public PageDto<MyOrderCardDto> getMyOrders(Long userId, MyOrdersFilterDto filter) {
        String slug = clean(filter.getStatus());
        String q = clean(filter.getQ());
        int size = PAGE_SIZES.contains(filter.getSize()) ? filter.getSize() : DEFAULT_PAGE_SIZE;
        int page = Math.max(filter.getPage(), 1);

        Sort sort = Sort.by(Sort.Direction.DESC, "id");
        Page<Order> result = orderRepository.findForUser(userId, slug, q, PageRequest.of(page - 1, size, sort));

        if (result.getTotalPages() > 0 && page > result.getTotalPages()) {
            page = result.getTotalPages();
            result = orderRepository.findForUser(userId, slug, q, PageRequest.of(page - 1, size, sort));
        }

        List<Order> orders = result.getContent();
        if (!orders.isEmpty()) {
            orderRepository.fetchItems(orders.stream().map(Order::getId).toList());
        }

        List<MyOrderCardDto> cards = orders.stream()
                .map(this::toMyOrderCard)
                .toList();

        return new PageDto<>(cards, page, size, result.getTotalPages(), result.getTotalElements());
    }

    @Transactional
    public void cancelOrder(String identifier, Long userId) {
        Order order = orderRepository.findForUpdateByIdentifierAndUserId(identifier, userId)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));

        if (!STATUS_NEW.equals(order.getStatus().getSlug())) {
            throw new OrderNotCancellableException();
        }

        Status cancelled = statusRepository.findBySlug(STATUS_CANCELLED)
                .orElseThrow(() -> new IllegalStateException("Chýba status so slugom " + STATUS_CANCELLED));
        User user = userRepository.getReferenceById(userId);

        order.setStatus(cancelled);

        OrderStatusHistory history = new OrderStatusHistory();
        history.setStatus(cancelled);
        history.setChangedBy(user);
        order.addStatusHistory(history);
    }

    private MyOrderCardDto toMyOrderCard(Order o) {
        int itemCount = o.getItems().stream()
                .mapToInt(OrderItem::getQuantity)
                .sum();

        String summary = o.getItems().stream()
                .limit(SUMMARY_MAX_ITEMS)
                .map(i -> i.getQuantity() + "× " + i.getPizzaTitle())
                .reduce((a, b) -> a + ", " + b)
                .orElse("");
        if (o.getItems().size() > SUMMARY_MAX_ITEMS) {
            summary += ", …";
        }

        String statusSlug = o.getStatus().getSlug();

        return new MyOrderCardDto(
                o.getIdentifier(),
                shortId(o.getIdentifier()),
                o.getTotalPrice(),
                itemCount,
                summary,
                o.getStatus().getName(),
                statusSlug,
                o.getCreatedAt(),
                STATUS_NEW.equals(statusSlug)
        );
    }

    private CourierOrderCardDto toCourierCard(Order o) {
        String id = o.getIdentifier();

        int itemCount = o.getItems().stream()
                .mapToInt(OrderItem::getQuantity)
                .sum();

        String address = o.getDeliveryStreet() + " " + o.getDeliveryHouseNumber()
                + ", " + o.getDeliveryZip() + " " + o.getDeliveryCity();

        return new CourierOrderCardDto(
                id,
                shortId(id),
                o.getCustomerName() + " " + o.getCustomerSurname(),
                address,
                o.getTotalPrice(),
                itemCount,
                o.getStatus().getName(),
                o.getStatus().getSlug(),
                o.getCreatedAt()
        );
    }

    private String shortId(String identifier) {
        return identifier.length() > SHORT_ID_LENGTH
                ? identifier.substring(0, SHORT_ID_LENGTH).toUpperCase()
                : identifier.toUpperCase();
    }

    private String clean(String value) {
        return value == null ? "" : value.trim();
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

    @Transactional(readOnly = true)
    public CustomerOrderDetailDto getCustomerOrderDetail(String identifier, Long userId) {
        Order o = orderRepository.findOrderWithItemsByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));

        if (o.getUser() == null || !o.getUser().getId().equals(userId)) {
            throw new org.springframework.security.access.AccessDeniedException("Nemáte oprávnenie zobraziť túto objednávku.");
        }

        orderRepository.fetchStatusHistory(o.getId());
        int itemCount = o.getItems().stream()
                .mapToInt(OrderItem::getQuantity)
                .sum();

        List<CustomerOrderDetailDto.CustomerOrderItemDto> items = o.getItems().stream()
                .map(i -> new CustomerOrderDetailDto.CustomerOrderItemDto(
                        i.getPizzaTitle(),
                        i.getSizeName(),
                        i.getSizeDiameterCm(),
                        i.getQuantity(),
                        i.getUnitPrice().multiply(BigDecimal.valueOf(i.getQuantity()))
                ))
                .toList();

        List<CustomerOrderDetailDto.CustomerOrderHistoryDto> history = o.getStatusHistory().stream()
                .sorted(java.util.Comparator.comparing(OrderStatusHistory::getCreatedAt))
                .map(h -> new CustomerOrderDetailDto.CustomerOrderHistoryDto(
                        h.getStatus().getName(),
                        h.getCreatedAt(),
                        h.getChangedBy() == null ? "Neprihlásený"
                                : h.getChangedBy().getName() + " " + h.getChangedBy().getSurname()))
                .toList();

        String fullName = (o.getCustomerName() + " " + o.getCustomerSurname()).trim();
        String phone = o.getCustomerTelephone() != null ? o.getCustomerTelephone() : "";
        String phoneHref = phone.replaceAll("[^+0-9]", "");
        String street = (o.getDeliveryStreet() + " " + o.getDeliveryHouseNumber()).trim();
        String zipCity = (o.getDeliveryZip() + " " + o.getDeliveryCity()).trim();

        return new CustomerOrderDetailDto(
                o.getIdentifier(),
                shortId(o.getIdentifier()),
                o.getCreatedAt(),
                o.getStatus().getName(),
                o.getStatus().getSlug(),
                fullName,
                o.getCustomerEmail(),
                phone,
                phoneHref,
                street,
                zipCity,
                o.getCustomerNote(),
                itemCount,
                o.getTotalPrice(),
                items,
                history
        );
    }
}