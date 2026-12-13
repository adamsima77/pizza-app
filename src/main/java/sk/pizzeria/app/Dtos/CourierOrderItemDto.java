package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;

public record CourierOrderItemDto(
        String pizzaTitle,
        String sizeName,
        Integer sizeDiameterCm,
        BigDecimal unitPrice,
        Integer quantity,
        BigDecimal lineTotal
) {}