package sk.pizzeria.app.Services;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.CartDto;
import sk.pizzeria.app.Dtos.CartItemDto;
import sk.pizzeria.app.Dtos.DeliveryAddressDto;
import sk.pizzeria.app.Dtos.ReorderResultDto;
import sk.pizzeria.app.Entities.*;
import sk.pizzeria.app.Repositories.*;

import java.math.BigDecimal;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CartService {

    private final CartRepository cartRepository;
    private final UserRepository userRepository;
    private final PizzaVariantRepository pizzaVariantRepository;
    private final PizzaImageRepository pizzaImageRepository;
    private final OrderRepository orderRepository;
    private final AddressRepository addressRepository;

    private static final int MAX_QTY = 20;

    @Transactional
    public CartDto getCart(String identifier, Long userId) {
        if (identifier == null || identifier.isBlank()) {
            return CartDto.empty();
        }

        return cartRepository.findWithItemsByIdentifier(identifier)
                .map(cart -> {
                    if (userId != null && cart.getUser() == null) {
                        cart.setUser(userRepository.getReferenceById(userId));
                    }
                    return toDto(cart);
                })
                .orElseGet(CartDto::empty);
    }

    @Transactional(readOnly = true)
    public int getCurrentCartItemCount(String identifier) {
        if (identifier == null || identifier.isBlank()) {
            return 0;
        }
        return cartRepository.getCartItemCount(identifier);
    }

    @Transactional(readOnly = true)
    public boolean isEmpty(String identifier) {
        return getCurrentCartItemCount(identifier) == 0;
    }

    @Transactional(readOnly = true)
    public DeliveryAddressDto resolveDeliveryAddress(DeliveryAddressDto fromSession, Long userId) {
        if (fromSession != null) {
            return fromSession;
        }
        if (userId == null) {
            return new DeliveryAddressDto();
        }

        User user = userRepository.findById(userId).orElse(null);

        return addressRepository.findAllByUserIdOrderByDefaultAddressDescIdDesc(userId)
                .stream()
                .findFirst()
                .map(address -> DeliveryAddressDto.from(address, user))
                .orElseGet(() -> orderRepository.findFirstByUserIdOrderByIdDesc(userId)
                        .map(DeliveryAddressDto::from)
                        .orElseGet(() -> DeliveryAddressDto.fromUser(user)));
    }

    @Transactional
    public boolean changeQuantity(long variantId, Integer quantity, String cartId) {
        if (cartId == null || cartId.isBlank() || quantity == null || quantity == 0) {
            return false;
        }

        return cartRepository.findWithItemsByIdentifier(cartId)
                .map(c -> {
                    Optional<CartItem> itemOpt = c.getItems().stream()
                            .filter(item -> item.getPizzaVariant() != null
                                    && Long.valueOf(variantId).equals(item.getPizzaVariant().getId()))
                            .findFirst();

                    if (itemOpt.isEmpty()) {
                        return false;
                    }

                    CartItem item = itemOpt.get();
                    int newQuantity = item.getQuantity() + quantity;

                    if (newQuantity > MAX_QTY) {
                        return false;
                    }

                    if (newQuantity < 1) {
                        c.getItems().remove(item);
                        if (c.getItems().isEmpty()) {
                            cartRepository.delete(c);
                            return true;
                        }
                        return false;
                    }

                    item.setQuantity(newQuantity);
                    return false;
                })
                .orElse(false);
    }

    private CartDto toDto(Cart cart) {
        Map<Long, String> imageByPizzaId = loadMainImages(cart);

        List<CartItemDto> items = cart.getItems().stream()
                .map(item -> toItemDto(item, imageByPizzaId))
                .toList();

        BigDecimal total = items.stream()
                .map(CartItemDto::lineTotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        return new CartDto(cart.getIdentifier(), items, total);
    }

    private Map<Long, String> loadMainImages(Cart cart) {
        Set<Long> pizzaIds = cart.getItems().stream()
                .map(i -> i.getPizzaVariant().getPizza().getId())
                .collect(Collectors.toSet());

        if (pizzaIds.isEmpty()) {
            return Map.of();
        }

        Comparator<PizzaImage> imageOrder = Comparator
                .comparing((PizzaImage img) -> Boolean.TRUE.equals(img.getMain())).reversed()
                .thenComparing(PizzaImage::getSortOrder, Comparator.nullsLast(Comparator.naturalOrder()));

        return pizzaImageRepository.findByPizzaIdIn(pizzaIds).stream()
                .collect(Collectors.groupingBy(
                        img -> img.getPizza().getId(),
                        Collectors.collectingAndThen(
                                Collectors.minBy(imageOrder),
                                opt -> opt.map(PizzaImage::getFileUrl).orElse(null)
                        )
                ));
    }

    private CartItemDto toItemDto(CartItem item, Map<Long, String> imageByPizzaId) {
        PizzaVariant variant = item.getPizzaVariant();
        Pizza pizza = variant.getPizza();
        Size size = variant.getSize();

        String imageUrl = imageByPizzaId.get(pizza.getId());

        return new CartItemDto(
                pizza.getId(),
                pizza.getTitle(),
                pizza.getSlug(),
                variant.getId(),
                size.getName(),
                size.getDiameterCm(),
                variant.getPrice(),
                item.getQuantity(),
                variant.getPrice().multiply(BigDecimal.valueOf(item.getQuantity())),
                imageUrl
        );
    }

    @Transactional
    public String addItem(String identifier, Long userId, Long variantId, int quantity) {
        int qty = Math.clamp(quantity, 1, MAX_QTY);

        PizzaVariant variant = pizzaVariantRepository.findByIdAndDeletedAtIsNull(variantId)
                .filter(v -> v.getPizza().getDeletedAt() == null)
                .orElseThrow(() -> new EntityNotFoundException("Variant " + variantId + " neexistuje"));

        Cart cart = findOrCreateCart(identifier, userId);
        addToCart(cart, variant, qty);

        return cart.getIdentifier();
    }

    @Transactional
    public ReorderResultDto reorder(String orderIdentifier, String cartId, Long userId) {
        Order order = orderRepository.findOrderWithItemsByIdentifier(orderIdentifier)
                .filter(o -> o.getUser() != null && o.getUser().getId().equals(userId))
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));

        List<OrderItem> available = new ArrayList<>();
        List<String> skipped = new ArrayList<>();

        for (OrderItem item : order.getItems()) {
            if (canBeReordered(item.getPizzaVariant())) {
                available.add(item);
            } else {
                skipped.add(item.getPizzaTitle() + " (" + item.getSizeName() + ")");
            }
        }

        if (available.isEmpty()) {
            return new ReorderResultDto(cartId, 0, skipped);
        }

        Cart cart = findOrCreateCart(cartId, userId);

        int added = 0;
        for (OrderItem item : available) {
            added += addToCart(cart, item.getPizzaVariant(), item.getQuantity());
        }

        return new ReorderResultDto(cart.getIdentifier(), added, skipped);
    }

    private Cart findOrCreateCart(String identifier, Long userId) {
        Cart cart = Optional.ofNullable(identifier)
                .filter(id -> !id.isBlank())
                .flatMap(cartRepository::findWithItemsByIdentifier)
                .orElseGet(() -> {
                    Cart c = new Cart();
                    c.setIdentifier(UUID.randomUUID().toString());
                    return cartRepository.saveAndFlush(c);
                });

        if (userId != null && cart.getUser() == null) {
            cart.setUser(userRepository.getReferenceById(userId));
        }
        return cart;
    }

    private int addToCart(Cart cart, PizzaVariant variant, int quantity) {
        Optional<CartItem> existing = cart.getItems().stream()
                .filter(i -> i.getPizzaVariant().getId().equals(variant.getId()))
                .findFirst();

        int current = existing.map(CartItem::getQuantity).orElse(0);
        int updated = Math.min(MAX_QTY, current + quantity);

        existing.ifPresentOrElse(
                i -> i.setQuantity(updated),
                () -> cart.addItem(new CartItem(cart, variant, updated))
        );

        return updated - current;
    }

    private boolean canBeReordered(PizzaVariant v) {
        return v != null
                && v.getDeletedAt() == null
                && v.getPrice() != null
                && v.getPizza() != null
                && v.getPizza().getDeletedAt() == null;
    }

    @Transactional
    public boolean removeItem(String cartId, Long variantId) {
        if (cartId == null || cartId.isBlank()) {
            return false;
        }

        return cartRepository.findWithItemsByIdentifier(cartId)
                .map(cart -> {
                    boolean removed = cart.getItems().removeIf(item ->
                            item.getPizzaVariant() != null && variantId.equals(item.getPizzaVariant().getId()));

                    if (removed && cart.getItems().isEmpty()) {
                        cartRepository.delete(cart);
                        return true;
                    }
                    return false;
                })
                .orElse(false);
    }
}