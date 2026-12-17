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
public class AddressDto {

    @NotBlank(message = "Ulica je povinná.")
    @Size(max = 255, message = "Ulica môže mať najviac 255 znakov.")
    private String street;

    @NotBlank(message = "Číslo domu je povinné.")
    @Size(max = 30, message = "Číslo domu môže mať najviac 30 znakov.")
    private String houseNumber;

    @NotBlank(message = "Mesto je povinné.")
    @Size(max = 255, message = "Mesto môže mať najviac 255 znakov.")
    private String city;

    @NotBlank(message = "PSČ je povinné.")
    @Pattern(regexp = "^\\d{3}\\s?\\d{2}$", message = "Zadajte platné PSČ, napr. 949 01.")
    private String zip;

    private boolean current;
}