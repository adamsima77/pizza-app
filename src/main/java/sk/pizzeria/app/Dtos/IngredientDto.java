package sk.pizzeria.app.Dtos;

import sk.pizzeria.app.Entities.IngredientType;

import java.util.EnumMap;
import java.util.Map;

public record IngredientDto(Long id, String name, IngredientType type,
                            Boolean vegan, Boolean vegetarian, Long pizzaCount) {

    public static final Map<IngredientType, String> LABELS = new EnumMap<>(IngredientType.class);

    static {
        LABELS.put(IngredientType.CHEESE, "Syr");
        LABELS.put(IngredientType.MEAT, "Mäso");
        LABELS.put(IngredientType.VEGETABLE, "Zelenina");
        LABELS.put(IngredientType.FRUIT, "Ovocie");
        LABELS.put(IngredientType.SAUCE, "Omáčka");
        LABELS.put(IngredientType.HERB, "Bylinky");
        LABELS.put(IngredientType.OTHER, "Iné");
    }

    public String typeLabel() {
        return type == null ? "" : LABELS.getOrDefault(type, type.name());
    }

    public boolean isVegan() {
        return Boolean.TRUE.equals(vegan);
    }

    public boolean isVegetarian() {
        return Boolean.TRUE.equals(vegetarian);
    }

    public boolean inUse() {
        return pizzaCount != null && pizzaCount > 0;
    }

    public String usageText() {
        long n = pizzaCount == null ? 0 : pizzaCount;
        return "Ingrediencia sa používa v " + n + (n == 1 ? " pizzi" : " pizzách")
                + ", preto ju nie je možné vymazať.";
    }
}