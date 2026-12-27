package sk.pizzeria.app.Dtos;

import java.time.LocalDateTime;

public record KitchenOrderCardDto(String identifier, String shortId, String summary, int itemCount,
                                  String statusName, String statusSlug, LocalDateTime createdAt) {
}
