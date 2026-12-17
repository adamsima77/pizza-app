package sk.pizzeria.app.Configs;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.DisabledException;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    SecurityFilterChain filterChain(HttpSecurity http, RoleBasedSuccessHandler successHandler) throws Exception {
        http.authorizeHttpRequests(auth -> auth
                        .requestMatchers("/css/**", "/javascript/**", "/images/**",
                                "/favicon.ico", "/error", "/error/**", "/uploads/**").permitAll()

                        .requestMatchers("/", "/login", "/register",
                                "/pizzas", "/pizzas/**", "/pizza/**").permitAll()
                        .requestMatchers("/kosik", "/cart/**", "/dorucenie", "/potvrdenie",
                                "/objednavka/**").permitAll()

                        .requestMatchers("/admin/**").hasRole("ADMIN")
                        .requestMatchers("/kitchen/**").hasAnyRole("COOK", "ADMIN")
                        .requestMatchers("/delivery/**").hasAnyRole("COURIER", "ADMIN")
                        .requestMatchers("/customer/**").hasAnyRole("CUSTOMER", "ADMIN")
                        .requestMatchers("/profile/**").authenticated()
                        .anyRequest().authenticated())
                .formLogin(form -> form
                        .loginPage("/login")
                        .usernameParameter("email")
                        .successHandler(successHandler)
                        .failureHandler((request, response, exception) -> {
                            String base = request.getContextPath();
                            if (exception instanceof DisabledException) {
                                response.sendRedirect(base + "/login?inactive");
                            } else {
                                response.sendRedirect(base + "/login?error");
                            }
                        })
                        .permitAll())
                .logout(logout -> logout
                        .logoutUrl("/logout")
                        .logoutSuccessUrl("/login?logout")
                        .invalidateHttpSession(true)
                        .deleteCookies("JSESSIONID")
                        .permitAll());

        return http.build();
    }
}