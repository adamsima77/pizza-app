package sk.pizzeria.app.Repositories;


import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.PizzaVariant;

import java.util.Optional;

public interface PizzaVariantRepository extends JpaRepository<PizzaVariant, Long> {
    Optional<PizzaVariant> findByIdAndDeletedAtIsNull(Long id);
}
