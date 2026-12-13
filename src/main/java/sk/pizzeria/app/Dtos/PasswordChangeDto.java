package sk.pizzeria.app.Dtos;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class PasswordChangeDto {

    @NotBlank(message = "Zadajte aktuálne heslo.")
    private String currentPassword;

    @NotBlank(message = "Zadajte nové heslo.")
    @Size(min = 8, max = 72, message = "Heslo musí mať 8 až 72 znakov.")
    private String newPassword;

    @NotBlank(message = "Zopakujte nové heslo.")
    private String confirmPassword;
}