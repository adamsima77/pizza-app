package sk.pizzeria.app.Controllers;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.IngredientDto;
import sk.pizzeria.app.Dtos.IngredientForm;
import sk.pizzeria.app.Entities.IngredientType;
import sk.pizzeria.app.Services.IngredientService;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/kitchen/ingredients")
public class KitchenIngredientController {

    private static final String FORM_VIEW = "kitchen/ingredients/form";

    private final IngredientService ingredientService;

    @ModelAttribute("typeOptions")
    public Map<IngredientType, String> typeOptions() {
        return IngredientDto.LABELS;
    }

    @GetMapping
    public String index(@RequestParam(defaultValue = "1") int page,
                        @RequestParam(defaultValue = "10") int size,
                        @RequestParam(required = false) String q,
                        Model model) {
        Page<IngredientDto> ingredients = ingredientService.getIngredients(q, page, size);
        model.addAttribute("ingredients", ingredients);
        model.addAttribute("q", q == null ? "" : q);
        model.addAttribute("size", size);
        return "kitchen/ingredients/list";
    }

    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("form", new IngredientForm());
        return FORM_VIEW;
    }

    @PostMapping
    public String create(@Valid @ModelAttribute("form") IngredientForm form,
                         BindingResult result,
                         RedirectAttributes ra) {
        if (!result.hasFieldErrors("name") && ingredientService.nameExists(form.getName(), null)) {
            result.rejectValue("name", "duplicate", "Ingrediencia s týmto názvom už existuje");
        }
        if (result.hasErrors()) {
            return FORM_VIEW;
        }
        IngredientDto created = ingredientService.create(form);
        ra.addFlashAttribute("success", "Ingrediencia bola vytvorená.");
        return "redirect:/kitchen/ingredients/" + created.id();
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        IngredientDto ingredient = ingredientService.getIngredient(id);
        model.addAttribute("ingredient", ingredient);
        model.addAttribute("form", new IngredientForm(ingredient.name(), ingredient.type(),
                ingredient.isVegan(), ingredient.isVegetarian()));
        return FORM_VIEW;
    }

    @PostMapping("/{id}")
    public String update(@PathVariable Long id,
                         @Valid @ModelAttribute("form") IngredientForm form,
                         BindingResult result,
                         Model model,
                         RedirectAttributes ra) {
        if (!result.hasFieldErrors("name") && ingredientService.nameExists(form.getName(), id)) {
            result.rejectValue("name", "duplicate", "Ingrediencia s týmto názvom už existuje");
        }
        if (result.hasErrors()) {
            model.addAttribute("ingredient", ingredientService.getIngredient(id));
            return FORM_VIEW;
        }
        ingredientService.update(id, form);
        ra.addFlashAttribute("success", "Ingrediencia bola uložená.");
        return "redirect:/kitchen/ingredients/" + id;
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, RedirectAttributes ra) {
        try {
            ingredientService.delete(id);
        } catch (IllegalStateException e) {
            ra.addFlashAttribute("error", e.getMessage());
            return "redirect:/kitchen/ingredients/" + id;
        }
        ra.addFlashAttribute("success", "Ingrediencia bola vymazaná.");
        return "redirect:/kitchen/ingredients";
    }
}