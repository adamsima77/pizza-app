package sk.pizzeria.app.Dtos;

import java.util.List;
import java.util.stream.IntStream;

public record PageDto<T>(
        List<T> content,
        int page,
        int size,
        int totalPages,
        long totalElements
) {
    private static final int WINDOW = 2;

    public boolean hasPrevious() {
        return page > 1;
    }

    public boolean hasNext() {
        return page < totalPages;
    }

    public boolean isEmpty() {
        return content.isEmpty();
    }

    public List<Integer> pageNumbers() {
        int from = Math.max(1, page - WINDOW);
        int to = Math.min(totalPages, page + WINDOW);
        return IntStream.rangeClosed(from, to).boxed().toList();
    }
}