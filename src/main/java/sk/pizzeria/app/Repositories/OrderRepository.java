package sk.pizzeria.app.Repositories;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Entities.Order;
import java.util.Collection;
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


    @Query(value = """
            select o from Order o
            join fetch o.status s
            where o.user.id = :userId
              and (:statusSlug = '' or s.slug = :statusSlug)
              and (:query = ''
                   or lower(o.identifier) like lower(concat('%', :query, '%'))
                   or exists (select 1 from OrderItem i
                              where i.order = o
                                and lower(i.pizzaTitle) like lower(concat('%', :query, '%'))))
            """,
            countQuery = """
            select count(o) from Order o
            join o.status s
            where o.user.id = :userId
              and (:statusSlug = '' or s.slug = :statusSlug)
              and (:query = ''
                   or lower(o.identifier) like lower(concat('%', :query, '%'))
                   or exists (select 1 from OrderItem i
                              where i.order = o
                                and lower(i.pizzaTitle) like lower(concat('%', :query, '%'))))
            """)
    Page<Order> findForUser(@Param("userId") Long userId,
                            @Param("statusSlug") String statusSlug,
                            @Param("query") String query,
                            Pageable pageable);

    @Query(value = """
            select o from Order o
            join fetch o.status s
            where (:cookId is null or o.cook.id = :cookId)
              and (:statusSlug = '' or s.slug = :statusSlug)
              and (:query = '' or lower(o.identifier) like lower(concat('%', :query, '%')))
            """,
            countQuery = """
            select count(o) from Order o
            join o.status s
            where (:cookId is null or o.cook.id = :cookId)
              and (:statusSlug = '' or s.slug = :statusSlug)
              and (:query = '' or lower(o.identifier) like lower(concat('%', :query, '%')))
            """)
    Page<Order> findForKitchen(@Param("cookId") Long cookId,
                               @Param("statusSlug") String statusSlug,
                               @Param("query") String query,
                               Pageable pageable);

    @Query("select distinct o from Order o left join fetch o.items where o.id in :ids")
    List<Order> fetchItems(@Param("ids") Collection<Long> ids);

    @Query(value = """
        select * from orders o
        where o.identifier = :identifier
        for update
        """, nativeQuery = true)
    Optional<Order> findForUpdateByIdentifier(@Param("identifier") String identifier);

    @Query(value = """
        select * from orders o
        where o.identifier = :identifier
          and o.user_id = :userId
        for update
        """, nativeQuery = true)
    Optional<Order> findForUpdateByIdentifierAndUserId(@Param("identifier") String identifier,
                                                       @Param("userId") Long userId);
    @Query("""
        select distinct o from Order o
        join fetch o.status s
        left join fetch o.items
        left join fetch o.statusHistory h
        left join fetch h.status
        where o.identifier = :identifier
          and o.user.id = :userId
        """)
    Optional<Order> findCustomerDetailByIdentifierAndUserId(@Param("identifier") String identifier,
                                                            @Param("userId") Long userId);

    @Query("""
        select o from Order o
        join fetch o.status s
        left join fetch o.items
        where o.identifier = :identifier
          and o.user.id = :userId
        """)
    Optional<Order> findCustomerOrderWithItems(@Param("identifier") String identifier,
                                               @Param("userId") Long userId);

    @Query("""
        select distinct o from Order o
        left join fetch o.statusHistory h
        left join fetch h.status
        where o.id = :orderId
        """)
    Optional<Order> fetchStatusHistory(@Param("orderId") Long orderId);

    @Query("""
        select o from Order o
        join fetch o.status s
        left join fetch o.items
        where o.identifier = :identifier
        """)
    Optional<Order> findOrderWithItemsByIdentifier(@Param("identifier") String identifier);

    @EntityGraph(attributePaths = {"items", "status"})
    List<Order> findByCookIsNullAndStatusSlugOrderByIdAsc(String statusSlug);

    @EntityGraph(attributePaths = {"items", "status"})
    List<Order> findByCourierIsNullAndStatusSlugOrderByIdAsc(String statusSlug);
}