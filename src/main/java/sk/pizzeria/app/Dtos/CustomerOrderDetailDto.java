package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public record CustomerOrderDetailDto(
        String identifier,
        String shortId,
        LocalDateTime createdAt,
        String statusName,
        String statusSlug,
        String customerName,
        String customerEmail,
        String customerPhone,
        String phoneHref,
        String street,
        String zipCity,
        String customerNote,
        int itemCount,
        BigDecimal totalPrice,
        List<CustomerOrderItemDto> items,
        List<CustomerOrderHistoryDto> history
) {
    public record CustomerOrderItemDto(
            String pizzaTitle,
            String sizeName,
            Integer sizeDiameterCm,
            int quantity,
            BigDecimal lineTotal
    ) {}

    public record CustomerOrderHistoryDto(
            String statusName,
            LocalDateTime createdAt
    ) {}
}