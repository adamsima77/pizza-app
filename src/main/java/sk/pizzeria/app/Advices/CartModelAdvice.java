package sk.pizzeria.app.Advices;

import org.springframework.web.bind.annotation.ModelAttribute;

public class CartModelAdvice {
    @ModelAttribute("cartCount")
    public int cartCount() {
        return 0;
    }
}
