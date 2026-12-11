package sk.pizzeria.app.Controllers;

import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.CartService;
import java.net.URI;
import java.time.Duration;

@Controller
@RequiredArgsConstructor
public class CartController {

    public static final String CART_COOKIE_NAME = "cartId";
    private static final Duration CART_COOKIE_MAX_AGE = Duration.ofDays(30);
    private final CartService cartService;

    @GetMapping("/kosik")
    public String kosik(@AuthenticationPrincipal AuthUser principal,
                        @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                        Model model) {
        Long userId = principal != null ? principal.getId() : null;
        model.addAttribute("cart", cartService.getCart(cartId, userId));
        return "cart/index";
    }

    @PostMapping("/cart/add")
    public String add(@RequestParam Long variantId,
                      @RequestParam(defaultValue = "1") int quantity,
                      @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                      @AuthenticationPrincipal AuthUser principal,
                      @RequestHeader(value = "Referer", required = false) String referer,
                      HttpServletResponse response,
                      RedirectAttributes redirect) {

        Long userId = principal != null ? principal.getId() : null;

        try {
            String newIdentifier = cartService.addItem(cartId, userId, variantId, quantity);
            writeCartCookie(response, newIdentifier, CART_COOKIE_MAX_AGE);
            redirect.addFlashAttribute("toast", Toast.success("Pizza bola pridaná do košíka."));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return "redirect:" + backPath(referer);
    }

    @PostMapping("/cart/remove")
    public String removeFromCart(@RequestParam Long variantId,
                                 @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                                 @RequestHeader(value = "Referer", required = false) String referer,
                                 HttpServletResponse response,
                                 RedirectAttributes redirect) {
        try {
            boolean cartDeleted = cartService.removeItem(cartId, variantId);
            if (cartDeleted) {
                writeCartCookie(response, "", Duration.ZERO);
            }
            redirect.addFlashAttribute("toast", Toast.success("Pizza bola odstránená z košíka."));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return "redirect:" + backPath(referer);
    }

    @PostMapping("/cart/change-quantity")
    public String changeQuantity(@RequestParam Long variantId,
                                 @RequestParam Integer quantity,
                                 @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                                 @RequestHeader(value = "Referer", required = false) String referer,
                                 HttpServletResponse response,
                                 RedirectAttributes redirect)
    {
        try {
            boolean cartDeleted = cartService.changeQuantity(variantId, quantity, cartId);
            if (cartDeleted) {
                writeCartCookie(response, "", Duration.ZERO);
            }
        } catch(Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }

        return "redirect:" + backPath(referer);
    }

    private void writeCartCookie(HttpServletResponse response, String value, Duration maxAge) {
        ResponseCookie cookie = ResponseCookie.from(CART_COOKIE_NAME, value)
                .path("/")
                .maxAge(maxAge)
                .httpOnly(true)
                .sameSite("Lax")
                .build();
        response.addHeader(HttpHeaders.SET_COOKIE, cookie.toString());
    }

    private String backPath(String referer) {
        if (referer == null) return "/pizzas";
        try {
            String path = URI.create(referer).getRawPath();
            return (path != null && path.startsWith("/") && !path.startsWith("//")) ? path : "/pizzas";
        } catch (IllegalArgumentException e) {
            return "/pizzas";
        }
    }
}