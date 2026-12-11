package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.util.List;

public record CartDto(String identifier, List<CartItemDto> items, BigDecimal total) {
    public static CartDto empty() {
        return new CartDto(null, List.of(), BigDecimal.ZERO);
    }
}

