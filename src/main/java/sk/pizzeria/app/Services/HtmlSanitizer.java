package sk.pizzeria.app.Services;

import org.owasp.html.HtmlPolicyBuilder;
import org.owasp.html.PolicyFactory;
import org.springframework.stereotype.Component;

@Component
public class HtmlSanitizer {

    private static final PolicyFactory POLICY = new HtmlPolicyBuilder()
            .allowElements("p", "br", "strong", "b", "em", "i", "u", "s",
                    "h2", "h3", "h4", "ul", "ol", "li", "blockquote", "a")
            .allowStandardUrlProtocols()              // http, https, mailto
            .allowAttributes("href").onElements("a")
            .requireRelNofollowOnLinks()
            .toFactory();

    public String sanitize(String html) {
        if (html == null || html.isBlank()) {
            return null;
        }
        String clean = POLICY.sanitize(html).trim();
        String textOnly = clean.replaceAll("<[^>]*>", "").replace("&nbsp;", " ").trim();
        return textOnly.isEmpty() ? null : clean;
    }
}