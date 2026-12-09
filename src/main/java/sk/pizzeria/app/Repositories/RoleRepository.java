package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.Role;

import java.util.Optional;

public interface RoleRepository extends JpaRepository<Role, Integer> {
    Optional<Role> findBySlug(String slug);
}
