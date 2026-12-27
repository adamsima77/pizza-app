package sk.pizzeria.app.Controllers;

import jakarta.persistence.EntityNotFoundException;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.DeliveryAddressDto;
import sk.pizzeria.app.Dtos.ReorderResultDto;
import sk.pizzeria.app.Dtos.Toast;
import sk.pizzeria.app.Exceptions.EmptyCartException;
import sk.pizzeria.app.Exceptions.UnavailableItemsException;
import sk.pizzeria.app.Security.AuthUser;
import sk.pizzeria.app.Services.CartService;
import sk.pizzeria.app.Services.OrderService;

import java.net.URI;
import java.time.Duration;
import java.util.UUID;

@Controller
@RequiredArgsConstructor
public class CartController {

    public static final String CART_COOKIE_NAME = "cartId";
    public static final String DELIVERY_SESSION_KEY = "deliveryAddress";
    public static final String CHECKOUT_KEY_SESSION_KEY = "checkoutKey";
    private static final Duration CART_COOKIE_MAX_AGE = Duration.ofDays(30);
    private final CartService cartService;
    private final OrderService orderService;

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

    @GetMapping("/dorucenie")
    public String delivery(@AuthenticationPrincipal AuthUser principal,
                           @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                           HttpSession session,
                           RedirectAttributes redirect,
                           Model model) {
        if (cartService.isEmpty(cartId)) {
            redirect.addFlashAttribute("toast", Toast.error("Tvoj košík je prázdny."));
            return "redirect:/kosik";
        }

        if (!model.containsAttribute("delivery")) {
            Long userId = principal != null ? principal.getId() : null;
            DeliveryAddressDto saved = (DeliveryAddressDto) session.getAttribute(DELIVERY_SESSION_KEY);
            model.addAttribute("delivery", cartService.resolveDeliveryAddress(saved, userId));
        }
        return "cart/delivery";
    }

    @PostMapping("/dorucenie")
    public String saveDelivery(@Valid @ModelAttribute("delivery") DeliveryAddressDto delivery,
                               BindingResult bindingResult,
                               @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                               HttpSession session) {
        if (cartService.isEmpty(cartId)) {
            return "redirect:/kosik";
        }
        if (bindingResult.hasErrors()) {
            return "cart/delivery";
        }

        session.setAttribute(DELIVERY_SESSION_KEY, delivery.normalize());
        return "redirect:/potvrdenie";
    }

    @GetMapping("/potvrdenie")
    public String confirmation(@AuthenticationPrincipal AuthUser principal,
                               @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                               HttpSession session,
                               RedirectAttributes redirect,
                               Model model) {
        if (cartService.isEmpty(cartId)) {
            redirect.addFlashAttribute("toast", Toast.error("Tvoj košík je prázdny."));
            return "redirect:/kosik";
        }

        DeliveryAddressDto delivery = (DeliveryAddressDto) session.getAttribute(DELIVERY_SESSION_KEY);
        if (delivery == null) {
            return "redirect:/dorucenie";
        }

        if (session.getAttribute(CHECKOUT_KEY_SESSION_KEY) == null) {
            session.setAttribute(CHECKOUT_KEY_SESSION_KEY, UUID.randomUUID().toString());
        }

        Long userId = principal != null ? principal.getId() : null;
        model.addAttribute("cart", cartService.getCart(cartId, userId));
        model.addAttribute("delivery", delivery);
        return "cart/confirmation";
    }

    @PostMapping("/potvrdenie")
    public String placeOrder(@RequestParam(required = false) String note,
                             @AuthenticationPrincipal AuthUser principal,
                             @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                             HttpSession session,
                             HttpServletResponse response,
                             RedirectAttributes redirect) {

        DeliveryAddressDto delivery = (DeliveryAddressDto) session.getAttribute(DELIVERY_SESSION_KEY);
        String key = (String) session.getAttribute(CHECKOUT_KEY_SESSION_KEY);
        if (delivery == null) return "redirect:/dorucenie";
        if (key == null) return "redirect:/potvrdenie";

        Long userId = principal != null ? principal.getId() : null;

        String identifier;
        try {
            identifier = orderService.placeOrder(cartId, userId, delivery, note, key);
        } catch (EmptyCartException e) {
            redirect.addFlashAttribute("toast", Toast.error("Tvoj košík je prázdny."));
            return "redirect:/kosik";
        } catch (UnavailableItemsException e) {
            if (e.isCartDeleted()) {
                writeCartCookie(response, "", Duration.ZERO);
            }
            redirect.addFlashAttribute("toast", Toast.error(
                    "Tieto pizze už nie sú dostupné a boli odstránené z košíka: "
                            + String.join(", ", e.getTitles()) + "."));
            return "redirect:/kosik";
        } catch (DataIntegrityViolationException e) {
            identifier = orderService.findIdentifierByIdempotencyKey(key).orElse(null);
            if (identifier == null) {
                redirect.addFlashAttribute("toast", Toast.error("Objednávku sa nepodarilo vytvoriť. Skús to prosím znova."));
                return "redirect:/potvrdenie";
            }
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
            return "redirect:/potvrdenie";
        }

        session.removeAttribute(CHECKOUT_KEY_SESSION_KEY);
        writeCartCookie(response, "", Duration.ZERO);
        return "redirect:/objednavka/" + identifier;
    }

    @PostMapping("/objednavky/{identifier}/zopakovat")
    public String reorder(@PathVariable String identifier,
                          @AuthenticationPrincipal AuthUser principal,
                          @CookieValue(name = CART_COOKIE_NAME, required = false) String cartId,
                          HttpServletResponse response,
                          RedirectAttributes redirect) {
        try {
            ReorderResultDto result = cartService.reorder(identifier, cartId, principal.getId());

            String skipped = String.join(", ", result.skippedTitles());

            if (result.addedCount() == 0) {
                redirect.addFlashAttribute("toast", Toast.error(skipped.isEmpty()
                        ? "Nič sa nepridalo, v košíku už máš maximálny počet kusov."
                        : "Nič sa nepridalo. Nedostupné: " + skipped + "."));
                return "redirect:/objednavky/zakaznik";
            }

            writeCartCookie(response, result.cartIdentifier(), CART_COOKIE_MAX_AGE);

            String message = "Do košíka pridané: " + result.addedCount() + " ks.";
            if (!skipped.isEmpty()) {
                message += " Nedostupné: " + skipped + ".";
            }
            redirect.addFlashAttribute("toast", Toast.success(message));
            return "redirect:/kosik";

        } catch (EntityNotFoundException e) {
            redirect.addFlashAttribute("toast", Toast.error("Objednávka neexistuje."));
        } catch (Exception e) {
            redirect.addFlashAttribute("toast", Toast.error("Nastala neočakávaná chyba. Skús to prosím znova."));
        }
        return "redirect:/objednavky/zakaznik";
    }
}