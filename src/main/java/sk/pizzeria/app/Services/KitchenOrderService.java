package sk.pizzeria.app.Services;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.*;
import sk.pizzeria.app.Entities.*;
import sk.pizzeria.app.Repositories.OrderRepository;
import sk.pizzeria.app.Repositories.StatusRepository;
import sk.pizzeria.app.Repositories.UserRepository;
import sk.pizzeria.app.Security.AuthUser;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.IntStream;
import java.util.stream.Stream;

@Service
@RequiredArgsConstructor
public class KitchenOrderService {

    public static final List<Integer> PAGE_SIZES = List.of(5, 10, 20, 50);
    private static final int DEFAULT_PAGE_SIZE = 10;
    private static final List<String> FLOW =
            List.of("new", "in_preparation", "ready", "out_for_delivery", "delivered");
    private static final String CANCELLED = "cancelled";

    private final OrderRepository orderRepository;
    private final StatusRepository statusRepository;
    private final UserRepository userRepository;
    private final OrderStatusStateMachine stateMachine;
    private final OrderAssignmentService assignmentService;

    @Transactional(readOnly = true)
    public KitchenOrderPageDto getOrders(KitchenOrderFilterDto filter, AuthUser user) {
        Long cookId = user.hasRole("admin") ? null : user.getId();
        String status = clean(filter.getStatus());
        String q = clean(filter.getQ()).replace("#", "");
        int size = PAGE_SIZES.contains(filter.getSize()) ? filter.getSize() : DEFAULT_PAGE_SIZE;
        int page = Math.max(filter.getPage(), 1);
        Sort sort = Sort.by(Sort.Direction.DESC, "id");

        Page<Order> result = orderRepository.findForKitchen(cookId, status, q, PageRequest.of(page - 1, size, sort));
        if (result.getTotalPages() > 0 && page > result.getTotalPages()) {
            page = result.getTotalPages();
            result = orderRepository.findForKitchen(cookId, status, q, PageRequest.of(page - 1, size, sort));
        }

        if (!result.isEmpty()) {
            orderRepository.fetchItems(result.getContent().stream().map(Order::getId).toList());
        }

        return new KitchenOrderPageDto(
                result.getContent().stream().map(this::toCard).toList(),
                page, size, result.getTotalPages(), result.getTotalElements());
    }

    @Transactional(readOnly = true)
    public List<StatusOptionDto> getStatusOptions() {
        return statusRepository.findAll(Sort.by("id")).stream()
                .map(s -> new StatusOptionDto(s.getSlug(), s.getName()))
                .toList();
    }

    @Transactional(readOnly = true)
    public KitchenOrderDetailDto getDetail(String identifier, AuthUser user) {
        Order o = orderRepository.findOrderWithItemsByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));
        checkAccess(o, user);
        orderRepository.fetchStatusHistory(o.getId());

        String current = o.getStatus().getSlug();
        int currentIndex = FLOW.indexOf(current);

        List<KitchenOrderDetailDto.Step> steps = IntStream.range(0, FLOW.size())
                .mapToObj(i -> {
                    String slug = FLOW.get(i);
                    String name = statusRepository.findBySlug(slug).map(Status::getName).orElse(slug);
                    boolean clickable = i != currentIndex
                            && stateMachine.canTransition(user, current, slug).allowed();
                    String state = i == currentIndex ? "current" : i < currentIndex ? "done" : "upcoming";
                    return new KitchenOrderDetailDto.Step(slug, name, state,
                            clickable, clickable && i == currentIndex + 1);
                })
                .toList();

        boolean cancellable = !CANCELLED.equals(current)
                && stateMachine.canTransition(user, current, CANCELLED).allowed();

        List<KitchenOrderDetailDto.Item> items = o.getItems().stream()
                .map(i -> new KitchenOrderDetailDto.Item(
                        i.getPizzaTitle(), i.getSizeName(), i.getSizeDiameterCm(), i.getQuantity()))
                .toList();

        List<KitchenOrderDetailDto.HistoryEntry> history = o.getStatusHistory().stream()
                .sorted(Comparator.comparing(OrderStatusHistory::getCreatedAt))
                .map(h -> new KitchenOrderDetailDto.HistoryEntry(
                        h.getStatus().getName(),
                        h.getCreatedAt(),
                        formatChangedBy(h.getChangedBy())))
                .toList();

        return new KitchenOrderDetailDto(
                o.getIdentifier(), shortId(o.getIdentifier()), o.getCreatedAt(),
                o.getStatus().getName(), current,
                o.getCustomerName() + " " + o.getCustomerSurname(),
                o.getCustomerNote(), items, steps, cancellable, history);
    }

    @Transactional
    public TransitionResult changeStatus(String identifier, String newSlug, AuthUser user) {
        Order order = orderRepository.findForUpdateByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));
        checkAccess(order, user);
        Status target = statusRepository.findBySlug(newSlug).orElse(null);
        if (target == null) {
            return TransitionResult.deny("Neznámy stav objednávky.");
        }

        String current = order.getStatus().getSlug();
        if (current.equals(newSlug)) {
            return TransitionResult.ok("Stav objednávky zostáva nezmenený.");
        }

        TransitionResult result = stateMachine.canTransition(user, current, newSlug);
        if (!result.allowed()) {
            return result;
        }

        User actor = userRepository.getReferenceById(user.getId());
        order.setStatus(target);
        if (("ready".equals(newSlug) || "out_for_delivery".equals(newSlug)) && order.getCourier() == null) {
            order.setCourier(assignmentService.pickCourier());
        }

        OrderStatusHistory history = new OrderStatusHistory();
        history.setStatus(target);
        history.setChangedBy(actor);
        order.addStatusHistory(history);

        return result;
    }

    private String formatChangedBy(User changedBy) {
        if (changedBy == null) {
            return null;
        }
        String fullName = Stream.of(changedBy.getName(), changedBy.getSurname())
                .filter(s -> s != null && !s.isBlank())
                .map(String::trim)
                .collect(Collectors.joining(" "));
        return fullName.isEmpty() ? changedBy.getEmail() : fullName;
    }

    private void checkAccess(Order order, AuthUser user) {
        if (user.hasRole("admin")) {
            return;
        }
        if (order.getCook() == null || !order.getCook().getId().equals(user.getId())) {
            throw new AccessDeniedException("Objednávka nie je priradená tebe.");
        }
    }

    private KitchenOrderCardDto toCard(Order o) {
        String summary = o.getItems().stream()
                .map(i -> i.getQuantity() + "× " + i.getPizzaTitle() + " (" + i.getSizeDiameterCm() + " cm)")
                .reduce((a, b) -> a + ", " + b)
                .orElse("");
        return new KitchenOrderCardDto(
                o.getIdentifier(), shortId(o.getIdentifier()), summary,
                o.getItems().stream().mapToInt(OrderItem::getQuantity).sum(),
                o.getStatus().getName(), o.getStatus().getSlug(), o.getCreatedAt());
    }

    private String shortId(String id) {
        return id.substring(0, Math.min(8, id.length())).toUpperCase();
    }

    private String clean(String value) {
        return value == null ? "" : value.trim();
    }
}