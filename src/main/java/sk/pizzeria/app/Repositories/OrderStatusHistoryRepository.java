package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Entities.OrderStatusHistory;

import java.util.List;

public interface OrderStatusHistoryRepository extends JpaRepository<OrderStatusHistory, Long> {

    @Query("""
            select h from OrderStatusHistory h
            join fetch h.status
            where h.order.id = :orderId
            order by h.createdAt asc, h.id asc
            """)
    List<OrderStatusHistory> findTimeline(@Param("orderId") Long orderId);
}