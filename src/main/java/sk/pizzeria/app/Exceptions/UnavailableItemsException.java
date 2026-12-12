package sk.pizzeria.app.Exceptions;

import lombok.Getter;

import java.util.List;

@Getter
public class UnavailableItemsException extends RuntimeException {
    private final List<String> titles;
    private final boolean cartDeleted;

    public UnavailableItemsException(List<String> titles, boolean cartDeleted) {
        super("Nedostupné pizze: " + String.join(", ", titles));
        this.titles = titles;
        this.cartDeleted = cartDeleted;
    }
}