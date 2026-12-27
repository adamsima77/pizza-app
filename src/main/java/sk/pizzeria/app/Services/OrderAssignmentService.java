package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import sk.pizzeria.app.Entities.User;
import sk.pizzeria.app.Repositories.UserRepository;

@Service
@RequiredArgsConstructor
public class OrderAssignmentService {

    private final UserRepository userRepository;
    
    public User pickCook() {
        return userRepository.findLeastBusyCooks(PageRequest.of(0, 1)).stream().findFirst().orElse(null);
    }

    public User pickCourier() {
        return userRepository.findLeastBusyCouriers(PageRequest.of(0, 1)).stream().findFirst().orElse(null);
    }
}