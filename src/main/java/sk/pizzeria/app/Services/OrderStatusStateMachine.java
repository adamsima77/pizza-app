package sk.pizzeria.app.Services;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import sk.pizzeria.app.Dtos.TransitionResult;
import sk.pizzeria.app.Security.AuthUser;

@Service
@AllArgsConstructor
public class OrderStatusStateMachine {
    public TransitionResult canTransition(AuthUser authUser, String oldStatus, String newStatus) {
        if (authUser.hasRole("admin")) {
            return TransitionResult.ok("Stav objednávky bol zmenený z " + oldStatus + " na " + newStatus + ".");
        }

        if (authUser.hasRole("courier")) {
            if (oldStatus.equalsIgnoreCase(newStatus)) {
                return TransitionResult.ok("Stav objednávky zostáva nezmenený.");
            } else if (oldStatus.equalsIgnoreCase("out_for_delivery") && newStatus.equalsIgnoreCase("delivered")) {
                return TransitionResult.ok("Objednávka bola doručená.");
            } else if (oldStatus.equalsIgnoreCase("out_for_delivery") && newStatus.equalsIgnoreCase("cancelled")) {
                return TransitionResult.ok("Objednávka bola zrušená.");
            } else {
                return TransitionResult.deny("Kuriér nemôže zmeniť stav z " + oldStatus + " na " + newStatus + ".");
            }
        } else if (authUser.hasRole("cook")) {
            if ((oldStatus.equalsIgnoreCase("new")) && newStatus.equalsIgnoreCase("in_preparation")) {
                return TransitionResult.ok("Objednávka sa začala pripravovať.");
            } else if (oldStatus.equalsIgnoreCase("in_preparation") && newStatus.equalsIgnoreCase("ready")) {
                return TransitionResult.ok("Objednávka je pripravená.");
            } else if (oldStatus.equalsIgnoreCase("ready") && newStatus.equalsIgnoreCase("out_for_delivery")) {
                return TransitionResult.ok("Objednávka bola odovzdaná na doručenie.");
            } else {
                return TransitionResult.deny("Kuchár nemôže zmeniť stav z " + oldStatus + " na " + newStatus + ".");
            }
        } else {
            return TransitionResult.deny("Používateľ nemá oprávnenie na zmenu stavu objednávky.");
        }
    }
}
