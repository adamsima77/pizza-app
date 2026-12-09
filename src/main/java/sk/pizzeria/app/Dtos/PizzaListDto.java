package sk.pizzeria.app.Dtos;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.List;

public record PizzaListDto(
        Long id,
        String title,
        String slug,
        String mainDescription,
        String htmlDescription,
        List<ImageDto> images,
        List<VariantDto> variants,
        List<String> tags,
        List<IngredientDto> ingredients
) {
    public record ImageDto(String fileUrl, String originalName, boolean main, int sortOrder) {}

    public record VariantDto(Long id, String sizeName, String sizeSlug, int diameterCm, BigDecimal price) {}

    public record IngredientDto(Long id, String name, String type, boolean vegan, boolean vegetarian) {}
    public record TagChip(String name, boolean active, List<String> next) {}
    public ImageDto mainImage() {
        return images.stream().filter(ImageDto::main).findFirst()
                .or(() -> images.stream().findFirst())
                .orElse(null);
    }

    public BigDecimal minPrice() {
        return variants.stream().map(VariantDto::price).min(Comparator.naturalOrder()).orElse(null);
    }
}