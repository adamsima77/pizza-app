package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import sk.pizzeria.app.Services.OrderService;

@Controller
@RequiredArgsConstructor
public class OrderController {

    private final OrderService orderService;

    @GetMapping("/objednavka/{identifier}")
    public String detail(@PathVariable String identifier, Model model) {
        model.addAttribute("order", orderService.getByIdentifier(identifier));
        return "order/detail";
    }
}
