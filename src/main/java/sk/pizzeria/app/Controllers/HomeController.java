package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import sk.pizzeria.app.Services.PizzaService;

@Controller
@RequiredArgsConstructor
class HomeController {

    private final PizzaService pizzaService;

    @GetMapping("/")
    String home(Model model) {
        model.addAttribute("featured", pizzaService.getFeatured(5));
        return "home";
    }
}