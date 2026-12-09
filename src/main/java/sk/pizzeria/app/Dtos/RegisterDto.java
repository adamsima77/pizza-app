package sk.pizzeria.app.Dtos;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class RegisterDto {

    @NotBlank(message = "Meno je povinné")
    @Size(max = 100)
    private String name;

    @NotBlank(message = "Priezvisko je povinné")
    @Size(max = 100)
    private String surname;

    @NotBlank(message = "E-mail je povinný")
    @Email(message = "Neplatný e-mail")
    @Size(max = 255)
    private String email;

    @Pattern(regexp = "^$|^\\+?[0-9 ]{9,20}$", message = "Neplatné telefónne číslo")
    private String telephone;

    @NotBlank(message = "Heslo je povinné")
    @Size(min = 8, max = 72, message = "Heslo musí mať 8 až 72 znakov")
    private String password;

    @NotBlank(message = "Potvrď heslo")
    private String passwordConfirmation;
}