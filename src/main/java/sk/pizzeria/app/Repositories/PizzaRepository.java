package sk.pizzeria.app.Repositories;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Entities.Pizza;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface PizzaRepository extends JpaRepository<Pizza, Long> {

    @Query(value = """
            select p from Pizza p
            where p.deletedAt is null
              and lower(p.title) like lower(concat('%', :search, '%'))
              and (:tagCount = 0 or (
                    select count(distinct t.name)
                    from Pizza p2 join p2.tags t
                    where p2.id = p.id and t.name in :tagNames) = :tagCount)
            """,
            countQuery = """
            select count(p) from Pizza p
            where p.deletedAt is null
              and lower(p.title) like lower(concat('%', :search, '%'))
              and (:tagCount = 0 or (
                    select count(distinct t.name)
                    from Pizza p2 join p2.tags t
                    where p2.id = p.id and t.name in :tagNames) = :tagCount)
            """)
    Page<Pizza> search(@Param("search") String search,
                       @Param("tagNames") Collection<String> tagNames,
                       @Param("tagCount") long tagCount,
                       Pageable pageable);
    
    List<Pizza> findByDeletedAtIsNull(Pageable pageable);

    Optional<Pizza> findBySlug(String slug);
}