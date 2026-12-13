package sk.pizzeria.app.Dtos;

public record TransitionResult(boolean allowed, String message) {

    public static TransitionResult ok() {
        return new TransitionResult(true, "Prechod povolený");
    }

    public static TransitionResult ok(String message) {
        return new TransitionResult(true, message);
    }

    public static TransitionResult deny(String reason) {
        return new TransitionResult(false, reason);
    }
}