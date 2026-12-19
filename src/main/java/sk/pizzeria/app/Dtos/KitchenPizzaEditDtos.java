package sk.pizzeria.app.Dtos;

import java.util.List;

public final class KitchenPizzaEditDtos {
    private KitchenPizzaEditDtos() {}

    public record Option(Long id, String name) {}

    public record SizeOption(Integer id, String name, Integer diameterCm) {}

    public record ImageRow(Long id, String url, String name, boolean main) {}

    public record Detail(Long id, String title, String slug, boolean deleted, List<ImageRow> images) {}
}