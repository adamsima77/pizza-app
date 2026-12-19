package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import sk.pizzeria.app.Dtos.IngredientDto;
import sk.pizzeria.app.Dtos.IngredientForm;
import sk.pizzeria.app.Entities.Ingredient;
import sk.pizzeria.app.Repositories.IngredientRepository;

@Service
@RequiredArgsConstructor
public class IngredientService {

    private static final int MAX_PER_PAGE = 50;

    private final IngredientRepository ingredientRepository;

    @Transactional(readOnly = true)
    public Page<IngredientDto> getIngredients(String search, int page, int perPage) {
        String q = search == null ? "" : search.trim();
        int safePage = Math.max(page, 1) - 1;
        int safeSize = Math.min(Math.max(perPage, 1), MAX_PER_PAGE);
        return ingredientRepository.search(q, PageRequest.of(safePage, safeSize));
    }

    @Transactional(readOnly = true)
    public IngredientDto getIngredient(Long id) {
        return ingredientRepository.findDtoById(id).orElseThrow(() ->
                new ResponseStatusException(HttpStatus.NOT_FOUND, "Ingrediencia s id " + id + " neexistuje"));
    }

    @Transactional(readOnly = true)
    public boolean nameExists(String name, Long excludeId) {
        String n = name == null ? "" : name.trim();
        return excludeId == null
                ? ingredientRepository.existsByNameIgnoreCase(n)
                : ingredientRepository.existsByNameIgnoreCaseAndIdNot(n, excludeId);
    }

    @Transactional
    public IngredientDto create(IngredientForm form) {
        Ingredient ingredient = new Ingredient();
        apply(ingredient, form);
        ingredient = ingredientRepository.save(ingredient);
        return new IngredientDto(ingredient.getId(), ingredient.getName(), ingredient.getType(),
                ingredient.getVegan(), ingredient.getVegetarian(), 0L);
    }

    @Transactional
    public IngredientDto update(Long id, IngredientForm form) {
        Ingredient ingredient = ingredientRepository.findById(id).orElseThrow(() ->
                new ResponseStatusException(HttpStatus.NOT_FOUND, "Ingrediencia s id " + id + " neexistuje"));
        apply(ingredient, form);
        return getIngredient(id);
    }

    @Transactional
    public void delete(Long id) {
        IngredientDto ingredient = getIngredient(id);
        if (ingredient.inUse()) {
            throw new IllegalStateException(ingredient.usageText());
        }
        ingredientRepository.deleteById(id);
    }

    private void apply(Ingredient ingredient, IngredientForm form) {
        ingredient.setName(form.getName().trim());
        ingredient.setType(form.getType());
        ingredient.setVegan(form.isVegan());
        ingredient.setVegetarian(form.isVegan() || form.isVegetarian());
    }
}