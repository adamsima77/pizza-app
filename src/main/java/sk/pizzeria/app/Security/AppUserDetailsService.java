package sk.pizzeria.app.Security;

import lombok.RequiredArgsConstructor;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import sk.pizzeria.app.Repositories.UserRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AppUserDetailsService implements UserDetailsService {

    private final UserRepository userRepository;

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        var user = userRepository.findByEmailIgnoreCase(email)
                .orElseThrow(() -> new UsernameNotFoundException("Používateľ neexistuje"));

        if (user.getRole() == null || user.getRole().getSlug() == null || user.getRole().getSlug().isBlank()) {
            throw new UsernameNotFoundException("Používateľ nemá priradenú rolu");
        }

        boolean enabled = user.getDeletedAt() == null
                && user.getUserState() != null
                && "active".equals(user.getUserState().getSlug());

        String authority = "ROLE_" + user.getRole().getSlug().trim().toUpperCase().replace('-', '_');

        return new AuthUser(
                user.getId(),
                user.getName() + " " + user.getSurname(),
                user.getEmail(),
                user.getPassword(),
                enabled,
                List.of(new SimpleGrantedAuthority(authority)));
    }
}