package sk.pizzeria.app.Dtos;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ProfileDto {

    @NotBlank(message = "Meno je povinné.")
    @Size(max = 100, message = "Meno môže mať najviac 100 znakov.")
    private String name;

    @NotBlank(message = "Priezvisko je povinné.")
    @Size(max = 100, message = "Priezvisko môže mať najviac 100 znakov.")
    private String surname;

    @Pattern(regexp = "^$|^\\+?[0-9 ]{9,15}$",
            message = "Zadajte platné telefónne číslo, napr. +421 900 123 456.")
    private String telephone;
}