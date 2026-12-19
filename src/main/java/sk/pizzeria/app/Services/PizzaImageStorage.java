package sk.pizzeria.app.Services;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;

@Component
public class PizzaImageStorage {

    public static final String URL_PREFIX = "/uploads/pizzas/";
    private static final long MAX_BYTES = 5L * 1024 * 1024;
    private static final Map<String, String> EXTENSIONS =
            Map.of("image/jpeg", "jpg", "image/png", "png", "image/webp", "webp");

    private final Path root;

    public PizzaImageStorage(@Value("${app.upload-dir:uploads}") String uploadDir) {
        this.root = Path.of(uploadDir, "pizzas").toAbsolutePath().normalize();
        try {
            Files.createDirectories(root);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    public Path root() {
        return root;
    }

    public void validate(MultipartFile file) {
        String name = Objects.requireNonNullElse(file.getOriginalFilename(), "súbor");
        if (file.getSize() > MAX_BYTES) {
            throw new InvalidImageException("Súbor „" + name + "“ je väčší ako 5 MB.");
        }
        String type = file.getContentType();
        if (type == null || !EXTENSIONS.containsKey(type)) {
            throw new InvalidImageException("Súbor „" + name + "“ nie je JPG, PNG ani WebP.");
        }
    }

    public StoredFile store(MultipartFile file) {
        validate(file);
        String ext = EXTENSIONS.get(file.getContentType());
        String stored = UUID.randomUUID() + "." + ext;
        try (InputStream in = file.getInputStream()) {
            Files.copy(in, root.resolve(stored));
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        String original = StringUtils.getFilename(
                StringUtils.cleanPath(Objects.requireNonNullElse(file.getOriginalFilename(), "obrazok." + ext)));
        if (original == null || original.isBlank()) original = "obrazok." + ext;
        if (original.length() > 255) original = original.substring(original.length() - 255);
        return new StoredFile(stored, URL_PREFIX + stored, original, file.getContentType(), (int) file.getSize());
    }

    public void delete(String storedFilename) {
        try {
            Path p = root.resolve(storedFilename).normalize();
            if (p.startsWith(root)) Files.deleteIfExists(p);
        } catch (IOException ignored) {

        }
    }

    public record StoredFile(String storedFilename, String fileUrl, String originalName,
                             String mimeType, int sizeBytes) {}

    public static class InvalidImageException extends RuntimeException {
        public InvalidImageException(String message) {
            super(message);
        }
    }
}