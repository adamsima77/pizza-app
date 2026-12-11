package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;

public record CartItemDto(
        Long pizzaId,
        String pizzaTitle,
        String pizzaSlug,
        Long variantId,
        String sizeName,
        Integer diameterCm,
        BigDecimal unitPrice,
        Integer quantity,
        BigDecimal lineTotal,
        String imageUrl
) {}
