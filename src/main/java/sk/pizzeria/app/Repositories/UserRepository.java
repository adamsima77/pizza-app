package sk.pizzeria.app.Repositories;

import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import sk.pizzeria.app.Entities.Role;
import sk.pizzeria.app.Entities.User;
import sk.pizzeria.app.Entities.UserState;

import java.util.List;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    @EntityGraph(attributePaths = {"role", "userState"})
    Optional<User> findByEmailIgnoreCase(String email);

    boolean existsByEmailIgnoreCase(String email);

    @Query("""
        select u from User u
        where u.role.slug = 'cook'
          and u.userState.slug = 'active'
          and u.deletedAt is null
        order by (select count(o) from Order o
                  where o.cook = u and o.status.slug in ('new', 'in_preparation')), u.id
        """)
    List<User> findLeastBusyCooks(Pageable pageable);

    @Query("""
        select u from User u
        where u.role.slug = 'courier'
          and u.userState.slug = 'active'
          and u.deletedAt is null
        order by (select count(o) from Order o
                  where o.courier = u and o.status.slug in ('ready', 'out_for_delivery')), u.id
        """)
    List<User> findLeastBusyCouriers(Pageable pageable);
}

