package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;

public record OrderItemDto(String pizzaTitle, String sizeName, Integer sizeDiameterCm,
                           BigDecimal unitPrice, int quantity, BigDecimal lineTotal) {}
