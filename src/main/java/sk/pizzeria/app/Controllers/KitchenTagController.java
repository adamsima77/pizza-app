package sk.pizzeria.app.Controllers;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import sk.pizzeria.app.Dtos.TagDto;
import sk.pizzeria.app.Dtos.TagForm;
import sk.pizzeria.app.Services.TagService;

@Controller
@RequiredArgsConstructor
@RequestMapping("/kitchen/tags")
public class KitchenTagController {

    private static final String FORM_VIEW = "kitchen/tags/form";

    private final TagService tagService;

    @GetMapping
    public String index(@RequestParam(defaultValue = "1") int page,
                        @RequestParam(defaultValue = "10") int size,
                        @RequestParam(required = false) String q,
                        Model model) {
        Page<TagDto> tags = tagService.getTags(q, page, size);
        model.addAttribute("tags", tags);
        model.addAttribute("q", q == null ? "" : q);
        model.addAttribute("size", size);
        return "kitchen/tags/list";
    }

    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("form", new TagForm());
        return FORM_VIEW;
    }

    @PostMapping
    public String create(@Valid @ModelAttribute("form") TagForm form,
                         BindingResult result,
                         RedirectAttributes ra) {
        if (!result.hasFieldErrors("name") && tagService.nameExists(form.getName(), null)) {
            result.rejectValue("name", "duplicate", "Tag s týmto názvom už existuje");
        }
        if (result.hasErrors()) {
            return FORM_VIEW;
        }
        TagDto created = tagService.create(form);
        ra.addFlashAttribute("success", "Tag bol vytvorený.");
        return "redirect:/kitchen/tags/" + created.id();
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        TagDto tag = tagService.getTag(id);
        model.addAttribute("tag", tag);
        model.addAttribute("form", new TagForm(tag.name()));
        return FORM_VIEW;
    }

    @PostMapping("/{id}")
    public String update(@PathVariable Long id,
                         @Valid @ModelAttribute("form") TagForm form,
                         BindingResult result,
                         Model model,
                         RedirectAttributes ra) {
        if (!result.hasFieldErrors("name") && tagService.nameExists(form.getName(), id)) {
            result.rejectValue("name", "duplicate", "Tag s týmto názvom už existuje");
        }
        if (result.hasErrors()) {
            model.addAttribute("tag", tagService.getTag(id));
            return FORM_VIEW;
        }
        tagService.update(id, form);
        ra.addFlashAttribute("success", "Tag bol uložený.");
        return "redirect:/kitchen/tags/" + id;
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, RedirectAttributes ra) {
        try {
            tagService.delete(id);
        } catch (IllegalStateException e) {
            ra.addFlashAttribute("error", e.getMessage());
            return "redirect:/kitchen/tags/" + id;
        }
        ra.addFlashAttribute("success", "Tag bol vymazaný.");
        return "redirect:/kitchen/tags";
    }
}