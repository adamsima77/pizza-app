package sk.pizzeria.app.Services;

import org.springframework.transaction.annotation.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import sk.pizzeria.app.Dtos.RegisterDto;
import sk.pizzeria.app.Entities.User;
import sk.pizzeria.app.Repositories.RoleRepository;
import sk.pizzeria.app.Repositories.UserRepository;
import sk.pizzeria.app.Repositories.UserStateRepository;
import sk.pizzeria.app.Security.AuthUser;

@Service
@RequiredArgsConstructor
public class UserService {

    private static final String DEFAULT_ROLE = "customer";
    private static final String DEFAULT_STATE = "active";

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final UserStateRepository userStateRepository;
    private final PasswordEncoder passwordEncoder;

    @Transactional(readOnly = true)
    public boolean emailExists(String email) {
        return userRepository.existsByEmailIgnoreCase(email.trim());
    }

    @Transactional
    public User registerCustomer(RegisterDto dto) {
        User user = new User();
        user.setName(dto.getName().trim());
        user.setSurname(dto.getSurname().trim());
        user.setEmail(dto.getEmail().trim().toLowerCase());
        user.setPassword(passwordEncoder.encode(dto.getPassword()));
        user.setTelephone(dto.getTelephone() == null || dto.getTelephone().isBlank()
                ? null : dto.getTelephone().trim());
        user.setRole(roleRepository.findBySlug(DEFAULT_ROLE)
                .orElseThrow(() -> new IllegalStateException("V DB chýba rola '" + DEFAULT_ROLE + "'")));
        user.setUserState(userStateRepository.findBySlug(DEFAULT_STATE)
                .orElseThrow(() -> new IllegalStateException("V DB chýba stav '" + DEFAULT_STATE + "'")));
        return userRepository.save(user);
    }
}
