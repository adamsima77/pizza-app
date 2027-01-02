package sk.pizzeria.app.Controllers;

import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Dtos.TransitionResult;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.DeliveryService;
import sk.pizzeria.app.Services.OrderClaimService;

@Controller
@RequestMapping("/delivery")
@RequiredArgsConstructor
public class DeliveryController {

    private final DeliveryService deliveryService;


    @GetMapping("/{identifier}")
    public String detail(@PathVariable String identifier,
                         @AuthenticationPrincipal AuthUser user,
                         Model model) {
        model.addAttribute("order", deliveryService.getDetail(identifier, user));
        return "delivery/detail";
    }

    @PostMapping("/{identifier}/status")
    public String changeStatus(@PathVariable String identifier,
                               @RequestParam("status") String status,
                               @AuthenticationPrincipal AuthUser user,
                               RedirectAttributes redirect) {
        try {
            TransitionResult result = deliveryService.changeStatus(identifier, status, user);
            redirect.addFlashAttribute(result.allowed() ? "flashSuccess" : "flashError", result.message());
            redirect.addFlashAttribute("toast", result.allowed()
                    ? Toast.success(result.message())
                    : Toast.error(result.message()));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }
        return "redirect:/delivery/" + identifier;
    }
}