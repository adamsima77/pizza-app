package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.util.List;

public record OrderDto(String identifier, String customerName, String customerSurname,
                       String customerEmail, String customerTelephone,
                       String deliveryStreet, String deliveryHouseNumber,
                       String deliveryZip, String deliveryCity,
                       String customerNote, BigDecimal totalPrice,
                       List<OrderItemDto> items) {}
