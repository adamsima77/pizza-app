package sk.pizzeria.app.Dtos;

import java.util.List;

public record KitchenOrderPageDto(List<KitchenOrderCardDto> orders, int page, int size,
                                  int totalPages, long totalElements) {
}
