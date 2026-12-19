package sk.pizzeria.app.Repositories;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Dtos.IngredientDto;
import sk.pizzeria.app.Entities.Ingredient;

import java.util.List;
import java.util.Optional;

public interface IngredientRepository extends JpaRepository<Ingredient, Long> {
    List<Ingredient> findAllByOrderByNameAsc();

    boolean existsByNameIgnoreCase(String name);

    boolean existsByNameIgnoreCaseAndIdNot(String name, Long id);

    @Query(value = """
            select new sk.pizzeria.app.Dtos.IngredientDto(i.id, i.name, i.type, i.vegan, i.vegetarian, count(p))
            from Ingredient i left join i.pizzas p
            where :q = '' or lower(i.name) like lower(concat('%', :q, '%'))
            group by i.id, i.name, i.type, i.vegan, i.vegetarian
            order by i.name, i.id
            """,
            countQuery = """
            select count(i) from Ingredient i
            where :q = '' or lower(i.name) like lower(concat('%', :q, '%'))
            """)
    Page<IngredientDto> search(@Param("q") String q, Pageable pageable);

    @Query("""
            select new sk.pizzeria.app.Dtos.IngredientDto(i.id, i.name, i.type, i.vegan, i.vegetarian, count(p))
            from Ingredient i left join i.pizzas p
            where i.id = :id
            group by i.id, i.name, i.type, i.vegan, i.vegetarian
            """)
    Optional<IngredientDto> findDtoById(@Param("id") Long id);
}