package sk.pizzeria.app.Dtos;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

public record CourierOrderDetailDto(
        String identifier,
        String shortId,
        String statusName,
        String statusSlug,
        LocalDateTime createdAt,
        String customerName,
        String customerEmail,
        String customerPhone,
        String phoneHref,
        String street,
        String zipCity,
        String mapsUrl,
        String customerNote,
        List<CourierOrderItemDto> items,
        int itemCount,
        BigDecimal totalPrice,
        List<StatusHistoryEntryDto> history,
        List<StatusActionDto> actions
) {}
