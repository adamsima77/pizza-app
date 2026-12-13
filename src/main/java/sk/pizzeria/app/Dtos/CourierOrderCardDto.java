package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record CourierOrderCardDto(
        String identifier,
        String shortId,
        String customerName,
        String address,
        BigDecimal totalPrice,
        int itemCount,
        String statusName,
        String statusSlug,
        LocalDateTime createdAt
) {}