package sk.pizzeria.app.Dtos;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class MyOrdersFilterDto {
    private String q = "";
    private String status = "";
    private int page = 1;
    private int size = 10;
}