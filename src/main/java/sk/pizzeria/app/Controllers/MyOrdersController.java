package sk.pizzeria.app.Controllers;

import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.MyOrdersFilterDto;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Exceptions.OrderNotCancellableException;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.OrderService;

@Controller
@RequestMapping("/objednavky")
@RequiredArgsConstructor
public class MyOrdersController {

    private final OrderService orderService;

    @GetMapping("/zakaznik")
    public String list(@AuthenticationPrincipal AuthUser principal,
                       @ModelAttribute("filter") MyOrdersFilterDto filter,
                       Model model) {
        model.addAttribute("orders", orderService.getMyOrders(principal.getId(), filter));
        model.addAttribute("statuses", orderService.getStatusOptions());
        model.addAttribute("pageSizes", OrderService.PAGE_SIZES);
        return "customer/list";
    }

    @PostMapping("/{identifier}/zrusit")
    public String cancel(@AuthenticationPrincipal AuthUser principal,
                         @PathVariable String identifier,
                         RedirectAttributes redirect) {
        try {
            orderService.cancelOrder(identifier, principal.getId());
            redirect.addFlashAttribute("toast", Toast.success("Objednávka bola zrušená !."));
        } catch (EntityNotFoundException | OrderNotCancellableException e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }
        return "redirect:/objednavky/zakaznik";
    }

    @GetMapping("/zakaznik/{identifier}")
    public String detail(@AuthenticationPrincipal AuthUser principal,
                         @PathVariable String identifier,
                         Model model) {
        model.addAttribute("order", orderService.getCustomerOrderDetail(identifier, principal.getId()));
        return "customer/detail";
    }
}