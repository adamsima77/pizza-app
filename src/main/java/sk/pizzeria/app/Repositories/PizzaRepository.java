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

    Optional<Pizza> findBySlugAndDeletedAtIsNull(String slug);

    Optional<Pizza> findBySlug(String slug);

    @Query("""
        select p from Pizza p
        where (:q = '' or lower(p.title) like lower(concat('%', :q, '%')))
          and (:state = ''
               or (:state = 'active'  and p.deletedAt is null)
               or (:state = 'deleted' and p.deletedAt is not null))
          and (:tag = '' or exists (select 1 from p.tags t where t.name = :tag))
          and (:ingredient = '' or exists (select 1 from p.ingredients i where i.name = :ingredient))
          and (:diet <> 'vegan'
               or (p.ingredients is not empty
                   and not exists (select 1 from p.ingredients i where i.vegan = false)))
          and (:diet <> 'vegetarian'
               or (p.ingredients is not empty
                   and not exists (select 1 from p.ingredients i
                                   where i.vegetarian = false and i.vegan = false)))
        """)
    Page<Pizza> searchForKitchen(@Param("q") String q,
                                 @Param("state") String state,
                                 @Param("tag") String tag,
                                 @Param("ingredient") String ingredient,
                                 @Param("diet") String diet,
                                 Pageable pageable);
    boolean existsBySlug(String slug);
}