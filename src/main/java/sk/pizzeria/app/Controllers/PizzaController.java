package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import sk.pizzeria.app.Dtos.PizzaListDto;
import sk.pizzeria.app.Dtos.PizzaListDto.TagChip;
import sk.pizzeria.app.Services.PizzaService;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequiredArgsConstructor
public class PizzaController {

    private final PizzaService pizzaService;

    @GetMapping("/pizzas")
    public String index(@RequestParam(defaultValue = "1") int page,
                        @RequestParam(defaultValue = "12") int perPage,
                        @RequestParam(required = false) String search,
                        @RequestParam(required = false) List<String> tags,
                        Model model) {

        Page<PizzaListDto> pizzas = pizzaService.getPizzas(search, tags, page, perPage);

        List<String> selected = tags == null ? List.of() : tags;

        List<TagChip> chips = pizzaService.getAllTagNames().stream().map(t -> {
            boolean active = selected.contains(t);
            List<String> next = new ArrayList<>(selected);
            if (active) next.remove(t); else next.add(t);
            return new TagChip(t, active, next.isEmpty() ? null : next);
        }).toList();

        model.addAttribute("pizzas", pizzas);
        model.addAttribute("search", search == null ? "" : search);
        model.addAttribute("selectedTags", selected);
        model.addAttribute("chips", chips);
        model.addAttribute("perPageOptions", List.of(6, 12, 24, 48));

        return "pizzas/index";
    }

    @GetMapping("/pizzas/{slug}")
    public String show(@PathVariable String slug, Model model) {
        model.addAttribute("pizza", pizzaService.getPizza(slug));
        return "pizzas/detail";
    }
}