package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.OrderClaimService;
import sk.pizzeria.app.Services.OrderService;

@Controller
@RequiredArgsConstructor
public class OrderController {

    private final OrderService orderService;
    private final OrderClaimService orderClaimService;

    @GetMapping("/objednavka/{identifier}")
    public String detail(@PathVariable String identifier,
                         @AuthenticationPrincipal AuthUser user,
                         Model model) {
        Long userId = user == null ? null : user.getId();
        model.addAttribute("order", orderService.getByIdentifier(identifier, userId));
        return "order/detail";
    }

    @GetMapping("/delivery")
    public String courierOrders(@AuthenticationPrincipal AuthUser user,
                                @RequestParam(required = false) String status,
                                @RequestParam(name = "q", required = false) String q,
                                Model model) {
        String activeStatus = status == null ? "" : status.trim();
        String query = q == null ? "" : q.trim();

        model.addAttribute("orders", orderService.getCourierOrders(user.getId(), activeStatus, query));
        model.addAttribute("freeOrders", orderClaimService.freeForDelivery());
        model.addAttribute("statuses", orderService.getStatusOptions());
        model.addAttribute("activeStatus", activeStatus);
        model.addAttribute("q", query);
        return "delivery/orders";
    }
}