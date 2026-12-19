package sk.pizzeria.app.Services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import sk.pizzeria.app.Dtos.TagDto;
import sk.pizzeria.app.Dtos.TagForm;
import sk.pizzeria.app.Entities.Tag;
import sk.pizzeria.app.Repositories.TagRepository;

@Service
@RequiredArgsConstructor
public class TagService {

    private static final int MAX_PER_PAGE = 50;

    private final TagRepository tagRepository;

    @Transactional(readOnly = true)
    public Page<TagDto> getTags(String search, int page, int perPage) {
        String q = search == null ? "" : search.trim();
        int safePage = Math.max(page, 1) - 1;
        int safeSize = Math.min(Math.max(perPage, 1), MAX_PER_PAGE);
        return tagRepository.search(q, PageRequest.of(safePage, safeSize));
    }

    @Transactional(readOnly = true)
    public TagDto getTag(Long id) {
        return tagRepository.findDtoById(id).orElseThrow(() ->
                new ResponseStatusException(HttpStatus.NOT_FOUND, "Tag s id " + id + " neexistuje"));
    }

    @Transactional(readOnly = true)
    public boolean nameExists(String name, Long excludeId) {
        String n = name == null ? "" : name.trim();
        return excludeId == null
                ? tagRepository.existsByNameIgnoreCase(n)
                : tagRepository.existsByNameIgnoreCaseAndIdNot(n, excludeId);
    }

    @Transactional
    public TagDto create(TagForm form) {
        Tag tag = new Tag();
        tag.setName(form.getName().trim());
        tag = tagRepository.save(tag);
        return new TagDto(tag.getId(), tag.getName(), 0L);
    }

    @Transactional
    public TagDto update(Long id, TagForm form) {
        Tag tag = tagRepository.findById(id).orElseThrow(() ->
                new ResponseStatusException(HttpStatus.NOT_FOUND, "Tag s id " + id + " neexistuje"));
        tag.setName(form.getName().trim());
        return getTag(id);
    }

    @Transactional
    public void delete(Long id) {
        TagDto tag = getTag(id);
        if (tag.inUse()) {
            throw new IllegalStateException(tag.usageText());
        }
        tagRepository.deleteById(id);
    }
}