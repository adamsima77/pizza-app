package sk.pizzeria.app.Advices;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.CookieValue;
import org.springframework.web.bind.annotation.ModelAttribute;
import sk.pizzeria.app.Controllers.CartController;
import sk.pizzeria.app.Services.CartService;

@ControllerAdvice
@RequiredArgsConstructor
public class CartModelAdvice {

    private final CartService cartService;

    @ModelAttribute("cartCount")
    public int cartCount(@CookieValue(name = CartController.CART_COOKIE_NAME, required = false) String cartId) {
        if (cartId == null || cartId.isBlank()) {
            return 0;
        }
        return cartService.getCurrentCartItemCount(cartId);
    }
}