package sk.pizzeria.app.Exceptions;

public class EmptyCartException extends RuntimeException {
    public EmptyCartException() { super("Košík je prázdny"); }
}