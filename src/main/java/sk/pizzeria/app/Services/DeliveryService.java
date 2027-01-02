package sk.pizzeria.app.Services;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Sort;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.*;
import sk.pizzeria.app.Entities.*;
import sk.pizzeria.app.Repositories.OrderRepository;
import sk.pizzeria.app.Repositories.OrderStatusHistoryRepository;
import sk.pizzeria.app.Repositories.StatusRepository;
import sk.pizzeria.app.Repositories.UserRepository;
import sk.pizzeria.app.Security.AuthUser;

import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;
import java.util.Objects;

@Service
@RequiredArgsConstructor
public class DeliveryService {

    private static final int SHORT_ID_LENGTH = 8;

    private static final Map<String, String> ACTION_LABELS = Map.of(
            "new", "Vrátiť na novú",
            "in_preparation", "Začať prípravu",
            "ready", "Označiť ako pripravenú",
            "out_for_delivery", "Odovzdať na doručenie",
            "delivered", "Označiť ako doručenú",
            "cancelled", "Zrušiť objednávku"
    );

    private final OrderRepository orderRepository;
    private final OrderStatusHistoryRepository historyRepository;
    private final StatusRepository statusRepository;
    private final UserRepository userRepository;
    private final OrderStatusStateMachine stateMachine;

    @Transactional(readOnly = true)
    public CourierOrderDetailDto getDetail(String identifier, AuthUser actor) {
        Order o = orderRepository.findDetailByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));
        assertCanAccess(o, actor);

        List<CourierOrderItemDto> items = o.getItems().stream()
                .map(i -> new CourierOrderItemDto(
                        i.getPizzaTitle(), i.getSizeName(), i.getSizeDiameterCm(),
                        i.getUnitPrice(), i.getQuantity(),
                        i.getUnitPrice().multiply(BigDecimal.valueOf(i.getQuantity()))))
                .toList();

        int itemCount = o.getItems().stream().mapToInt(OrderItem::getQuantity).sum();

        List<StatusHistoryEntryDto> history = historyRepository.findTimeline(o.getId()).stream()
                .map(h -> new StatusHistoryEntryDto(
                        h.getStatus().getName(),
                        h.getStatus().getSlug(),
                        h.getCreatedAt(),
                        formatChangedBy(h.getChangedBy())))
                .toList();

        String street = o.getDeliveryStreet() + " " + o.getDeliveryHouseNumber();
        String zipCity = o.getDeliveryZip() + " " + o.getDeliveryCity();
        String mapsUrl = "https://www.google.com/maps/search/?api=1&query="
                + URLEncoder.encode(street + ", " + zipCity, StandardCharsets.UTF_8);

        String id = o.getIdentifier();
        String shortId = id.length() > SHORT_ID_LENGTH
                ? id.substring(0, SHORT_ID_LENGTH).toUpperCase()
                : id.toUpperCase();

        return new CourierOrderDetailDto(
                id,
                shortId,
                o.getStatus().getName(),
                o.getStatus().getSlug(),
                o.getCreatedAt(),
                o.getCustomerName() + " " + o.getCustomerSurname(),
                o.getCustomerEmail(),
                o.getCustomerTelephone(),
                o.getCustomerTelephone().replaceAll("[^+\\d]", ""),
                street,
                zipCity,
                mapsUrl,
                o.getCustomerNote(),
                items,
                itemCount,
                o.getTotalPrice(),
                history,
                availableActions(actor, o.getStatus().getSlug())
        );
    }

    private String formatChangedBy(User changedBy) {
        if (changedBy == null) {
            return "Neprihlásený";
        }
        String fullName = java.util.stream.Stream.of(changedBy.getName(), changedBy.getSurname())
                .filter(s -> s != null && !s.isBlank())
                .map(String::trim)
                .collect(java.util.stream.Collectors.joining(" "));
        return fullName.isEmpty() ? changedBy.getEmail() : fullName;
    }

    @Transactional
    public TransitionResult changeStatus(String identifier, String newSlug, AuthUser actor) {
        Order order = orderRepository.findDetailByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));
        assertCanAccess(order, actor);

        String oldSlug = order.getStatus().getSlug();

        Status target = statusRepository.findBySlug(newSlug).orElse(null);
        if (target == null) {
            return TransitionResult.deny("Neznámy stav objednávky.");
        }

        TransitionResult result = stateMachine.canTransition(actor, oldSlug, newSlug);
        if (!result.allowed() || oldSlug.equalsIgnoreCase(newSlug)) {
            return result;
        }

        order.setStatus(target);

        OrderStatusHistory entry = new OrderStatusHistory();
        entry.setStatus(target);
        entry.setChangedBy(userRepository.getReferenceById(actor.getId()));
        order.addStatusHistory(entry);

        orderRepository.save(order);
        return result;
    }

    private List<StatusActionDto> availableActions(AuthUser actor, String currentSlug) {
        return statusRepository.findAll(Sort.by("id")).stream()
                .filter(s -> !s.getSlug().equalsIgnoreCase(currentSlug))
                .filter(s -> stateMachine.canTransition(actor, currentSlug, s.getSlug()).allowed())
                .map(s -> new StatusActionDto(
                        s.getSlug(),
                        ACTION_LABELS.getOrDefault(s.getSlug(), s.getName()),
                        "cancelled".equals(s.getSlug())))
                .toList();
    }

    private void assertCanAccess(Order order, AuthUser actor) {
        if (actor.hasRole("admin")) {
            return;
        }
        boolean isAssignedCourier = order.getCourier() != null
                && Objects.equals(order.getCourier().getId(), actor.getId());
        if (!isAssignedCourier) {
            throw new AccessDeniedException("Objednávka nie je pridelená tomuto kuriérovi");
        }
    }
}