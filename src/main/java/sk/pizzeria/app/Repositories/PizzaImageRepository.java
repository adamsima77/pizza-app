package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.PizzaImage;

import java.util.Collection;
import java.util.List;

public interface PizzaImageRepository extends JpaRepository<PizzaImage, Long> {

    List<PizzaImage> findByPizzaIdIn(Collection<Long> pizzaIds);
}