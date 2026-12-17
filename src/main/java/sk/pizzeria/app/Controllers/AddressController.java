package sk.pizzeria.app.Controllers;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.AddressDto;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.AddressService;

@Controller
@RequestMapping("/profile/addresses")
@RequiredArgsConstructor
public class AddressController {

    private static final String VIEW = "profile/address-form";
    private static final String REDIRECT = "redirect:/profile#addresses";

    private final AddressService addressService;

    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("address", new AddressDto());
        return form(model, "Nová adresa", "/profile/addresses");
    }

    @PostMapping
    public String create(@AuthenticationPrincipal AuthUser user,
                         @Valid @ModelAttribute("address") AddressDto dto,
                         BindingResult binding,
                         Model model,
                         RedirectAttributes redirect) {
        if (binding.hasErrors()) {
            return form(model, "Nová adresa", "/profile/addresses");
        }

        try {
            addressService.create(user.getId(), dto);
            redirect.addFlashAttribute("flashSuccess", "Adresa bola pridaná.");
            redirect.addFlashAttribute("toast", Toast.success("Adresa bola pridaná."));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return REDIRECT;
    }

    @GetMapping("/{id}/edit")
    public String editForm(@AuthenticationPrincipal AuthUser user,
                           @PathVariable Long id,
                           Model model) {
        model.addAttribute("address", addressService.getForm(user.getId(), id));
        return form(model, "Upraviť adresu", "/profile/addresses/" + id);
    }

    @PostMapping("/{id}")
    public String update(@AuthenticationPrincipal AuthUser user,
                         @PathVariable Long id,
                         @Valid @ModelAttribute("address") AddressDto dto,
                         BindingResult binding,
                         Model model,
                         RedirectAttributes redirect) {
        if (binding.hasErrors()) {
            return form(model, "Upraviť adresu", "/profile/addresses/" + id);
        }

        try {
            addressService.update(user.getId(), id, dto);
            redirect.addFlashAttribute("flashSuccess", "Adresa bola upravená.");
            redirect.addFlashAttribute("toast", Toast.success("Aktuálna adresa bola upravená."));
        } catch(Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return REDIRECT;
    }

    @PostMapping("/{id}/current")
    public String setCurrent(@AuthenticationPrincipal AuthUser user,
                             @PathVariable Long id,
                             RedirectAttributes redirect) {
        try {
            addressService.setCurrent(user.getId(), id);
            redirect.addFlashAttribute("flashSuccess", "Aktuálna adresa bola zmenená.");
            redirect.addFlashAttribute("toast", Toast.success("Aktuálna adresa bola zmenená."));
        } catch(Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return REDIRECT;
    }

    @PostMapping("/{id}/delete")
    public String delete(@AuthenticationPrincipal AuthUser user,
                         @PathVariable Long id,
                         RedirectAttributes redirect) {

        try {
            addressService.delete(user.getId(), id);
            redirect.addFlashAttribute("flashSuccess", "Adresa bola zmazaná.");
            redirect.addFlashAttribute("toast", Toast.success("Adresa bola úspešne zmazaná !"));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }
        return REDIRECT;
    }

    private String form(Model model, String title, String action) {
        model.addAttribute("formTitle", title);
        model.addAttribute("formAction", action);
        return VIEW;
    }
}