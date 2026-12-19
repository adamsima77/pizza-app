package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.Size;
import java.util.List;

public interface SizeRepository extends JpaRepository<Size, Integer> {
    List<Size> findAllByOrderByDiameterCmAsc();
}