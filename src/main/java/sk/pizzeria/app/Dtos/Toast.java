package sk.pizzeria.app.Dtos;

import java.io.Serializable;

public record Toast(String type, String message) implements Serializable {
    public static Toast success(String message) { return new Toast("success", message); }
    public static Toast error(String message)   { return new Toast("error", message); }
}