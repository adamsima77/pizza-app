package sk.pizzeria.app.Repositories;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Dtos.TagDto;
import sk.pizzeria.app.Entities.Tag;

import java.util.List;
import java.util.Optional;

public interface TagRepository extends JpaRepository<Tag, Long> {

    List<Tag> findAllByOrderByNameAsc();

    boolean existsByNameIgnoreCase(String name);

    boolean existsByNameIgnoreCaseAndIdNot(String name, Long id);

    @Query(value = """
            select new sk.pizzeria.app.Dtos.TagDto(t.id, t.name, count(p))
            from Tag t left join t.pizzas p
            where :q = '' or lower(t.name) like lower(concat('%', :q, '%'))
            group by t.id, t.name
            order by t.name, t.id
            """,
            countQuery = """
            select count(t) from Tag t
            where :q = '' or lower(t.name) like lower(concat('%', :q, '%'))
            """)
    Page<TagDto> search(@Param("q") String q, Pageable pageable);

    @Query("""
            select new sk.pizzeria.app.Dtos.TagDto(t.id, t.name, count(p))
            from Tag t left join t.pizzas p
            where t.id = :id
            group by t.id, t.name
            """)
    Optional<TagDto> findDtoById(@Param("id") Long id);
}