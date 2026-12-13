package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Entities.Order;

import java.util.List;
import java.util.Optional;

public interface OrderRepository extends JpaRepository<Order, Long> {

    Optional<Order> findFirstByUserIdOrderByIdDesc(Long userId);

    Optional<Order> findByIdempotencyKey(String idempotencyKey);

    @EntityGraph(attributePaths = "items")
    Optional<Order> findWithItemsByIdentifier(String identifier);

    @EntityGraph(attributePaths = {"items", "status", "courier"})
    Optional<Order> findDetailByIdentifier(String identifier);

    @Query("""
            select o from Order o
            join fetch o.status s
            left join fetch o.items
            where o.courier.id = :courierId
              and (:statusSlug = '' or s.slug = :statusSlug)
              and (:query = '' or lower(o.identifier) like lower(concat('%', :query, '%')))
            order by o.id desc
            """)
    List<Order> findForCourier(@Param("courierId") Long courierId,
                               @Param("statusSlug") String statusSlug,
                               @Param("query") String query);
}