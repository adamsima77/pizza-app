package sk.pizzeria.app.Dtos;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import sk.pizzeria.app.Entities.IngredientType;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class IngredientForm {

    @NotBlank(message = "Názov je povinný")
    @Size(max = 255, message = "Názov môže mať max. 255 znakov")
    private String name;

    @NotNull(message = "Typ je povinný")
    private IngredientType type;

    private boolean vegan;

    private boolean vegetarian;
}