package sk.pizzeria.app.Advices;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;
import sk.pizzeria.app.Security.AuthUser;

@ControllerAdvice
public class GlobalModelAttributes {

    @ModelAttribute("currentUser")
    public AuthUser currentUser(@AuthenticationPrincipal AuthUser user) {
        return user;
    }
}