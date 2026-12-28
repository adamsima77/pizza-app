# Pizzeria Konštantína Filozofa v Nitre

Webová aplikácia pizzerie postavená na Spring Boot a Thymeleaf.

## Tím

Jednočlenný tím:

- Adam Šima

## Technológie

- Java 24, Spring Boot 4.1.2, Spring Security
- Spring Data JPA (Hibernate), Thymeleaf
- MariaDB / MySQL (XAMPP)
- Maven 

Databáza sa pripravuje importom SQL skriptu.

## Databáza

### SQL skripty

| Súbor | Obsah |
|---|---|
| [create_script.sql](database/create_script.sql) | Vytvorenie databázy a číselníkov (roly, stavy, veľkosti), bez demo dát |
| [demo_data.sql](database/demo_data.sql) | Demo dáta, spúšťa sa po `create_script.sql` |
| [db_full.sql](database/db_full.sql) | Celá databáza vrátane demo dát |

### ERD diagram

![ERD diagram](database/pizzeria-erd.png)

## Konfigurácia a spustenie

### 1. Požiadavky

- JDK 24 alebo novší
- XAMPP so spustenou službou **MySQL** (na import cez phpMyAdmin aj **Apache**)

### 2. Import databázy

Databázu importujte **pred prvým spustením aplikácie**. Ak už databáza `pizzeria` existuje, najprv ju zmažte.

1. Otvorte `http://localhost/phpmyadmin`.
2. Bez vybranej databázy otvorte záložku **Import**.
3. Nahrajte `database/db_full.sql` a potvrďte.

Alternatíva: najprv importujte `create_script.sql` a potom `demo_data.sql`.

### 3. Konfigurácia

Predvolené nastavenie v `src/main/resources/application.properties`:

| Vlastnosť | Hodnota |
|---|---|
| Databáza | `localhost:3306/pizzeria` |
| Používateľ | `root` |
| Heslo | prázdne |
| Priečinok pre nahrané súbory | `uploads` |

Ak máte iné prihlasovacie údaje k databáze, upravte `spring.datasource.username` a `spring.datasource.password`.

### 4. Spustenie

V koreňovom priečinku projektu:

```
mvnw.cmd spring-boot:run
```

Linux / macOS: `./mvnw spring-boot:run`

Aplikácia beží na `http://localhost:8080`.

## Demo účty

Všetky účty majú heslo **`Heslo123!`**

| Rola | E-mail | Poznámka |
|---|---|---|
| Zákazník | `zakaznik1@pizzeria.test` | naplnený košík, 24 objednávok |
| Zákazník | `zakaznik2@pizzeria.test` | naplnený košík, 12 objednávok |
| Kuchár | `kuchar1@pizzeria.test` | |
| Kuchár | `kuchar2@pizzeria.test` | |
| Kuriér | `kurier1@pizzeria.test` | priradené objednávky |
| Kuriér | `kurier2@pizzeria.test` | priradené objednávky |

Ďalší zákazníci: `zakaznik3@pizzeria.test` až `zakaznik20@pizzeria.test` (`zakaznik20` je neaktívny).

Demo dáta obsahujú 20 pízz v 3 veľkostiach, 24 ingrediencií, 12 tagov a 60 objednávok (10 v každom stave).

## Overenie hlavných funkcií

Po prihlásení je používateľ presmerovaný podľa roly. Medzi účtami sa prepínajte odhlásením.

### Zákazník (`/dashboard`)

1. Prihláste sa ako `zakaznik1`.
2. Otvorte košík, zmeňte množstvo a dokončite objednávku.
3. V zozname objednávok vyskúšajte vyhľadávanie, filter podľa stavu a stránkovanie.
4. Otvorte detail objednávky. Objednávku v stave **Nová** je možné zrušiť.
5. Pri staršej objednávke vyskúšajte jej zopakovanie.
6. V profile (`/profile`) upravte osobné údaje a adresy.

### Kuchár (`/kitchen`)

1. Prihláste sa ako `kuchar1`.
2. Otvorte novú objednávku a zmeňte jej stav na **V príprave**.
3. Potom ju zmeňte na **Pripravená**.

### Kuriér (`/delivery`)

1. Prihláste sa ako `kurier1`.
2. Vyskúšajte filter podľa identifikátora a stavu.
3. Pripravenej objednávke zmeňte stav na **Na rozvoze** a potom na **Doručená**.