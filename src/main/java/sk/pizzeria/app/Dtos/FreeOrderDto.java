package sk.pizzeria.app.Dtos;

import java.time.LocalDateTime;

public record FreeOrderDto(String identifier, String shortId, String summary, LocalDateTime createdAt) {
}
