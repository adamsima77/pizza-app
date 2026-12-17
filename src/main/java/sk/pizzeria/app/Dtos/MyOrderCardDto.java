package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record MyOrderCardDto(
        String identifier,
        String shortId,
        BigDecimal totalPrice,
        int itemCount,
        String itemsSummary,
        String statusName,
        String statusSlug,
        LocalDateTime createdAt,
        boolean canCancel
) {
}