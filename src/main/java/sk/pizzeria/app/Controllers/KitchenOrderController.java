package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.KitchenOrderFilterDto;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Dtos.TransitionResult;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.KitchenOrderService;
import sk.pizzeria.app.Services.OrderClaimService;

@Controller
@RequestMapping("/kitchen/orders")
@RequiredArgsConstructor
public class KitchenOrderController {

    private final KitchenOrderService kitchenOrderService;
    private final OrderClaimService orderClaimService;

    @GetMapping
    public String list(@ModelAttribute("filter") KitchenOrderFilterDto filter,
                       @AuthenticationPrincipal AuthUser user,
                       Model model) {
        model.addAttribute("result", kitchenOrderService.getOrders(filter, user));
        model.addAttribute("freeOrders", orderClaimService.freeForKitchen());
        model.addAttribute("statuses", kitchenOrderService.getStatusOptions());
        model.addAttribute("pageSizes", KitchenOrderService.PAGE_SIZES);
        return "kitchen/orders";
    }

    @GetMapping("/{identifier}")
    public String detail(@PathVariable String identifier,
                         @AuthenticationPrincipal AuthUser user,
                         Model model) {
        model.addAttribute("order", kitchenOrderService.getDetail(identifier, user));
        return "kitchen/order-detail";
    }

    @PostMapping("/{identifier}/status")
    public String changeStatus(@PathVariable String identifier,
                               @RequestParam("status") String status,
                               @AuthenticationPrincipal AuthUser user,
                               RedirectAttributes redirect) {
        TransitionResult result = kitchenOrderService.changeStatus(identifier, status, user);
        redirect.addFlashAttribute("toast", result.allowed()
                ? Toast.success(result.message())
                : Toast.error(result.message()));
        return "redirect:/kitchen/orders/" + identifier;
    }

    @GetMapping("/live")
    public String live(@ModelAttribute("filter") KitchenOrderFilterDto filter,
                       @AuthenticationPrincipal AuthUser user,
                       Model model) {
        model.addAttribute("result", kitchenOrderService.getOrders(filter, user));
        model.addAttribute("freeOrders", orderClaimService.freeForKitchen());
        return "kitchen/orders :: live";
    }
}