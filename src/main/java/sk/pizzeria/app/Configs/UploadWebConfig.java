package sk.pizzeria.app.Configs;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import sk.pizzeria.app.Services.PizzaImageStorage;

@Configuration
public class UploadWebConfig implements WebMvcConfigurer {

    private final PizzaImageStorage storage;

    public UploadWebConfig(PizzaImageStorage storage) {
        this.storage = storage;
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler(PizzaImageStorage.URL_PREFIX + "**")
                .addResourceLocations(storage.root().toUri().toString());
    }
}