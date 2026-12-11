package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import sk.pizzeria.app.Entities.Cart;
import java.util.Optional;

public interface CartRepository extends JpaRepository<Cart, Long> {

    @Query("""
        select distinct c from Cart c
        left join fetch c.items i
        left join fetch i.pizzaVariant v
        left join fetch v.size
        left join fetch v.pizza
        where c.identifier = :identifier
        """)
    Optional<Cart> findWithItemsByIdentifier(@Param("identifier") String identifier);

    @Query("SELECT COUNT(i) FROM Cart c JOIN c.items i WHERE c.identifier = :identifier")
    int getCartItemCount(@Param("identifier") String identifier);
}
