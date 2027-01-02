package sk.pizzeria.app.Exceptions;

public class OrderAlreadyClaimedException extends RuntimeException {
    public OrderAlreadyClaimedException() {
        super("Objednávku už niekto prevzal alebo zmenila stav.");
    }
}