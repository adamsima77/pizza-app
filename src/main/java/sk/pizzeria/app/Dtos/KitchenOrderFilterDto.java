package sk.pizzeria.app.Dtos;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class KitchenOrderFilterDto {
    private String status = "";
    private String q = "";
    private int page = 1;
    private int size = 10;
}
