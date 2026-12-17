package sk.pizzeria.app.Repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import sk.pizzeria.app.Entities.Address;

import java.util.List;
import java.util.Optional;

public interface AddressRepository extends JpaRepository<Address, Long> {

    List<Address> findByUserIdOrderByDefaultAddressDescIdDesc(Long userId);

    Optional<Address> findByIdAndUserId(Long id, Long userId);

    List<Address> findByUserIdAndDefaultAddressTrue(Long userId);

    Optional<Address> findFirstByUserIdOrderByIdDesc(Long userId);

    boolean existsByUserId(Long userId);

    Optional<Address> findFirstByUserIdAndDefaultAddressTrueOrderByIdDesc(Long userId);

    List<Address> findAllByUserIdOrderByDefaultAddressDescIdDesc(Long userId);
}