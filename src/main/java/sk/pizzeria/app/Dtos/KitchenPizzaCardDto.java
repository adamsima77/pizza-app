package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.util.List;

public record KitchenPizzaCardDto(
        Long id,
        String title,
        String slug,
        String description,
        String imageUrl,
        List<String> tags,
        List<String> ingredients,
        BigDecimal minPrice,
        BigDecimal maxPrice,
        int variantCount,
        boolean vegan,
        boolean vegetarian,
        boolean deleted
) {}