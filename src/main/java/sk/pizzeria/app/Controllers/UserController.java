package sk.pizzeria.app.Controllers;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.PasswordChangeDto;
import sk.pizzeria.app.Dtos.ProfileDto;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Security.PrincipalRefresher;
import sk.pizzeria.app.Services.AddressService;
import sk.pizzeria.app.Services.UserService;

@Controller
@RequestMapping("/profile")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;
    private final AddressService addressService;
    private final PrincipalRefresher principalRefresher;

    @GetMapping
    public String profile(@AuthenticationPrincipal AuthUser user, Model model) {
        model.addAttribute("profile", userService.getProfile(user.getId()));
        model.addAttribute("passwordForm", new PasswordChangeDto());
        model.addAttribute("addresses", addressService.list(user.getId()));
        return "profile/edit";
    }

    @PostMapping
    public String updateProfile(@AuthenticationPrincipal AuthUser user,
                                Authentication authentication,
                                @Valid @ModelAttribute("profile") ProfileDto profile,
                                BindingResult binding,
                                Model model,
                                RedirectAttributes redirect,
                                HttpServletRequest request,
                                HttpServletResponse response) {
        if (binding.hasErrors()) {
            model.addAttribute("passwordForm", new PasswordChangeDto());
            model.addAttribute("addresses", addressService.list(user.getId()));
            return "profile/edit";
        }

        try {
            userService.updateProfile(user.getId(), profile);
            principalRefresher.refresh(authentication, request, response);

            redirect.addFlashAttribute("flashSuccess", "Údaje boli uložené.");
            redirect.addFlashAttribute("toast", Toast.success("Údaje boli uložené."));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return "redirect:/profile";
    }

    @PostMapping("/password")
    public String changePassword(@AuthenticationPrincipal AuthUser user,
                                 Authentication authentication,
                                 @Valid @ModelAttribute("passwordForm") PasswordChangeDto form,
                                 BindingResult binding,
                                 Model model,
                                 RedirectAttributes redirect,
                                 HttpServletRequest request,
                                 HttpServletResponse response) {
        boolean newOk = !binding.hasFieldErrors("newPassword");

        if (newOk && !binding.hasFieldErrors("confirmPassword")
                && !form.getNewPassword().equals(form.getConfirmPassword())) {
            binding.rejectValue("confirmPassword", "mismatch", "Heslá sa nezhodujú.");
        }
        if (newOk && !binding.hasFieldErrors("currentPassword")
                && form.getNewPassword().equals(form.getCurrentPassword())) {
            binding.rejectValue("newPassword", "same", "Nové heslo musí byť iné ako aktuálne.");
        }
        if (!binding.hasErrors() && !userService.changePassword(user.getId(), form)) {
            binding.rejectValue("currentPassword", "wrong", "Aktuálne heslo nie je správne.");
        }

        if (binding.hasErrors()) {
            model.addAttribute("profile", userService.getProfile(user.getId()));
            model.addAttribute("addresses", addressService.list(user.getId()));
            return "profile/edit";
        }

        try {
            principalRefresher.refresh(authentication, request, response);

            redirect.addFlashAttribute("flashSuccess", "Heslo bolo zmenené.");
            redirect.addFlashAttribute("toast", Toast.success("Heslo bolo zmenené."));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return "redirect:/profile";
    }
}