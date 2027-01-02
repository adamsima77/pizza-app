package sk.pizzeria.app.Dtos;

import java.time.LocalDateTime;

public record StatusHistoryEntryDto(
        String statusName,
        String statusSlug,
        LocalDateTime createdAt,
        String changedBy
) {}