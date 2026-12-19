package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import sk.pizzeria.app.Dtos.PizzaListDto;
import sk.pizzeria.app.Dtos.PizzaListDto.*;
import sk.pizzeria.app.Entities.Pizza;
import sk.pizzeria.app.Entities.Tag;
import sk.pizzeria.app.Repositories.PizzaRepository;
import sk.pizzeria.app.Repositories.TagRepository;

import java.util.Comparator;
import java.util.List;

@Service
@RequiredArgsConstructor
public class PizzaService {

    private static final int MAX_PER_PAGE = 50;

    private final PizzaRepository pizzaRepository;
    private final TagRepository tagRepository;

    @Transactional(readOnly = true)
    public List<String> getAllTagNames() {
        return tagRepository.findAllByOrderByNameAsc().stream().map(Tag::getName).toList();
    }

    @Transactional(readOnly = true)
    public Page<PizzaListDto> getPizzas(String search, List<String> tags, int page, int perPage) {
        String q = search == null ? "" : search.trim();

        List<String> tagNames = tags == null ? List.of() : tags.stream()
                .filter(t -> t != null && !t.isBlank())
                .map(String::trim)
                .distinct()
                .toList();

        int safePage = Math.max(page, 1) - 1;
        int safeSize = Math.min(Math.max(perPage, 1), MAX_PER_PAGE);
        Pageable pageable = PageRequest.of(safePage, safeSize, Sort.by("title").and(Sort.by("id")));

        List<String> tagParam = tagNames.isEmpty() ? List.of("") : tagNames;

        return pizzaRepository
                .search(q, tagParam, tagNames.size(), pageable)
                .map(this::toDto);
    }

    private PizzaListDto toDto(Pizza p) {
        return new PizzaListDto(
                p.getId(),
                p.getTitle(),
                p.getSlug(),
                p.getMainDescription(),
                p.getHtmlDescription(),
                p.getImages().stream()
                        .sorted(Comparator.comparing(i -> i.getSortOrder()))
                        .map(i -> new ImageDto(i.getFileUrl(), i.getOriginalName(),
                                Boolean.TRUE.equals(i.getMain()), i.getSortOrder()))
                        .toList(),
                p.getVariants().stream()
                        .filter(v -> v.getDeletedAt() == null)
                        .sorted(Comparator.comparing(v -> v.getSize().getDiameterCm()))
                        .map(v -> new VariantDto(v.getId(), v.getSize().getName(), v.getSize().getSlug(),
                                v.getSize().getDiameterCm(), v.getPrice()))
                        .toList(),
                p.getTags().stream().map(t -> t.getName()).sorted().toList(),
                p.getIngredients().stream()
                        .map(i -> new IngredientDto(i.getId(), i.getName(), i.getType().name(),
                                Boolean.TRUE.equals(i.getVegan()), Boolean.TRUE.equals(i.getVegetarian())))
                        .toList()
        );
    }

    @Transactional(readOnly = true)
    public List<PizzaListDto> getFeatured(int limit) {
        return pizzaRepository
                .findByDeletedAtIsNull(PageRequest.of(0, limit, Sort.by("id")))
                .stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional(readOnly = true)
    public PizzaListDto getPizza(String slug) {
        return pizzaRepository.findBySlugAndDeletedAtIsNull(slug).map(this::toDto).orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Pizza so slugom '" + slug + "' neexistuje"));
    }
}