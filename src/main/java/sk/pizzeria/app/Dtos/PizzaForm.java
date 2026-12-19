package sk.pizzeria.app.Dtos;

import jakarta.validation.Valid;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Digits;
import jakarta.validation.constraints.NotBlank;
import lombok.Getter;
import lombok.Setter;
import org.springframework.web.multipart.MultipartFile;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Getter
@Setter
public class PizzaForm {

    @NotBlank(message = "Názov je povinný.")
    @jakarta.validation.constraints.Size(max = 255, message = "Názov môže mať najviac 255 znakov.")
    private String title;

    @jakarta.validation.constraints.Size(max = 2000, message = "Krátky popis môže mať najviac 2000 znakov.")
    private String mainDescription;

    @jakarta.validation.constraints.Size(max = 20000, message = "Popis je príliš dlhý.")
    private String htmlDescription;

    private Set<Long> tagIds = new HashSet<>();
    private Set<Long> ingredientIds = new HashSet<>();

    @Valid
    private List<VariantRow> variants = new ArrayList<>();

    private List<MultipartFile> newImages = new ArrayList<>();
    private List<Long> removeImageIds = new ArrayList<>();
    private Long mainImageId;

    @Getter
    @Setter
    public static class VariantRow {
        private Integer sizeId;

        @DecimalMin(value = "0.01", message = "Cena musí byť kladná.")
        @Digits(integer = 8, fraction = 2, message = "Cena má najviac 2 desatinné miesta.")
        private BigDecimal price;
    }

    public boolean hasAnyPrice() {
        return variants.stream().anyMatch(v -> v.getPrice() != null);
    }
}