package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;
import sk.pizzeria.app.Dtos.KitchenPizzaEditDtos.*;
import sk.pizzeria.app.Dtos.PizzaForm;
import sk.pizzeria.app.Entities.*;
import sk.pizzeria.app.Repositories.IngredientRepository;
import sk.pizzeria.app.Repositories.PizzaRepository;
import sk.pizzeria.app.Repositories.SizeRepository;
import sk.pizzeria.app.Repositories.TagRepository;

import java.math.BigDecimal;
import java.text.Normalizer;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class KitchenPizzaEditService {

    private final PizzaRepository pizzaRepository;
    private final TagRepository tagRepository;
    private final IngredientRepository ingredientRepository;
    private final SizeRepository sizeRepository;
    private final PizzaImageStorage storage;
    private final HtmlSanitizer htmlSanitizer;


    @Transactional(readOnly = true)
    public List<Option> tagOptions() {
        return tagRepository.findAllByOrderByNameAsc().stream()
                .map(t -> new Option(t.getId(), t.getName())).toList();
    }

    @Transactional(readOnly = true)
    public List<Option> ingredientOptions() {
        return ingredientRepository.findAllByOrderByNameAsc().stream()
                .map(i -> new Option(i.getId(), i.getName())).toList();
    }

    @Transactional(readOnly = true)
    public List<SizeOption> sizeOptions() {
        return sizeRepository.findAllByOrderByDiameterCmAsc().stream()
                .map(s -> new SizeOption(s.getId(), s.getName(), s.getDiameterCm())).toList();
    }

    @Transactional(readOnly = true)
    public PizzaForm newForm() {
        PizzaForm form = new PizzaForm();
        for (Size s : sizeRepository.findAllByOrderByDiameterCmAsc()) {
            PizzaForm.VariantRow row = new PizzaForm.VariantRow();
            row.setSizeId(s.getId());
            form.getVariants().add(row);
        }
        return form;
    }

    @Transactional(readOnly = true)
    public PizzaForm loadForm(String slug) {
        Pizza p = find(slug);
        PizzaForm form = new PizzaForm();
        form.setTitle(p.getTitle());
        form.setMainDescription(p.getMainDescription());
        form.setHtmlDescription(p.getHtmlDescription());
        form.setTagIds(p.getTags().stream().map(Tag::getId).collect(Collectors.toSet()));
        form.setIngredientIds(p.getIngredients().stream().map(Ingredient::getId).collect(Collectors.toSet()));

        Map<Integer, BigDecimal> priceBySize = p.getVariants().stream()
                .filter(v -> v.getDeletedAt() == null)
                .collect(Collectors.toMap(v -> v.getSize().getId(), PizzaVariant::getPrice, (a, b) -> a));
        for (Size s : sizeRepository.findAllByOrderByDiameterCmAsc()) {
            PizzaForm.VariantRow row = new PizzaForm.VariantRow();
            row.setSizeId(s.getId());
            row.setPrice(priceBySize.get(s.getId()));
            form.getVariants().add(row);
        }
        p.getImages().stream().filter(i -> Boolean.TRUE.equals(i.getMain())).findFirst()
                .ifPresent(i -> form.setMainImageId(i.getId()));
        return form;
    }

    @Transactional(readOnly = true)
    public Detail getDetail(String slug) {
        Pizza p = find(slug);
        List<ImageRow> images = p.getImages().stream()
                .sorted(Comparator.comparing(PizzaImage::getSortOrder))
                .map(i -> new ImageRow(i.getId(), i.getFileUrl(), i.getOriginalName(),
                        Boolean.TRUE.equals(i.getMain())))
                .toList();
        return new Detail(p.getId(), p.getTitle(), p.getSlug(), p.getDeletedAt() != null, images);
    }

    @Transactional
    public String create(PizzaForm form) {
        validateImages(form);
        Pizza p = new Pizza();
        p.setTitle(form.getTitle().trim());
        p.setSlug(uniqueSlug(form.getTitle()));
        apply(p, form);
        pizzaRepository.save(p);
        return p.getSlug();
    }

    @Transactional
    public void update(String slug, PizzaForm form) {
        validateImages(form);
        Pizza p = find(slug);
        p.setTitle(form.getTitle().trim());
        apply(p, form);
    }

    @Transactional
    public boolean toggleDeleted(String slug) {
        Pizza p = find(slug);
        p.setDeletedAt(p.getDeletedAt() == null ? LocalDateTime.now() : null);
        return p.getDeletedAt() != null;
    }


    private void apply(Pizza p, PizzaForm form) {
        p.setMainDescription(blankToNull(form.getMainDescription()));
        p.setHtmlDescription(htmlSanitizer.sanitize(form.getHtmlDescription()));

        p.getTags().clear();
        if (!form.getTagIds().isEmpty()) {
            p.getTags().addAll(tagRepository.findAllById(form.getTagIds()));
        }
        p.getIngredients().clear();
        if (!form.getIngredientIds().isEmpty()) {
            p.getIngredients().addAll(ingredientRepository.findAllById(form.getIngredientIds()));
        }

        applyVariants(p, form);
        applyImages(p, form);
    }

    private void applyVariants(Pizza p, PizzaForm form) {
        Map<Integer, Size> sizes = sizeRepository.findAll().stream()
                .collect(Collectors.toMap(Size::getId, s -> s));
        Map<Integer, PizzaVariant> bySize = p.getVariants().stream()
                .collect(Collectors.toMap(v -> v.getSize().getId(), v -> v,
                        (a, b) -> a.getDeletedAt() == null ? a : b));

        for (PizzaForm.VariantRow row : form.getVariants()) {
            Size size = sizes.get(row.getSizeId());
            if (size == null) continue;
            PizzaVariant v = bySize.get(size.getId());

            if (row.getPrice() != null) {
                if (v == null) {
                    v = new PizzaVariant();
                    v.setSize(size);
                    v.setPrice(row.getPrice());
                    p.addVariant(v);
                } else {
                    v.setPrice(row.getPrice());
                    v.setDeletedAt(null);
                }
            } else if (v != null && v.getDeletedAt() == null) {
                v.setDeletedAt(LocalDateTime.now());
            }
        }
    }

    private void applyImages(Pizza p, PizzaForm form) {
        Set<Long> remove = new HashSet<>(form.getRemoveImageIds());
        List<String> filesToDelete = new ArrayList<>();
        p.getImages().removeIf(i -> {
            if (i.getId() != null && remove.contains(i.getId())) {
                filesToDelete.add(i.getStoredFilename());
                return true;
            }
            return false;
        });

        int next = p.getImages().stream().mapToInt(PizzaImage::getSortOrder).max().orElse(-1) + 1;
        List<PizzaImageStorage.StoredFile> stored = new ArrayList<>();
        for (MultipartFile f : form.getNewImages()) {
            if (f == null || f.isEmpty()) continue;
            PizzaImageStorage.StoredFile s = storage.store(f);
            stored.add(s);

            PizzaImage img = new PizzaImage();
            img.setFileUrl(s.fileUrl());
            img.setStoredFilename(s.storedFilename());
            img.setOriginalName(s.originalName());
            img.setMimeType(s.mimeType());
            img.setSizeBytes(s.sizeBytes());
            img.setMain(false);
            img.setSortOrder(next++);
            p.addImage(img);
        }

        List<PizzaImage> imgs = p.getImages();
        Long wanted = form.getMainImageId();
        boolean wantedExists = wanted != null && imgs.stream().anyMatch(i -> wanted.equals(i.getId()));
        if (wantedExists) {
            imgs.forEach(i -> i.setMain(wanted.equals(i.getId())));
        } else if (!imgs.isEmpty() && imgs.stream().noneMatch(i -> Boolean.TRUE.equals(i.getMain()))) {
            imgs.stream().min(Comparator.comparing(PizzaImage::getSortOrder))
                    .ifPresent(i -> i.setMain(true));
        }

        registerFileCleanup(stored, filesToDelete);
    }

    private void registerFileCleanup(List<PizzaImageStorage.StoredFile> stored, List<String> toDelete) {
        if (stored.isEmpty() && toDelete.isEmpty()) return;
        TransactionSynchronizationManager.registerSynchronization(new TransactionSynchronization() {
            @Override
            public void afterCompletion(int status) {
                if (status == STATUS_COMMITTED) {
                    toDelete.forEach(storage::delete);
                } else {
                    stored.forEach(s -> storage.delete(s.storedFilename()));
                }
            }
        });
    }

    private void validateImages(PizzaForm form) {
        for (MultipartFile f : form.getNewImages()) {
            if (f != null && !f.isEmpty()) storage.validate(f);
        }
    }

    private Pizza find(String slug) {
        return pizzaRepository.findBySlug(slug).orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Pizza so slugom '" + slug + "' neexistuje"));
    }

    private String uniqueSlug(String title) {
        String base = Normalizer.normalize(title.trim(), Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .toLowerCase(Locale.ROOT)
                .replaceAll("[^a-z0-9]+", "-")
                .replaceAll("(^-|-$)", "");
        if (base.isEmpty() || base.equals("new")) base = "pizza";
        String slug = base;
        int n = 2;
        while (pizzaRepository.existsBySlug(slug)) {
            slug = base + "-" + n++;
        }
        return slug;
    }

    private String blankToNull(String v) {
        return v == null || v.isBlank() ? null : v.trim();
    }
}