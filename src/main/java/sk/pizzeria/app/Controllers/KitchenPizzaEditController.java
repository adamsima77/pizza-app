package sk.pizzeria.app.Controllers;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.PizzaForm;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Services.KitchenPizzaEditService;
import sk.pizzeria.app.Services.PizzaImageStorage.InvalidImageException;

@Controller
@RequestMapping("/kitchen/pizzas")
@RequiredArgsConstructor
public class KitchenPizzaEditController {

    private static final String FORM_VIEW = "kitchen/pizza-form";

    private final KitchenPizzaEditService service;

    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("form", service.newForm());
        populate(model, null);
        return FORM_VIEW;
    }

    @PostMapping
    public String create(@Valid @ModelAttribute("form") PizzaForm form, BindingResult result,
                         Model model, RedirectAttributes redirect) {
        checkPrices(form, result);
        if (!result.hasErrors()) {
            try {
                String slug = service.create(form);
                redirect.addFlashAttribute("toast", Toast.success("Pizza bola vytvorená."));
                return "redirect:/kitchen/pizzas/" + slug;
            } catch (InvalidImageException e) {
                result.reject("image.invalid", e.getMessage());
            }
        }
        populate(model, null);
        return FORM_VIEW;
    }

    @GetMapping("/{slug}")
    public String editForm(@PathVariable String slug, Model model) {
        model.addAttribute("form", service.loadForm(slug));
        populate(model, slug);
        return FORM_VIEW;
    }

    @PostMapping("/{slug}")
    public String update(@PathVariable String slug,
                         @Valid @ModelAttribute("form") PizzaForm form, BindingResult result,
                         Model model, RedirectAttributes redirect) {
        checkPrices(form, result);
        if (!result.hasErrors()) {
            try {
                service.update(slug, form);
                redirect.addFlashAttribute("toast", Toast.success("Pizza bola uložená."));
                return "redirect:/kitchen/pizzas/" + slug;
            } catch (InvalidImageException e) {
                result.reject("image.invalid", e.getMessage());
            }
        }
        populate(model, slug);
        return FORM_VIEW;
    }

    @PostMapping("/{slug}/toggle-deleted")
    public String toggleDeleted(@PathVariable String slug, RedirectAttributes redirect) {
        boolean deleted = service.toggleDeleted(slug);
        redirect.addFlashAttribute("toast", Toast.success(deleted ? "Pizza bola vymazaná." : "Pizza bola obnovená."));
        return "redirect:/kitchen/pizzas/" + slug;
    }

    private void checkPrices(PizzaForm form, BindingResult result) {
        if (!form.hasAnyPrice()) {
            result.reject("variants.empty", "Zadaj cenu aspoň pre jednu veľkosť.");
        }
    }

    private void populate(Model model, String slug) {
        model.addAttribute("tags", service.tagOptions());
        model.addAttribute("ingredients", service.ingredientOptions());
        model.addAttribute("sizes", service.sizeOptions());
        if (slug != null) {
            model.addAttribute("pizza", service.getDetail(slug));
        }
    }
}