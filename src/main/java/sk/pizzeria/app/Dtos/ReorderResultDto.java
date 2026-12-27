package sk.pizzeria.app.Dtos;

import java.util.List;

public record ReorderResultDto(
        String cartIdentifier,
        int addedCount,
        List<String> skippedTitles
) {}