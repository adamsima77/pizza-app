package sk.pizzeria.app.Entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "order_items")
public class OrderItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "order_id", nullable = false)
    private Order order;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pizza_variant_id")
    private PizzaVariant pizzaVariant;

    @Column(name = "pizza_title", nullable = false)
    private String pizzaTitle;

    @Column(name = "unit_price", nullable = false, precision = 10, scale = 2)
    private BigDecimal unitPrice;

    @Column(name = "pizza_description", columnDefinition = "TEXT")
    private String pizzaDescription;

    @Column(name = "pizza_html_description", columnDefinition = "TEXT")
    private String pizzaHtmlDescription;

    @Column(nullable = false)
    private Integer quantity;

    @Column(name = "size_name", nullable = false)
    private String sizeName;

    @Column(name = "size_diameter_cm", nullable = false)
    private Integer sizeDiameterCm;
}
