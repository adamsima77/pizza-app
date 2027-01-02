package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Exceptions.OrderAlreadyClaimedException;
import sk.pizzeria.app.Services.OrderClaimService;

@Controller
@RequiredArgsConstructor
public class OrderClaimController {

    private final OrderClaimService claimService;

    @PostMapping("/kitchen/orders/{id}/claim")
    public String claimByCook(@PathVariable String id, Authentication auth, RedirectAttributes ra) {
        try {
            claimService.claimByCook(id, auth.getName());
            ra.addFlashAttribute("toast", Toast.success("Objednávka je tvoja."));
        } catch (OrderAlreadyClaimedException e) {
            ra.addFlashAttribute("toast", Toast.error(e.getMessage()));
        }
        return "redirect:/kitchen/orders";
    }

    @PostMapping("/delivery/{id}/claim")
    public String claimByCourier(@PathVariable String id, Authentication auth, RedirectAttributes ra) {
        try {
            claimService.claimByCourier(id, auth.getName());
            ra.addFlashAttribute("toast", Toast.success("Objednávka je tvoja."));
        } catch (OrderAlreadyClaimedException e) {
            ra.addFlashAttribute("toast", Toast.error(e.getMessage()));
        }
        return "redirect:/delivery";
    }
}