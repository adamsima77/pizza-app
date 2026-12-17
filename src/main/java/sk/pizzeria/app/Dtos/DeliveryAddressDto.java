package sk.pizzeria.app.Dtos;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import sk.pizzeria.app.Entities.Address;
import sk.pizzeria.app.Entities.Order;
import sk.pizzeria.app.Entities.User;

import java.io.Serial;
import java.io.Serializable;

@Getter
@Setter
@NoArgsConstructor
public class DeliveryAddressDto implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @NotBlank(message = "Zadaj meno.")
    @Size(max = 255)
    private String customerName;

    @NotBlank(message = "Zadaj priezvisko.")
    @Size(max = 255)
    private String customerSurname;

    @NotBlank(message = "Zadaj e-mail.")
    @Email(message = "E-mail nemá správny formát.")
    @Size(max = 255)
    private String customerEmail;

    @NotBlank(message = "Zadaj telefónne číslo.")
    @Size(max = 40)
    @Pattern(regexp = "^[+]?[0-9 ()/-]{6,40}$", message = "Telefónne číslo nemá správny formát.")
    private String customerTelephone;

    @NotBlank(message = "Zadaj mesto.")
    @Size(max = 255)
    private String deliveryCity;

    @NotBlank(message = "Zadaj ulicu.")
    @Size(max = 255)
    private String deliveryStreet;

    @NotBlank(message = "Zadaj číslo domu.")
    @Size(max = 30)
    private String deliveryHouseNumber;

    @NotBlank(message = "Zadaj PSČ.")
    @Size(max = 20)
    @Pattern(regexp = "^\\d{3} ?\\d{2}$", message = "PSČ musí mať formát 123 45.")
    private String deliveryZip;

    public static DeliveryAddressDto from(Order o) {
        DeliveryAddressDto d = new DeliveryAddressDto();
        d.setCustomerName(o.getCustomerName());
        d.setCustomerSurname(o.getCustomerSurname());
        d.setCustomerEmail(o.getCustomerEmail());
        d.setCustomerTelephone(o.getCustomerTelephone());
        d.setDeliveryCity(o.getDeliveryCity());
        d.setDeliveryStreet(o.getDeliveryStreet());
        d.setDeliveryHouseNumber(o.getDeliveryHouseNumber());
        d.setDeliveryZip(o.getDeliveryZip());
        return d;
    }

    public static DeliveryAddressDto from(Address a, User u) {
        DeliveryAddressDto d = fromUser(u);
        if (a != null) {
            d.setDeliveryCity(a.getCity());
            d.setDeliveryStreet(a.getStreet());
            d.setDeliveryHouseNumber(a.getHouseNumber());
            d.setDeliveryZip(a.getZip());
        }
        return d;
    }

    public static DeliveryAddressDto fromUser(User u) {
        DeliveryAddressDto d = new DeliveryAddressDto();
        if (u != null) {
            d.setCustomerName(u.getName());
            d.setCustomerSurname(u.getSurname());
            d.setCustomerEmail(u.getEmail());
            d.setCustomerTelephone(u.getTelephone());
        }
        return d;
    }

    public DeliveryAddressDto normalize() {
        customerName = trim(customerName);
        customerSurname = trim(customerSurname);
        customerEmail = trim(customerEmail);
        customerTelephone = trim(customerTelephone);
        deliveryCity = trim(deliveryCity);
        deliveryStreet = trim(deliveryStreet);
        deliveryHouseNumber = trim(deliveryHouseNumber);
        deliveryZip = trim(deliveryZip);
        return this;
    }

    private static String trim(String s) {
        return s == null ? null : s.trim();
    }
}