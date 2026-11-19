package sk.pizzeria.app.Entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "cart_items")
public class CartItem {

    @EmbeddedId
    private CartItemId id = new CartItemId();

    @MapsId("cartId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "cart_id", nullable = false)
    private Cart cart;

    @MapsId("pizzaVariantId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "pizza_variant_id", nullable = false)
    private PizzaVariant pizzaVariant;

    @Column(nullable = false)
    private Integer quantity = 1;

    public CartItem(Cart cart, PizzaVariant pizzaVariant, Integer quantity) {
        this.cart = cart;
        this.pizzaVariant = pizzaVariant;
        this.quantity = quantity;
    }
}
