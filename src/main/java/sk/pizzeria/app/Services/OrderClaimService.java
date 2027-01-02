package sk.pizzeria.app.Services;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.FreeOrderDto;
import sk.pizzeria.app.Entities.Order;
import sk.pizzeria.app.Entities.User;
import sk.pizzeria.app.Exceptions.OrderAlreadyClaimedException;
import sk.pizzeria.app.Repositories.OrderRepository;
import sk.pizzeria.app.Repositories.UserRepository;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class OrderClaimService {

    private static final String STATUS_NEW = "new";
    private static final String STATUS_READY = "ready";

    private final OrderRepository orderRepository;
    private final UserRepository userRepository;

    @Transactional(readOnly = true)
    public List<FreeOrderDto> freeForKitchen() {
        return orderRepository.findByCookIsNullAndStatusSlugOrderByIdAsc(STATUS_NEW)
                .stream().map(this::toDto).toList();
    }

    @Transactional(readOnly = true)
    public List<FreeOrderDto> freeForDelivery() {
        return orderRepository.findByCourierIsNullAndStatusSlugOrderByIdAsc(STATUS_READY)
                .stream().map(this::toDto).toList();
    }

    @Transactional
    public void claimByCook(String identifier, String email) {
        User cook = findUser(email);
        Order order = lock(identifier);
        if (order.getCook() != null || !STATUS_NEW.equals(order.getStatus().getSlug())) {
            throw new OrderAlreadyClaimedException();
        }
        order.setCook(cook);
    }

    @Transactional
    public void claimByCourier(String identifier, String email) {
        User courier = findUser(email);
        Order order = lock(identifier);
        if (order.getCourier() != null || !STATUS_READY.equals(order.getStatus().getSlug())) {
            throw new OrderAlreadyClaimedException();
        }
        order.setCourier(courier);
    }

    private Order lock(String identifier) {
        return orderRepository.findForUpdateByIdentifier(identifier)
                .orElseThrow(() -> new EntityNotFoundException("Objednávka neexistuje"));
    }

    private User findUser(String email) {
        return userRepository.findByEmailIgnoreCase(email)
                .orElseThrow(() -> new EntityNotFoundException("Používateľ neexistuje"));
    }

    private FreeOrderDto toDto(Order o) {
        String id = o.getIdentifier();
        String summary = o.getItems().stream()
                .map(i -> i.getQuantity() + "× " + i.getPizzaTitle())
                .collect(Collectors.joining(", "));
        String shortId = id.substring(0, Math.min(8, id.length())).toUpperCase();
        return new FreeOrderDto(id, shortId, summary, o.getCreatedAt());
    }
}