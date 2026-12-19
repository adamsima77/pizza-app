package sk.pizzeria.app.Dtos;

public record TagDto(Long id, String name, Long pizzaCount) {

    public boolean inUse() {
        return pizzaCount != null && pizzaCount > 0;
    }

    public String usageText() {
        long n = pizzaCount == null ? 0 : pizzaCount;
        return "Tag sa používa v " + n + (n == 1 ? " pizzi" : " pizzách") + ", preto ho nie je možné vymazať.";
    }
}