package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import sk.pizzeria.app.Dtos.KitchenPizzaCardDto;
import sk.pizzeria.app.Services.KitchenPizzaService;

@Controller
@RequestMapping("/kitchen/pizzas")
@RequiredArgsConstructor
public class KitchenPizzaController {

    private final KitchenPizzaService service;

    @GetMapping
    public String list(@RequestParam(defaultValue = "") String q,
                       @RequestParam(defaultValue = "") String state,
                       @RequestParam(defaultValue = "") String tag,
                       @RequestParam(defaultValue = "") String ingredient,
                       @RequestParam(defaultValue = "") String diet,
                       @RequestParam(defaultValue = "title") String sort,
                       @RequestParam(defaultValue = "1") int page,
                       @RequestParam(defaultValue = "12") int size,
                       Model model) {

        Page<KitchenPizzaCardDto> pizzas = service.getPizzas(q, state, tag, ingredient, diet, sort, page, size);

        model.addAttribute("pizzas", pizzas);
        model.addAttribute("q", q.trim());
        model.addAttribute("activeState", state.trim());
        model.addAttribute("activeTag", tag.trim());
        model.addAttribute("activeIngredient", ingredient.trim());
        model.addAttribute("activeDiet", diet.trim());
        model.addAttribute("activeSort", sort.trim());
        model.addAttribute("size", size);
        model.addAttribute("tags", service.getTagNames());
        model.addAttribute("ingredients", service.getIngredientNames());
        return "kitchen/pizzas";
    }
}