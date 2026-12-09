package sk.pizzeria.app.Repositories;
import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.UserState;
import java.util.Optional;

public interface UserStateRepository extends JpaRepository<UserState, Integer> {
    Optional<UserState> findBySlug(String slug);
}