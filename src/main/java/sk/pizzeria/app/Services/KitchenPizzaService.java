package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import sk.pizzeria.app.Dtos.KitchenPizzaCardDto;
import sk.pizzeria.app.Entities.Ingredient;
import sk.pizzeria.app.Entities.Pizza;
import sk.pizzeria.app.Entities.PizzaImage;
import sk.pizzeria.app.Entities.PizzaVariant;
import sk.pizzeria.app.Entities.Tag;
import sk.pizzeria.app.Repositories.IngredientRepository;
import sk.pizzeria.app.Repositories.PizzaRepository;
import sk.pizzeria.app.Repositories.TagRepository;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.List;

@Service
@RequiredArgsConstructor
public class KitchenPizzaService {

    public static final List<Integer> PAGE_SIZES = List.of(12, 24, 48);
    private static final int DEFAULT_SIZE = 12;

    private final PizzaRepository pizzaRepository;
    private final TagRepository tagRepository;
    private final IngredientRepository ingredientRepository;

    @Transactional(readOnly = true)
    public Page<KitchenPizzaCardDto> getPizzas(String q, String state, String tag,
                                               String ingredient, String diet,
                                               String sort, int page, int size) {
        int safeSize = PAGE_SIZES.contains(size) ? size : DEFAULT_SIZE;
        int safePage = Math.max(page, 1) - 1;

        Sort s = switch (clean(sort)) {
            case "newest" -> Sort.by(Sort.Direction.DESC, "id");
            case "oldest" -> Sort.by(Sort.Direction.ASC, "id");
            default -> Sort.by("title").and(Sort.by("id"));
        };

        String st = clean(state);
        if (!st.equals("active") && !st.equals("deleted")) st = "";
        String d = clean(diet);
        if (!d.equals("vegan") && !d.equals("vegetarian")) d = "";

        return pizzaRepository
                .searchForKitchen(clean(q), st, clean(tag), clean(ingredient), d,
                        PageRequest.of(safePage, safeSize, s))
                .map(this::toCard);
    }

    @Transactional(readOnly = true)
    public List<String> getTagNames() {
        return tagRepository.findAllByOrderByNameAsc().stream().map(Tag::getName).toList();
    }

    @Transactional(readOnly = true)
    public List<String> getIngredientNames() {
        return ingredientRepository.findAllByOrderByNameAsc().stream()
                .map(Ingredient::getName).toList();
    }

    private KitchenPizzaCardDto toCard(Pizza p) {
        String image = p.getImages().stream()
                .sorted(Comparator.comparing((PizzaImage i) -> !Boolean.TRUE.equals(i.getMain()))
                        .thenComparing(PizzaImage::getSortOrder))
                .map(PizzaImage::getFileUrl)
                .findFirst().orElse(null);

        List<BigDecimal> prices = p.getVariants().stream()
                .filter(v -> v.getDeletedAt() == null)
                .map(PizzaVariant::getPrice)
                .toList();

        boolean hasIngredients = !p.getIngredients().isEmpty();
        boolean vegan = hasIngredients && p.getIngredients().stream()
                .allMatch(i -> Boolean.TRUE.equals(i.getVegan()));
        boolean vegetarian = hasIngredients && p.getIngredients().stream()
                .allMatch(i -> Boolean.TRUE.equals(i.getVegetarian()) || Boolean.TRUE.equals(i.getVegan()));

        return new KitchenPizzaCardDto(
                p.getId(), p.getTitle(), p.getSlug(), p.getMainDescription(), image,
                p.getTags().stream().map(Tag::getName).sorted().toList(),
                p.getIngredients().stream().map(Ingredient::getName).sorted().toList(),
                prices.stream().min(Comparator.naturalOrder()).orElse(null),
                prices.stream().max(Comparator.naturalOrder()).orElse(null),
                prices.size(),
                vegan, vegetarian,
                p.getDeletedAt() != null
        );
    }

    private String clean(String v) {
        return v == null ? "" : v.trim();
    }
}