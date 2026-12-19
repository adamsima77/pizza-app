package sk.pizzeria.app.Dtos;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class TagForm {

    @NotBlank(message = "Názov je povinný")
    @Size(max = 255, message = "Názov môže mať max. 255 znakov")
    private String name;
}