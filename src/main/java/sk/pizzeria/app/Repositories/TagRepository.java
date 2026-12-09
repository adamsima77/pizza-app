package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.Tag;

import java.util.List;

public interface TagRepository extends JpaRepository<Tag, Long> {
    List<Tag> findAllByOrderByNameAsc();
}