package sk.pizzeria.app.Exceptions;

public class OrderNotCancellableException extends RuntimeException {

    public OrderNotCancellableException() {
        super("Túto objednávku už nie je možné zrušiť.");
    }
}