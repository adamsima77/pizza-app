package sk.pizzeria.app.Dtos;

import java.time.LocalDateTime;
import java.util.List;

public record KitchenOrderDetailDto(String identifier, String shortId, LocalDateTime createdAt,
                                    String statusName, String statusSlug, String customerName,
                                    String customerNote, List<Item> items, List<Step> steps,
                                    boolean cancellable, List<HistoryEntry> history) {

    public record Item(String pizzaTitle, String sizeName, Integer sizeDiameterCm, Integer quantity) {
    }

    public record Step(String slug, String name, String state, boolean clickable, boolean next) {
    }

    public record HistoryEntry(String statusName, LocalDateTime createdAt, String changedBy) {
    }
}
