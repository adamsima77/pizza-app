package sk.pizzeria.app.Security;

import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.User;

import java.util.Collection;

public class AuthUser extends User {

    private final Long id;
    private final String fullName;

    public AuthUser(Long id, String fullName, String email, String password,
                    boolean enabled, Collection<? extends GrantedAuthority> authorities) {
        super(email, password, enabled, true, true, true, authorities);
        this.id = id;
        this.fullName = fullName;
    }

    public Long getId() {
        return id;
    }

    public String getFullName() {
        return fullName;
    }

    public boolean hasRole(String role) {
        String normalized = "ROLE_" + role.toUpperCase().replace('-', '_');
        return getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals(normalized));
    }

    public String getHomePath() {
        if (hasRole("ADMIN")) return "/admin";
        if (hasRole("COOK")) return "/kitchen/pizzas";
        if (hasRole("COURIER")) return "/delivery";
        return "/objednavky/zakaznik";
    }
}