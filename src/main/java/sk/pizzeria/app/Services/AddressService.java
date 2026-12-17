package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import sk.pizzeria.app.Dtos.AddressDto;
import sk.pizzeria.app.Dtos.AddressItemDto;
import sk.pizzeria.app.Entities.Address;
import sk.pizzeria.app.Repositories.AddressRepository;
import sk.pizzeria.app.Repositories.UserRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AddressService {

    private final AddressRepository addressRepository;
    private final UserRepository userRepository;

    @Transactional(readOnly = true)
    public List<AddressItemDto> list(Long userId) {
        return addressRepository.findByUserIdOrderByDefaultAddressDescIdDesc(userId).stream()
                .map(a -> new AddressItemDto(a.getId(), a.getStreet(), a.getHouseNumber(),
                        a.getZip(), a.getCity(), a.isDefaultAddress()))
                .toList();
    }

    @Transactional(readOnly = true)
    public AddressDto getForm(Long userId, Long id) {
        Address a = getOwned(userId, id);
        return new AddressDto(a.getStreet(), a.getHouseNumber(), a.getCity(), a.getZip(),
                a.isDefaultAddress());
    }

    @Transactional
    public void create(Long userId, AddressDto dto) {
        boolean first = !addressRepository.existsByUserId(userId);

        Address a = new Address();
        a.setUser(userRepository.getReferenceById(userId));
        apply(a, dto);

        if (dto.isCurrent() || first) {
            clearDefault(userId);
            a.setDefaultAddress(true);
        }
        addressRepository.save(a);
    }

    @Transactional
    public void update(Long userId, Long id, AddressDto dto) {
        Address a = getOwned(userId, id);
        apply(a, dto);

        if (dto.isCurrent() && !a.isDefaultAddress()) {
            clearDefault(userId);
            a.setDefaultAddress(true);
        }
    }

    @Transactional
    public void setCurrent(Long userId, Long id) {
        Address a = getOwned(userId, id);
        if (!a.isDefaultAddress()) {
            clearDefault(userId);
            a.setDefaultAddress(true);
        }
    }

    @Transactional
    public void delete(Long userId, Long id) {
        Address a = getOwned(userId, id);
        boolean wasCurrent = a.isDefaultAddress();
        addressRepository.delete(a);

        if (wasCurrent) {
            addressRepository.findFirstByUserIdOrderByIdDesc(userId)
                    .ifPresent(next -> next.setDefaultAddress(true));
        }
    }

    private Address getOwned(Long userId, Long id) {
        return addressRepository.findByIdAndUserId(id, userId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
    }

    private void clearDefault(Long userId) {
        addressRepository.findByUserIdAndDefaultAddressTrue(userId)
                .forEach(a -> a.setDefaultAddress(false));
    }

    private void apply(Address a, AddressDto dto) {
        a.setStreet(dto.getStreet().trim());
        a.setHouseNumber(dto.getHouseNumber().trim());
        a.setCity(dto.getCity().trim());
        a.setZip(normalizeZip(dto.getZip()));
    }

    private String normalizeZip(String zip) {
        String digits = zip.replaceAll("\\s+", "");
        return digits.substring(0, 3) + " " + digits.substring(3);
    }
}