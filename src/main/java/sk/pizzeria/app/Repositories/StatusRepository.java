package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.Status;

import java.util.Optional;

public interface StatusRepository extends JpaRepository<Status, Integer> {
    Optional<Status> findBySlug(String slug);
}