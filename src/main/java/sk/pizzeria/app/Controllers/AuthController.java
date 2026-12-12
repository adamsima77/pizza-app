package sk.pizzeria.app.Controllers;

import org.springframework.ui.Model;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.RegisterDto;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.UserService;

@Controller
@RequiredArgsConstructor
public class AuthController {

    private final UserService userService;

    @GetMapping("/login")
    public String login(@AuthenticationPrincipal AuthUser user) {
        return user != null ? "redirect:/pages/dashboard" : "auth/login";
    }

    @GetMapping("/register")
    public String registerForm(@AuthenticationPrincipal AuthUser user, Model model) {
        if (user != null) return "redirect:/dashboard";
        model.addAttribute("form", new RegisterDto());
        return "auth/register";
    }

    @PostMapping("/register")
    public String register(@Valid @ModelAttribute("form") RegisterDto form, BindingResult result) {
        if (!result.hasFieldErrors("password")
                && !form.getPassword().equals(form.getPasswordConfirmation())) {
            result.rejectValue("passwordConfirmation", "mismatch", "Heslá sa nezhodujú");
        }
        if (!result.hasFieldErrors("email") && userService.emailExists(form.getEmail())) {
            result.rejectValue("email", "taken", "Tento e-mail je už zaregistrovaný");
        }
        if (result.hasErrors()) {
            return "auth/register";
        }
        userService.registerCustomer(form);
        return "redirect:/login?registered";
    }
}