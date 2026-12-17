package sk.pizzeria.app.Dtos;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class AddressItemDto {
    private final Long id;
    private final String street;
    private final String houseNumber;
    private final String zip;
    private final String city;
    private final boolean current;
}