-- Cela databaza vratane demo dat. Heslo vsetkych uctov: Heslo123!
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `pizzeria` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pizzeria`;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databáza: `pizzeria`
--

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `addresses`
--

CREATE TABLE `addresses` (
                             `id` bigint(20) NOT NULL,
                             `created_at` datetime(6) NOT NULL,
                             `updated_at` datetime(6) NOT NULL,
                             `city` varchar(255) NOT NULL,
                             `house_number` varchar(30) NOT NULL,
                             `street` varchar(255) NOT NULL,
                             `zip` varchar(20) NOT NULL,
                             `users_id` bigint(20) NOT NULL,
                             `is_default` bit(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `carts`
--

CREATE TABLE `carts` (
                         `id` bigint(20) NOT NULL,
                         `created_at` datetime(6) NOT NULL,
                         `updated_at` datetime(6) NOT NULL,
                         `identifier` varchar(255) NOT NULL,
                         `user_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `cart_items`
--

CREATE TABLE `cart_items` (
                              `quantity` int(11) NOT NULL,
                              `cart_id` bigint(20) NOT NULL,
                              `pizza_variant_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `ingredients`
--

CREATE TABLE `ingredients` (
                               `id` bigint(20) NOT NULL,
                               `name` varchar(255) NOT NULL,
                               `type` enum('CHEESE','FRUIT','HERB','MEAT','OTHER','SAUCE','VEGETABLE') NOT NULL,
                               `is_vegan` tinyint(1) NOT NULL,
                               `is_vegetarian` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `orders`
--

CREATE TABLE `orders` (
                          `id` bigint(20) NOT NULL,
                          `created_at` datetime(6) NOT NULL,
                          `updated_at` datetime(6) NOT NULL,
                          `customer_email` varchar(255) NOT NULL,
                          `customer_name` varchar(255) NOT NULL,
                          `customer_note` text DEFAULT NULL,
                          `customer_surname` varchar(255) NOT NULL,
                          `customer_telephone` varchar(40) NOT NULL,
                          `delivery_city` varchar(255) NOT NULL,
                          `delivery_house_number` varchar(30) NOT NULL,
                          `delivery_street` varchar(255) NOT NULL,
                          `delivery_zip` varchar(20) NOT NULL,
                          `idempotency_key` varchar(255) NOT NULL,
                          `identifier` varchar(255) NOT NULL,
                          `total_price` decimal(10,2) NOT NULL,
                          `cook_id` bigint(20) DEFAULT NULL,
                          `courier_id` bigint(20) DEFAULT NULL,
                          `status_id` int(11) NOT NULL,
                          `user_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `order_items`
--

CREATE TABLE `order_items` (
                               `id` bigint(20) NOT NULL,
                               `pizza_description` text DEFAULT NULL,
                               `pizza_html_description` text DEFAULT NULL,
                               `pizza_title` varchar(255) NOT NULL,
                               `quantity` int(11) NOT NULL,
                               `size_diameter_cm` int(11) NOT NULL,
                               `size_name` varchar(255) NOT NULL,
                               `unit_price` decimal(10,2) NOT NULL,
                               `order_id` bigint(20) NOT NULL,
                               `pizza_variant_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `order_status_history`
--

CREATE TABLE `order_status_history` (
                                        `id` bigint(20) NOT NULL,
                                        `created_at` datetime(6) NOT NULL,
                                        `changed_by` bigint(20) DEFAULT NULL,
                                        `order_id` bigint(20) NOT NULL,
                                        `status_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `pizzas`
--

CREATE TABLE `pizzas` (
                          `id` bigint(20) NOT NULL,
                          `created_at` datetime(6) NOT NULL,
                          `updated_at` datetime(6) NOT NULL,
                          `deleted_at` datetime(6) DEFAULT NULL,
                          `html_description` text DEFAULT NULL,
                          `main_description` text DEFAULT NULL,
                          `slug` varchar(255) NOT NULL,
                          `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `pizza_images`
--

CREATE TABLE `pizza_images` (
                                `id` bigint(20) NOT NULL,
                                `created_at` datetime(6) NOT NULL,
                                `file_url` varchar(255) NOT NULL,
                                `is_main` tinyint(1) NOT NULL,
                                `mime_type` varchar(255) NOT NULL,
                                `original_name` varchar(255) NOT NULL,
                                `size_bytes` int(11) NOT NULL,
                                `sort_order` int(11) NOT NULL,
                                `stored_filename` varchar(255) NOT NULL,
                                `pizza_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `pizza_ingredients`
--

CREATE TABLE `pizza_ingredients` (
                                     `pizza_id` bigint(20) NOT NULL,
                                     `ingredient_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `pizza_tags`
--

CREATE TABLE `pizza_tags` (
                              `pizza_id` bigint(20) NOT NULL,
                              `tag_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `pizza_variants`
--

CREATE TABLE `pizza_variants` (
                                  `id` bigint(20) NOT NULL,
                                  `created_at` datetime(6) NOT NULL,
                                  `updated_at` datetime(6) NOT NULL,
                                  `deleted_at` datetime(6) DEFAULT NULL,
                                  `price` decimal(10,2) NOT NULL,
                                  `pizza_id` bigint(20) NOT NULL,
                                  `size_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `roles`
--

CREATE TABLE `roles` (
                         `id` int(11) NOT NULL,
                         `name` varchar(255) NOT NULL,
                         `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `sizes`
--

CREATE TABLE `sizes` (
                         `id` int(11) NOT NULL,
                         `diameter_cm` int(11) NOT NULL,
                         `name` varchar(255) NOT NULL,
                         `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `statuses`
--

CREATE TABLE `statuses` (
                            `id` int(11) NOT NULL,
                            `name` varchar(255) NOT NULL,
                            `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `tags`
--

CREATE TABLE `tags` (
                        `id` bigint(20) NOT NULL,
                        `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `users`
--

CREATE TABLE `users` (
                         `id` bigint(20) NOT NULL,
                         `created_at` datetime(6) NOT NULL,
                         `updated_at` datetime(6) NOT NULL,
                         `deleted_at` datetime(6) DEFAULT NULL,
                         `email` varchar(255) NOT NULL,
                         `name` varchar(255) NOT NULL,
                         `password` varchar(255) NOT NULL,
                         `surname` varchar(255) NOT NULL,
                         `telephone` varchar(30) DEFAULT NULL,
                         `role_id` int(11) NOT NULL,
                         `user_states_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `user_states`
--

CREATE TABLE `user_states` (
                               `id` int(11) NOT NULL,
                               `name` varchar(255) NOT NULL,
                               `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Kľúče pre exportované tabuľky
--

--
-- Indexy pre tabuľku `addresses`
--
ALTER TABLE `addresses`
    ADD PRIMARY KEY (`id`),
  ADD KEY `FKr9ce5hb61hmpvm107ccip0irl` (`users_id`);

--
-- Indexy pre tabuľku `carts`
--
ALTER TABLE `carts`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKqid9r1yqf6ulyamyj44sa95sb` (`identifier`),
  ADD KEY `FKb5o626f86h46m4s7ms6ginnop` (`user_id`);

--
-- Indexy pre tabuľku `cart_items`
--
ALTER TABLE `cart_items`
    ADD PRIMARY KEY (`cart_id`,`pizza_variant_id`),
  ADD KEY `FKp4pvmkk7rql4om74om75fdh3k` (`pizza_variant_id`);

--
-- Indexy pre tabuľku `ingredients`
--
ALTER TABLE `ingredients`
    ADD PRIMARY KEY (`id`);

--
-- Indexy pre tabuľku `orders`
--
ALTER TABLE `orders`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKd1kkvl4hi9hp3peub1umk2xeo` (`idempotency_key`),
  ADD UNIQUE KEY `UKn9el0r2u708is1s5nlhs7sim7` (`identifier`),
  ADD KEY `FKi2ajisbtquk086iydi1xtwtt9` (`cook_id`),
  ADD KEY `FKkda753b42924l6hhnyxt75n6c` (`courier_id`),
  ADD KEY `FKsskkpl1vd8t45wcvx150udmvo` (`status_id`),
  ADD KEY `FK32ql8ubntj5uh44ph9659tiih` (`user_id`);

--
-- Indexy pre tabuľku `order_items`
--
ALTER TABLE `order_items`
    ADD PRIMARY KEY (`id`),
  ADD KEY `FKbioxgbv59vetrxe0ejfubep1w` (`order_id`),
  ADD KEY `FKnbgj0pw1a12jgb7ghyp0u4rtw` (`pizza_variant_id`);

--
-- Indexy pre tabuľku `order_status_history`
--
ALTER TABLE `order_status_history`
    ADD PRIMARY KEY (`id`),
  ADD KEY `FKj7bba43h8j0n4evd2wvudvpjc` (`changed_by`),
  ADD KEY `FKnmcbg3mmbt8wfva97ra40nmp3` (`order_id`),
  ADD KEY `FK59scksth8uv22ht8pi3hyb9sd` (`status_id`);

--
-- Indexy pre tabuľku `pizzas`
--
ALTER TABLE `pizzas`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKb3qa7y5xexqm7tor5n0c6wdf6` (`slug`);

--
-- Indexy pre tabuľku `pizza_images`
--
ALTER TABLE `pizza_images`
    ADD PRIMARY KEY (`id`),
  ADD KEY `FKkyi9vwky7vqqdrd68ydqef3il` (`pizza_id`);

--
-- Indexy pre tabuľku `pizza_ingredients`
--
ALTER TABLE `pizza_ingredients`
    ADD PRIMARY KEY (`pizza_id`,`ingredient_id`),
  ADD KEY `FKsswotlcectm3xdeumyouanr7b` (`ingredient_id`);

--
-- Indexy pre tabuľku `pizza_tags`
--
ALTER TABLE `pizza_tags`
    ADD PRIMARY KEY (`pizza_id`,`tag_id`),
  ADD KEY `FKaycdcelst97ub3w6l7lshqogs` (`tag_id`);

--
-- Indexy pre tabuľku `pizza_variants`
--
ALTER TABLE `pizza_variants`
    ADD PRIMARY KEY (`id`),
  ADD KEY `FKasd1ggkgl849bi664wk8qq1f1` (`pizza_id`),
  ADD KEY `FKot2hudalp060ly1p4r6ivc3mf` (`size_id`);

--
-- Indexy pre tabuľku `roles`
--
ALTER TABLE `roles`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKsx80rwev5en94r3jv7riyoh1y` (`slug`);

--
-- Indexy pre tabuľku `sizes`
--
ALTER TABLE `sizes`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKowef090wytksw2j7ti4snsf3r` (`slug`);

--
-- Indexy pre tabuľku `statuses`
--
ALTER TABLE `statuses`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKs3fxmdj837yhytbhs4tyj7su7` (`slug`);

--
-- Indexy pre tabuľku `tags`
--
ALTER TABLE `tags`
    ADD PRIMARY KEY (`id`);

--
-- Indexy pre tabuľku `users`
--
ALTER TABLE `users`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`),
  ADD KEY `FKp56c1712k691lhsyewcssf40f` (`role_id`),
  ADD KEY `FKqsjrtagn6ibk5cfy1uirvb87h` (`user_states_id`);

--
-- Indexy pre tabuľku `user_states`
--
ALTER TABLE `user_states`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKu0dl7nfc3w9qbdtjg7mfks3g` (`slug`);

--
-- AUTO_INCREMENT pre exportované tabuľky
--

--
-- AUTO_INCREMENT pre tabuľku `addresses`
--
ALTER TABLE `addresses`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `carts`
--
ALTER TABLE `carts`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `ingredients`
--
ALTER TABLE `ingredients`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `orders`
--
ALTER TABLE `orders`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `order_items`
--
ALTER TABLE `order_items`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `order_status_history`
--
ALTER TABLE `order_status_history`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `pizzas`
--
ALTER TABLE `pizzas`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `pizza_images`
--
ALTER TABLE `pizza_images`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `pizza_variants`
--
ALTER TABLE `pizza_variants`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `roles`
--
ALTER TABLE `roles`
    MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `sizes`
--
ALTER TABLE `sizes`
    MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `statuses`
--
ALTER TABLE `statuses`
    MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `tags`
--
ALTER TABLE `tags`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `users`
--
ALTER TABLE `users`
    MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pre tabuľku `user_states`
--
ALTER TABLE `user_states`
    MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Obmedzenie pre exportované tabuľky
--

--
-- Obmedzenie pre tabuľku `addresses`
--
ALTER TABLE `addresses`
    ADD CONSTRAINT `FKr9ce5hb61hmpvm107ccip0irl` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`);

--
-- Obmedzenie pre tabuľku `carts`
--
ALTER TABLE `carts`
    ADD CONSTRAINT `FKb5o626f86h46m4s7ms6ginnop` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Obmedzenie pre tabuľku `cart_items`
--
ALTER TABLE `cart_items`
    ADD CONSTRAINT `FKp4pvmkk7rql4om74om75fdh3k` FOREIGN KEY (`pizza_variant_id`) REFERENCES `pizza_variants` (`id`),
  ADD CONSTRAINT `FKpcttvuq4mxppo8sxggjtn5i2c` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`);

--
-- Obmedzenie pre tabuľku `orders`
--
ALTER TABLE `orders`
    ADD CONSTRAINT `FK32ql8ubntj5uh44ph9659tiih` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKi2ajisbtquk086iydi1xtwtt9` FOREIGN KEY (`cook_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKkda753b42924l6hhnyxt75n6c` FOREIGN KEY (`courier_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKsskkpl1vd8t45wcvx150udmvo` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`);

--
-- Obmedzenie pre tabuľku `order_items`
--
ALTER TABLE `order_items`
    ADD CONSTRAINT `FKbioxgbv59vetrxe0ejfubep1w` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `FKnbgj0pw1a12jgb7ghyp0u4rtw` FOREIGN KEY (`pizza_variant_id`) REFERENCES `pizza_variants` (`id`);

--
-- Obmedzenie pre tabuľku `order_status_history`
--
ALTER TABLE `order_status_history`
    ADD CONSTRAINT `FK59scksth8uv22ht8pi3hyb9sd` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`),
  ADD CONSTRAINT `FKj7bba43h8j0n4evd2wvudvpjc` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `FKnmcbg3mmbt8wfva97ra40nmp3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Obmedzenie pre tabuľku `pizza_images`
--
ALTER TABLE `pizza_images`
    ADD CONSTRAINT `FKkyi9vwky7vqqdrd68ydqef3il` FOREIGN KEY (`pizza_id`) REFERENCES `pizzas` (`id`);

--
-- Obmedzenie pre tabuľku `pizza_ingredients`
--
ALTER TABLE `pizza_ingredients`
    ADD CONSTRAINT `FKju2oqtfdoeof2tlcl3obwjrbx` FOREIGN KEY (`pizza_id`) REFERENCES `pizzas` (`id`),
  ADD CONSTRAINT `FKsswotlcectm3xdeumyouanr7b` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`);

--
-- Obmedzenie pre tabuľku `pizza_tags`
--
ALTER TABLE `pizza_tags`
    ADD CONSTRAINT `FKaycdcelst97ub3w6l7lshqogs` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`),
  ADD CONSTRAINT `FKct8pd18sl0udsiftaddp7bw6p` FOREIGN KEY (`pizza_id`) REFERENCES `pizzas` (`id`);

--
-- Obmedzenie pre tabuľku `pizza_variants`
--
ALTER TABLE `pizza_variants`
    ADD CONSTRAINT `FKasd1ggkgl849bi664wk8qq1f1` FOREIGN KEY (`pizza_id`) REFERENCES `pizzas` (`id`),
  ADD CONSTRAINT `FKot2hudalp060ly1p4r6ivc3mf` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`);

--
-- Obmedzenie pre tabuľku `users`
--
ALTER TABLE `users`
    ADD CONSTRAINT `FKp56c1712k691lhsyewcssf40f` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `FKqsjrtagn6ibk5cfy1uirvb87h` FOREIGN KEY (`user_states_id`) REFERENCES `user_states` (`id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- Ciselniky (potrebne pre beh aplikacie, nie su to demo data)
INSERT INTO `roles` (`id`, `name`, `slug`) VALUES
                                               (1, 'Zákazník', 'customer'),
                                               (2, 'Kuchár', 'cook'),
                                               (3, 'Kuriér', 'courier');

INSERT INTO `user_states` (`id`, `name`, `slug`) VALUES
                                                     (1, 'Aktívny', 'active'),
                                                     (2, 'Neaktívny', 'inactive');

INSERT INTO `statuses` (`id`, `name`, `slug`) VALUES
                                                  (1, 'Nová', 'new'),
                                                  (2, 'V príprave', 'in_preparation'),
                                                  (3, 'Pripravená', 'ready'),
                                                  (4, 'Na rozvoze', 'out_for_delivery'),
                                                  (5, 'Doručená', 'delivered'),
                                                  (6, 'Zrušená', 'cancelled');

INSERT INTO `sizes` (`id`, `diameter_cm`, `name`, `slug`) VALUES
                                                              (1, 26, 'Malá', 'small'),
                                                              (2, 32, 'Stredná', 'medium'),
                                                              (3, 42, 'Veľká', 'large');

START TRANSACTION;

INSERT INTO `users` (`id`, `created_at`, `updated_at`, `deleted_at`, `email`, `name`, `password`, `surname`, `telephone`, `role_id`, `user_states_id`) VALUES
                                                                                                                                                           (2, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'kuchar1@pizzeria.test', 'Peter', '$2a$10$w8f3xziTgMMFyJhnwIjxqevHecIa7o68nWGYmFigoKmTEV0/7U/zO', 'Varga', '+421900100001', 2, 1),
                                                                                                                                                           (3, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'kuchar2@pizzeria.test', 'Mária', '$2a$10$eLfOcnSI8y9sepy1ruajmuHNj2b6R04fsdBUgxnHUQPVAn0XC68HC', 'Kováčová', '+421900100002', 2, 1),
                                                                                                                                                           (4, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'kurier1@pizzeria.test', 'Tomáš', '$2a$10$qYnZzPBIeUx7nfCMLjpNdukAc8IXLw.4izlA2xh2jX7WWkM4EYWqa', 'Horváth', '+421900100003', 3, 1),
                                                                                                                                                           (5, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'kurier2@pizzeria.test', 'Lukáš', '$2a$10$1TojsnQA5HpqSp91CwLj1e28Ao5IZgttoFssnBeinPtYx.uDwTqdG', 'Tóth', '+421900100004', 3, 1),
                                                                                                                                                           (6, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik1@pizzeria.test', 'Jana', '$2a$10$5Ggq95GUDama9wUKaQhOfuWsMIOxCsuPxTqPbwiXBx1spzjj.Weoa', 'Nováková', '+421900100005', 1, 1),
                                                                                                                                                           (7, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik2@pizzeria.test', 'Martin', '$2a$10$nEicXt9vagkucdsK8VunCesZ/Pp/6RTRPKZYrDejFYS25VavZx.Ci', 'Baláž', '+421900100006', 1, 1),
                                                                                                                                                           (8, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik3@pizzeria.test', 'Eva', '$2a$10$qxyiHLLuBxHarE6jvsUQhe3Bc30IXRRCFnvxrx4ZARabXSsT9A5vi', 'Molnárová', '+421900100007', 1, 1),
                                                                                                                                                           (9, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik4@pizzeria.test', 'Ján', '$2a$10$obyiRdF5k5shdvx1b.LWy.yN9tFPngK3tQAzP13raVtgqHreT8gpe', 'Lukáč', '+421900100008', 1, 1),
                                                                                                                                                           (10, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik5@pizzeria.test', 'Zuzana', '$2a$10$hXuerHZCubSPCI.WufGubuLfDhb2RRNug2YZ3V80pUHvQxmcs0ETK', 'Šimková', '+421900100009', 1, 1),
                                                                                                                                                           (11, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik6@pizzeria.test', 'Michal', '$2a$10$wmY8QxxDxGXv00PuRFNdVeM/8yq0CKxz56HjC6.m6m4hUDPDFTxPS', 'Kučera', '+421900100010', 1, 1),
                                                                                                                                                           (12, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik7@pizzeria.test', 'Katarína', '$2a$10$mfPQHXaibo14K06oeDEdF.DSOBIsLV/px2tL3VyuuGcA/1rxe1dLC', 'Poláková', '+421900100011', 1, 1),
                                                                                                                                                           (13, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik8@pizzeria.test', 'Marek', '$2a$10$Aq.5Amkw12lQFMIXUWtwguxfUW3HJGVnqrq1OsjyDt4xEMzcqmCui', 'Urban', '+421900100012', 1, 1),
                                                                                                                                                           (14, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik9@pizzeria.test', 'Lucia', '$2a$10$cykGFjHRN91TUD4GNrLnPeVEpeSJPVAJ1QvsMkiRpfI0D87yKhD/O', 'Benková', '+421900100013', 1, 1),
                                                                                                                                                           (15, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik10@pizzeria.test', 'Pavol', '$2a$10$XJMikKk4chZJVfdmFLkk1exLiqTvtqLsYI0g4jkI2lk23UbYJOzua', 'Hudák', '+421900100014', 1, 1),
                                                                                                                                                           (16, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik11@pizzeria.test', 'Veronika', '$2a$10$xtqjdxRo1pkHcd9bF7jZZeuDLhF3gVz/xzrisjcuZFcAmKB9cpT8i', 'Gajdošová', '+421900100015', 1, 1),
                                                                                                                                                           (17, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik12@pizzeria.test', 'Róbert', '$2a$10$bU7RnNeqOmlSgaek7BP/QO9/Oe4dMmq8KAr0rD/guv44H4BsOrTr2', 'Sloboda', '+421900100016', 1, 1),
                                                                                                                                                           (18, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik13@pizzeria.test', 'Monika', '$2a$10$TmI9vgPvzfY0XkR93pNxD.N2fT7yQQXOmtcETWgKyvMhoABdz6boC', 'Krajčírová', '+421900100017', 1, 1),
                                                                                                                                                           (19, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik14@pizzeria.test', 'Filip', '$2a$10$vh8lqUqF4.de3K1WcqGPEeF9K1ZLLErMu9MatJJSwRda01hzrl/du', 'Oravec', '+421900100018', 1, 1),
                                                                                                                                                           (20, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik15@pizzeria.test', 'Simona', '$2a$10$FYftXgXsOX36XUPjjxXthuuAxJh53qoJ3oDq0EHorCE6j.AVYVp6y', 'Ďurišová', '+421900100019', 1, 1),
                                                                                                                                                           (21, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik16@pizzeria.test', 'Juraj', '$2a$10$PoTIO86Xi9EQOcmWXaRQwOVUAGZpBKsNtViFrIwOHqS/C1Drh21Tu', 'Mináč', '+421900100020', 1, 1),
                                                                                                                                                           (22, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik17@pizzeria.test', 'Barbora', '$2a$10$KA0YqNA20ndKJXmfvmunUuPbFjZoMJQxMRvPb4kSVTFgzh2QsguR2', 'Kollárová', '+421900100021', 1, 1),
                                                                                                                                                           (23, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik18@pizzeria.test', 'Dávid', '$2a$10$0/neYNc1X2BVXglcXmg1..IqzNOSXDyFMQWBDnl5KWgxKCDSPpJES', 'Šebo', '+421900100022', 1, 1),
                                                                                                                                                           (24, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik19@pizzeria.test', 'Nikola', '$2a$10$.OIhmU/.nP0mISxjewmSfeRaq/7RPrh5giIRvTVTe5Q5rbd2mBwDS', 'Hanzelová', '+421900100023', 1, 1),
                                                                                                                                                           (25, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', NULL, 'zakaznik20@pizzeria.test', 'Samuel', '$2a$10$mKSVE9H2NTNNliB6gYEGLurnFy2vq/j/U7MrCCNmkElMxsEgfqfN6', 'Fiala', '+421900100024', 1, 2);

INSERT INTO `addresses` (`id`, `created_at`, `updated_at`, `city`, `house_number`, `street`, `zip`, `users_id`, `is_default`) VALUES
                                                                                                                                  (1, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 6, 1),
                                                                                                                                  (2, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '5', 'Štefánikova trieda', '949 01', 7, 1),
                                                                                                                                  (3, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '7', 'Farská', '949 01', 8, 1),
                                                                                                                                  (4, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '9', 'Mostná', '949 01', 9, 1),
                                                                                                                                  (5, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '11', 'Chrenovská', '949 01', 10, 1),
                                                                                                                                  (6, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '13', 'Akademická', '949 01', 11, 1),
                                                                                                                                  (7, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '15', 'Kupecká', '949 01', 12, 1),
                                                                                                                                  (8, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '17', 'Fraňa Mojtu', '949 01', 13, 1),
                                                                                                                                  (9, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '19', 'Trieda Andreja Hlinku', '949 01', 14, 1),
                                                                                                                                  (10, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '21', 'Štefánikova trieda', '949 01', 15, 1),
                                                                                                                                  (11, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '23', 'Farská', '949 01', 16, 1),
                                                                                                                                  (12, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '25', 'Mostná', '949 01', 17, 1),
                                                                                                                                  (13, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '27', 'Chrenovská', '949 01', 18, 1),
                                                                                                                                  (14, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '29', 'Akademická', '949 01', 19, 1),
                                                                                                                                  (15, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '31', 'Kupecká', '949 01', 20, 1),
                                                                                                                                  (16, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '33', 'Fraňa Mojtu', '949 01', 21, 1),
                                                                                                                                  (17, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '35', 'Trieda Andreja Hlinku', '949 01', 22, 1),
                                                                                                                                  (18, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '37', 'Štefánikova trieda', '949 01', 23, 1),
                                                                                                                                  (19, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '39', 'Farská', '949 01', 24, 1),
                                                                                                                                  (20, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '41', 'Mostná', '949 01', 25, 1),
                                                                                                                                  (21, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '12', 'Trieda Andreja Hlinku', '949 11', 6, 0),
                                                                                                                                  (22, '2026-11-01 09:00:00.000000', '2026-11-01 09:00:00.000000', 'Nitra', '12', 'Štefánikova trieda', '949 11', 7, 0);

INSERT INTO `ingredients` (`id`, `name`, `type`, `is_vegan`, `is_vegetarian`) VALUES
                                                                                  (1, 'Paradajková omáčka', 'SAUCE', 1, 1),
                                                                                  (2, 'Smotanový základ', 'SAUCE', 0, 1),
                                                                                  (3, 'BBQ omáčka', 'SAUCE', 1, 1),
                                                                                  (4, 'Mozzarella', 'CHEESE', 0, 1),
                                                                                  (5, 'Gorgonzola', 'CHEESE', 0, 1),
                                                                                  (6, 'Parmezán', 'CHEESE', 0, 0),
                                                                                  (7, 'Niva', 'CHEESE', 0, 1),
                                                                                  (8, 'Šunka', 'MEAT', 0, 0),
                                                                                  (9, 'Prosciutto crudo', 'MEAT', 0, 0),
                                                                                  (10, 'Pikantná saláma', 'MEAT', 0, 0),
                                                                                  (11, 'Slanina', 'MEAT', 0, 0),
                                                                                  (12, 'Kuracie mäso', 'MEAT', 0, 0),
                                                                                  (13, 'Šampiňóny', 'VEGETABLE', 1, 1),
                                                                                  (14, 'Cibuľa', 'VEGETABLE', 1, 1),
                                                                                  (15, 'Paprika', 'VEGETABLE', 1, 1),
                                                                                  (16, 'Olivy', 'VEGETABLE', 1, 1),
                                                                                  (17, 'Kukurica', 'VEGETABLE', 1, 1),
                                                                                  (18, 'Rukola', 'HERB', 1, 1),
                                                                                  (19, 'Bazalka', 'HERB', 1, 1),
                                                                                  (20, 'Ananás', 'FRUIT', 1, 1),
                                                                                  (21, 'Krevety', 'OTHER', 0, 0),
                                                                                  (22, 'Tuniak', 'OTHER', 0, 0),
                                                                                  (23, 'Vajce', 'OTHER', 0, 1),
                                                                                  (24, 'Feferóny', 'VEGETABLE', 1, 1);

INSERT INTO `tags` (`id`, `name`) VALUES
                                      (1, 'Klasika'),
                                      (2, 'Pikantná'),
                                      (3, 'Vegetariánska'),
                                      (4, 'Vegánska'),
                                      (5, 'Mäsová'),
                                      (6, 'Novinka'),
                                      (7, 'Obľúbená'),
                                      (8, 'Syrová'),
                                      (9, 'Morské plody'),
                                      (10, 'Sladko-slaná'),
                                      (11, 'Šéfkuchár odporúča'),
                                      (12, 'Ľahká');

INSERT INTO `pizzas` (`id`, `created_at`, `updated_at`, `deleted_at`, `html_description`, `main_description`, `slug`, `title`) VALUES
                                                                                                                                   (1, '2026-11-01 10:00:00.000000', '2026-11-01 10:00:00.000000', NULL, '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Paradajky, mozzarella a čerstvá bazalka.', 'margherita', 'Margherita'),
                                                                                                                                   (2, '2026-11-01 11:00:00.000000', '2026-11-01 11:00:00.000000', NULL, '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Jemné prosciutto crudo, mozzarella a rukola.', 'prosciutto', 'Prosciutto'),
                                                                                                                                   (3, '2026-11-01 12:00:00.000000', '2026-11-01 12:00:00.000000', NULL, '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Šunka, saláma a slanina pre milovníkov mäsa.', 'masova', 'Mäsová'),
                                                                                                                                   (4, '2026-11-01 13:00:00.000000', '2026-11-01 13:00:00.000000', NULL, '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', 'zeleninova', 'Zeleninová'),
                                                                                                                                   (5, '2026-11-01 14:00:00.000000', '2026-11-01 14:00:00.000000', NULL, '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Krevety a tuniak na paradajkovom základe.', 'morske-plody', 'Morské plody'),
                                                                                                                                   (6, '2026-11-01 15:00:00.000000', '2026-11-01 15:00:00.000000', NULL, '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunka, mozzarella a šampiňóny.', 'sunkova', 'Šunková'),
                                                                                                                                   (7, '2026-11-01 16:00:00.000000', '2026-11-01 16:00:00.000000', NULL, '<p>Pikantná saláma a feferóny.</p>', 'Pikantná saláma a feferóny.', 'diavola', 'Diavola'),
                                                                                                                                   (8, '2026-11-01 17:00:00.000000', '2026-11-01 17:00:00.000000', NULL, '<p>Štyri syry na smotanovom základe.</p>', 'Štyri syry na smotanovom základe.', 'quattro-formaggi', 'Quattro Formaggi'),
                                                                                                                                   (9, '2026-11-01 18:00:00.000000', '2026-11-01 18:00:00.000000', NULL, '<p>Šunka a ananás.</p>', 'Šunka a ananás.', 'hawai', 'Hawai'),
                                                                                                                                   (10, '2026-11-01 19:00:00.000000', '2026-11-01 19:00:00.000000', NULL, '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Paradajková omáčka, olivy a bazalka bez syra.', 'marinara', 'Marinara'),
                                                                                                                                   (11, '2026-11-01 20:00:00.000000', '2026-11-01 20:00:00.000000', NULL, '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracie mäso, BBQ omáčka a cibuľa.', 'kuracia-bbq', 'Kuracia BBQ'),
                                                                                                                                   (12, '2026-11-01 21:00:00.000000', '2026-11-01 21:00:00.000000', NULL, '<p>Smotana, slanina, vajce a parmezán.</p>', 'Smotana, slanina, vajce a parmezán.', 'carbonara', 'Carbonara'),
                                                                                                                                   (13, '2026-11-01 22:00:00.000000', '2026-11-01 22:00:00.000000', NULL, '<p>Tuniak a červená cibuľa.</p>', 'Tuniak a červená cibuľa.', 'tonno', 'Tonno'),
                                                                                                                                   (14, '2026-11-01 23:00:00.000000', '2026-11-01 23:00:00.000000', NULL, '<p>Šampiňóny a mozzarella.</p>', 'Šampiňóny a mozzarella.', 'funghi', 'Funghi'),
                                                                                                                                   (15, '2026-11-02 00:00:00.000000', '2026-11-02 00:00:00.000000', NULL, '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Šunka, šampiňóny, olivy a vajce.', 'capricciosa', 'Capricciosa'),
                                                                                                                                   (16, '2026-11-02 01:00:00.000000', '2026-11-02 01:00:00.000000', NULL, '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Zelenina a rukola bez živočíšnych surovín.', 'vegana', 'Vegana'),
                                                                                                                                   (17, '2026-11-02 02:00:00.000000', '2026-11-02 02:00:00.000000', NULL, '<p>Slanina, cibuľa, niva a vajce.</p>', 'Slanina, cibuľa, niva a vajce.', 'gazdovska', 'Gazdovská'),
                                                                                                                                   (18, '2026-11-02 03:00:00.000000', '2026-11-02 03:00:00.000000', NULL, '<p>Kuracie mäso a kukurica na smotane.</p>', 'Kuracie mäso a kukurica na smotane.', 'pollo', 'Pollo'),
                                                                                                                                   (19, '2026-11-02 04:00:00.000000', '2026-11-02 04:00:00.000000', NULL, '<p>Rukola, parmezán a mozzarella.</p>', 'Rukola, parmezán a mozzarella.', 'rucola', 'Rucola'),
                                                                                                                                   (20, '2026-11-02 05:00:00.000000', '2026-11-02 05:00:00.000000', NULL, '<p>Saláma, kukurica a feferóny.</p>', 'Saláma, kukurica a feferóny.', 'mexicana', 'Mexicana');

INSERT INTO `pizza_variants` (`id`, `created_at`, `updated_at`, `deleted_at`, `price`, `pizza_id`, `size_id`) VALUES
                                                                                                                  (1, '2026-11-01 10:00:00.000000', '2026-11-01 10:00:00.000000', NULL, 6.2, 1, 1),
                                                                                                                  (2, '2026-11-01 10:00:00.000000', '2026-11-01 10:00:00.000000', NULL, 8.6, 1, 2),
                                                                                                                  (3, '2026-11-01 10:00:00.000000', '2026-11-01 10:00:00.000000', NULL, 11.5, 1, 3),
                                                                                                                  (4, '2026-11-01 11:00:00.000000', '2026-11-01 11:00:00.000000', NULL, 7.9, 2, 1),
                                                                                                                  (5, '2026-11-01 11:00:00.000000', '2026-11-01 11:00:00.000000', NULL, 10.3, 2, 2),
                                                                                                                  (6, '2026-11-01 11:00:00.000000', '2026-11-01 11:00:00.000000', NULL, 13.2, 2, 3),
                                                                                                                  (7, '2026-11-01 12:00:00.000000', '2026-11-01 12:00:00.000000', NULL, 8.5, 3, 1),
                                                                                                                  (8, '2026-11-01 12:00:00.000000', '2026-11-01 12:00:00.000000', NULL, 10.9, 3, 2),
                                                                                                                  (9, '2026-11-01 12:00:00.000000', '2026-11-01 12:00:00.000000', NULL, 13.8, 3, 3),
                                                                                                                  (10, '2026-11-01 13:00:00.000000', '2026-11-01 13:00:00.000000', NULL, 7.2, 4, 1),
                                                                                                                  (11, '2026-11-01 13:00:00.000000', '2026-11-01 13:00:00.000000', NULL, 9.6, 4, 2),
                                                                                                                  (12, '2026-11-01 13:00:00.000000', '2026-11-01 13:00:00.000000', NULL, 12.5, 4, 3),
                                                                                                                  (13, '2026-11-01 14:00:00.000000', '2026-11-01 14:00:00.000000', NULL, 8.9, 5, 1),
                                                                                                                  (14, '2026-11-01 14:00:00.000000', '2026-11-01 14:00:00.000000', NULL, 11.3, 5, 2),
                                                                                                                  (15, '2026-11-01 14:00:00.000000', '2026-11-01 14:00:00.000000', NULL, 14.2, 5, 3),
                                                                                                                  (16, '2026-11-01 15:00:00.000000', '2026-11-01 15:00:00.000000', NULL, 7.1, 6, 1),
                                                                                                                  (17, '2026-11-01 15:00:00.000000', '2026-11-01 15:00:00.000000', NULL, 9.5, 6, 2),
                                                                                                                  (18, '2026-11-01 15:00:00.000000', '2026-11-01 15:00:00.000000', NULL, 12.4, 6, 3),
                                                                                                                  (19, '2026-11-01 16:00:00.000000', '2026-11-01 16:00:00.000000', NULL, 7.8, 7, 1),
                                                                                                                  (20, '2026-11-01 16:00:00.000000', '2026-11-01 16:00:00.000000', NULL, 10.2, 7, 2),
                                                                                                                  (21, '2026-11-01 16:00:00.000000', '2026-11-01 16:00:00.000000', NULL, 13.1, 7, 3),
                                                                                                                  (22, '2026-11-01 17:00:00.000000', '2026-11-01 17:00:00.000000', NULL, 8.4, 8, 1),
                                                                                                                  (23, '2026-11-01 17:00:00.000000', '2026-11-01 17:00:00.000000', NULL, 10.8, 8, 2),
                                                                                                                  (24, '2026-11-01 17:00:00.000000', '2026-11-01 17:00:00.000000', NULL, 13.7, 8, 3),
                                                                                                                  (25, '2026-11-01 18:00:00.000000', '2026-11-01 18:00:00.000000', NULL, 7.4, 9, 1),
                                                                                                                  (26, '2026-11-01 18:00:00.000000', '2026-11-01 18:00:00.000000', NULL, 9.8, 9, 2),
                                                                                                                  (27, '2026-11-01 18:00:00.000000', '2026-11-01 18:00:00.000000', NULL, 12.7, 9, 3),
                                                                                                                  (28, '2026-11-01 19:00:00.000000', '2026-11-01 19:00:00.000000', NULL, 5.6, 10, 1),
                                                                                                                  (29, '2026-11-01 19:00:00.000000', '2026-11-01 19:00:00.000000', NULL, 8.0, 10, 2),
                                                                                                                  (30, '2026-11-01 19:00:00.000000', '2026-11-01 19:00:00.000000', NULL, 10.9, 10, 3),
                                                                                                                  (31, '2026-11-01 20:00:00.000000', '2026-11-01 20:00:00.000000', NULL, 8.2, 11, 1),
                                                                                                                  (32, '2026-11-01 20:00:00.000000', '2026-11-01 20:00:00.000000', NULL, 10.6, 11, 2),
                                                                                                                  (33, '2026-11-01 20:00:00.000000', '2026-11-01 20:00:00.000000', NULL, 13.5, 11, 3),
                                                                                                                  (34, '2026-11-01 21:00:00.000000', '2026-11-01 21:00:00.000000', NULL, 8.1, 12, 1),
                                                                                                                  (35, '2026-11-01 21:00:00.000000', '2026-11-01 21:00:00.000000', NULL, 10.5, 12, 2),
                                                                                                                  (36, '2026-11-01 21:00:00.000000', '2026-11-01 21:00:00.000000', NULL, 13.4, 12, 3),
                                                                                                                  (37, '2026-11-01 22:00:00.000000', '2026-11-01 22:00:00.000000', NULL, 7.6, 13, 1),
                                                                                                                  (38, '2026-11-01 22:00:00.000000', '2026-11-01 22:00:00.000000', NULL, 10.0, 13, 2),
                                                                                                                  (39, '2026-11-01 22:00:00.000000', '2026-11-01 22:00:00.000000', NULL, 12.9, 13, 3),
                                                                                                                  (40, '2026-11-01 23:00:00.000000', '2026-11-01 23:00:00.000000', NULL, 6.7, 14, 1),
                                                                                                                  (41, '2026-11-01 23:00:00.000000', '2026-11-01 23:00:00.000000', NULL, 9.1, 14, 2),
                                                                                                                  (42, '2026-11-01 23:00:00.000000', '2026-11-01 23:00:00.000000', NULL, 12.0, 14, 3),
                                                                                                                  (43, '2026-11-02 00:00:00.000000', '2026-11-02 00:00:00.000000', NULL, 8.0, 15, 1),
                                                                                                                  (44, '2026-11-02 00:00:00.000000', '2026-11-02 00:00:00.000000', NULL, 10.4, 15, 2),
                                                                                                                  (45, '2026-11-02 00:00:00.000000', '2026-11-02 00:00:00.000000', NULL, 13.3, 15, 3),
                                                                                                                  (46, '2026-11-02 01:00:00.000000', '2026-11-02 01:00:00.000000', NULL, 7.0, 16, 1),
                                                                                                                  (47, '2026-11-02 01:00:00.000000', '2026-11-02 01:00:00.000000', NULL, 9.4, 16, 2),
                                                                                                                  (48, '2026-11-02 01:00:00.000000', '2026-11-02 01:00:00.000000', NULL, 12.3, 16, 3),
                                                                                                                  (49, '2026-11-02 02:00:00.000000', '2026-11-02 02:00:00.000000', NULL, 8.6, 17, 1),
                                                                                                                  (50, '2026-11-02 02:00:00.000000', '2026-11-02 02:00:00.000000', NULL, 11.0, 17, 2),
                                                                                                                  (51, '2026-11-02 02:00:00.000000', '2026-11-02 02:00:00.000000', NULL, 13.9, 17, 3),
                                                                                                                  (52, '2026-11-02 03:00:00.000000', '2026-11-02 03:00:00.000000', NULL, 7.9, 18, 1),
                                                                                                                  (53, '2026-11-02 03:00:00.000000', '2026-11-02 03:00:00.000000', NULL, 10.3, 18, 2),
                                                                                                                  (54, '2026-11-02 03:00:00.000000', '2026-11-02 03:00:00.000000', NULL, 13.2, 18, 3),
                                                                                                                  (55, '2026-11-02 04:00:00.000000', '2026-11-02 04:00:00.000000', NULL, 7.3, 19, 1),
                                                                                                                  (56, '2026-11-02 04:00:00.000000', '2026-11-02 04:00:00.000000', NULL, 9.7, 19, 2),
                                                                                                                  (57, '2026-11-02 04:00:00.000000', '2026-11-02 04:00:00.000000', NULL, 12.6, 19, 3),
                                                                                                                  (58, '2026-11-02 05:00:00.000000', '2026-11-02 05:00:00.000000', NULL, 8.3, 20, 1),
                                                                                                                  (59, '2026-11-02 05:00:00.000000', '2026-11-02 05:00:00.000000', NULL, 10.7, 20, 2),
                                                                                                                  (60, '2026-11-02 05:00:00.000000', '2026-11-02 05:00:00.000000', NULL, 13.6, 20, 3);

INSERT INTO `pizza_ingredients` (`pizza_id`, `ingredient_id`) VALUES
                                                                  (1, 1),
                                                                  (1, 4),
                                                                  (1, 19),
                                                                  (2, 1),
                                                                  (2, 4),
                                                                  (2, 9),
                                                                  (2, 18),
                                                                  (3, 1),
                                                                  (3, 4),
                                                                  (3, 8),
                                                                  (3, 10),
                                                                  (3, 11),
                                                                  (4, 1),
                                                                  (4, 4),
                                                                  (4, 13),
                                                                  (4, 15),
                                                                  (4, 16),
                                                                  (4, 14),
                                                                  (4, 17),
                                                                  (5, 1),
                                                                  (5, 4),
                                                                  (5, 21),
                                                                  (5, 22),
                                                                  (5, 16),
                                                                  (6, 1),
                                                                  (6, 4),
                                                                  (6, 8),
                                                                  (6, 13),
                                                                  (7, 1),
                                                                  (7, 4),
                                                                  (7, 10),
                                                                  (7, 24),
                                                                  (8, 2),
                                                                  (8, 4),
                                                                  (8, 5),
                                                                  (8, 6),
                                                                  (8, 7),
                                                                  (9, 1),
                                                                  (9, 4),
                                                                  (9, 8),
                                                                  (9, 20),
                                                                  (10, 1),
                                                                  (10, 16),
                                                                  (10, 19),
                                                                  (11, 3),
                                                                  (11, 4),
                                                                  (11, 12),
                                                                  (11, 14),
                                                                  (12, 2),
                                                                  (12, 4),
                                                                  (12, 11),
                                                                  (12, 23),
                                                                  (12, 6),
                                                                  (13, 1),
                                                                  (13, 4),
                                                                  (13, 22),
                                                                  (13, 14),
                                                                  (14, 1),
                                                                  (14, 4),
                                                                  (14, 13),
                                                                  (15, 1),
                                                                  (15, 4),
                                                                  (15, 8),
                                                                  (15, 13),
                                                                  (15, 16),
                                                                  (15, 23),
                                                                  (16, 1),
                                                                  (16, 13),
                                                                  (16, 15),
                                                                  (16, 14),
                                                                  (16, 18),
                                                                  (17, 1),
                                                                  (17, 4),
                                                                  (17, 11),
                                                                  (17, 14),
                                                                  (17, 7),
                                                                  (17, 23),
                                                                  (18, 2),
                                                                  (18, 4),
                                                                  (18, 12),
                                                                  (18, 17),
                                                                  (19, 1),
                                                                  (19, 4),
                                                                  (19, 18),
                                                                  (19, 6),
                                                                  (20, 1),
                                                                  (20, 4),
                                                                  (20, 10),
                                                                  (20, 17),
                                                                  (20, 24);

INSERT INTO `pizza_tags` (`pizza_id`, `tag_id`) VALUES
                                                    (1, 1),
                                                    (1, 7),
                                                    (1, 3),
                                                    (2, 1),
                                                    (2, 5),
                                                    (3, 7),
                                                    (3, 5),
                                                    (4, 3),
                                                    (5, 9),
                                                    (6, 1),
                                                    (6, 5),
                                                    (7, 2),
                                                    (7, 7),
                                                    (7, 5),
                                                    (8, 8),
                                                    (8, 3),
                                                    (9, 10),
                                                    (9, 5),
                                                    (10, 12),
                                                    (10, 4),
                                                    (10, 3),
                                                    (11, 6),
                                                    (11, 5),
                                                    (12, 11),
                                                    (12, 5),
                                                    (14, 12),
                                                    (14, 3),
                                                    (15, 1),
                                                    (15, 5),
                                                    (16, 6),
                                                    (16, 12),
                                                    (16, 4),
                                                    (16, 3),
                                                    (17, 11),
                                                    (17, 5),
                                                    (18, 5),
                                                    (19, 3),
                                                    (20, 2),
                                                    (20, 5);

INSERT INTO `pizza_images` (`id`, `created_at`, `file_url`, `is_main`, `mime_type`, `original_name`, `size_bytes`, `sort_order`, `stored_filename`, `pizza_id`) VALUES
                                                                                                                                                                    (1, '2026-11-01 10:00:00.000000', '/images/home/margherita.webp', 1, 'image/webp', 'margherita.webp', 100000, 0, 'margherita.webp', 1),
                                                                                                                                                                    (2, '2026-11-01 11:00:00.000000', '/images/home/prosciutto.webp', 1, 'image/webp', 'prosciutto.webp', 100000, 0, 'prosciutto.webp', 2),
                                                                                                                                                                    (3, '2026-11-01 12:00:00.000000', '/images/home/masova.webp', 1, 'image/webp', 'masova.webp', 100000, 0, 'masova.webp', 3),
                                                                                                                                                                    (4, '2026-11-01 13:00:00.000000', '/images/home/zelenina.webp', 1, 'image/webp', 'zelenina.webp', 100000, 0, 'zelenina.webp', 4),
                                                                                                                                                                    (5, '2026-11-01 14:00:00.000000', '/images/home/morske-plody.webp', 1, 'image/webp', 'morske-plody.webp', 100000, 0, 'morske-plody.webp', 5),
                                                                                                                                                                    (6, '2026-11-01 15:00:00.000000', '/images/pizza (6).webp', 1, 'image/webp', 'pizza (6).webp', 100000, 0, 'pizza (6).webp', 6),
                                                                                                                                                                    (7, '2026-11-01 16:00:00.000000', '/images/pizza (7).webp', 1, 'image/webp', 'pizza (7).webp', 100000, 0, 'pizza (7).webp', 7),
                                                                                                                                                                    (8, '2026-11-01 17:00:00.000000', '/images/pizza (8).webp', 1, 'image/webp', 'pizza (8).webp', 100000, 0, 'pizza (8).webp', 8),
                                                                                                                                                                    (9, '2026-11-01 18:00:00.000000', '/images/pizza (9).webp', 1, 'image/webp', 'pizza (9).webp', 100000, 0, 'pizza (9).webp', 9),
                                                                                                                                                                    (10, '2026-11-01 19:00:00.000000', '/images/pizza (10).webp', 1, 'image/webp', 'pizza (10).webp', 100000, 0, 'pizza (10).webp', 10),
                                                                                                                                                                    (11, '2026-11-01 20:00:00.000000', '/images/home/masova.webp', 1, 'image/webp', 'masova.webp', 100000, 0, 'masova.webp', 11),
                                                                                                                                                                    (12, '2026-11-01 21:00:00.000000', '/images/home/prosciutto.webp', 1, 'image/webp', 'prosciutto.webp', 100000, 0, 'prosciutto.webp', 12),
                                                                                                                                                                    (13, '2026-11-01 22:00:00.000000', '/images/home/morske-plody.webp', 1, 'image/webp', 'morske-plody.webp', 100000, 0, 'morske-plody.webp', 13),
                                                                                                                                                                    (14, '2026-11-01 23:00:00.000000', '/images/home/zelenina.webp', 1, 'image/webp', 'zelenina.webp', 100000, 0, 'zelenina.webp', 14),
                                                                                                                                                                    (15, '2026-11-02 00:00:00.000000', '/images/pizza (6).webp', 1, 'image/webp', 'pizza (6).webp', 100000, 0, 'pizza (6).webp', 15),
                                                                                                                                                                    (16, '2026-11-02 01:00:00.000000', '/images/home/zelenina.webp', 1, 'image/webp', 'zelenina.webp', 100000, 0, 'zelenina.webp', 16),
                                                                                                                                                                    (17, '2026-11-02 02:00:00.000000', '/images/pizza (7).webp', 1, 'image/webp', 'pizza (7).webp', 100000, 0, 'pizza (7).webp', 17),
                                                                                                                                                                    (18, '2026-11-02 03:00:00.000000', '/images/pizza (8).webp', 1, 'image/webp', 'pizza (8).webp', 100000, 0, 'pizza (8).webp', 18),
                                                                                                                                                                    (19, '2026-11-02 04:00:00.000000', '/images/home/margherita.webp', 1, 'image/webp', 'margherita.webp', 100000, 0, 'margherita.webp', 19),
                                                                                                                                                                    (20, '2026-11-02 05:00:00.000000', '/images/pizza (9).webp', 1, 'image/webp', 'pizza (9).webp', 100000, 0, 'pizza (9).webp', 20);

INSERT INTO `carts` (`id`, `created_at`, `updated_at`, `identifier`, `user_id`) VALUES
                                                                                    (1, '2026-12-28 12:00:00.000000', '2026-12-28 12:00:00.000000', '208db80a-0305-5ef9-9890-78a4240af374', 6),
                                                                                    (2, '2026-12-28 12:00:00.000000', '2026-12-28 12:00:00.000000', 'd54e70e5-4252-5def-b2fc-158edebf0439', 7);

INSERT INTO `cart_items` (`quantity`, `cart_id`, `pizza_variant_id`) VALUES
                                                                         (2, 1, 2),
                                                                         (1, 1, 21),
                                                                         (1, 1, 24),
                                                                         (1, 2, 9);

INSERT INTO `orders` (`id`, `created_at`, `updated_at`, `customer_email`, `customer_name`, `customer_note`, `customer_surname`, `customer_telephone`, `delivery_city`, `delivery_house_number`, `delivery_street`, `delivery_zip`, `idempotency_key`, `identifier`, `total_price`, `cook_id`, `courier_id`, `status_id`, `user_id`) VALUES
                                                                                                                                                                                                                                                                                                                                        (1, '2026-12-28 08:00:00.000000', '2026-12-28 08:00:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'c822a31a-cc72-526e-8b25-6cf9cee60777', 'e4192fb7-7e04-5069-a1c0-9ca677635595', 29.6, NULL, NULL, 1, 6),
                                                                                                                                                                                                                                                                                                                                        (2, '2026-12-28 08:04:00.000000', '2026-12-28 08:07:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '4f0a7a60-2951-51b5-9941-425b55a4b92a', '9f54fa8b-3661-5b7b-821a-20e4d78ad2fd', 41.4, 2, NULL, 2, 6),
                                                                                                                                                                                                                                                                                                                                        (3, '2026-12-28 08:08:00.000000', '2026-12-28 08:14:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', '30c62b79-6062-58af-9008-6321bce8590c', '0fc05aeb-28aa-5e1b-a6b2-6e2101466947', 16.8, 2, NULL, 3, 7),
                                                                                                                                                                                                                                                                                                                                        (4, '2026-12-28 08:12:00.000000', '2026-12-28 08:21:00.000000', 'zakaznik7@pizzeria.test', 'Katarína', 'Zvoňte dvakrát.', 'Poláková', '+421900100011', 'Nitra', '15', 'Kupecká', '949 01', 'e8cf9bc5-f907-51d2-9db7-ae7899727947', '5a478a74-b0bf-5096-a249-b9bbb0dc4b74', 21.4, 2, 4, 4, 12),
                                                                                                                                                                                                                                                                                                                                        (5, '2026-12-03 13:00:00.000000', '2026-12-03 13:12:00.000000', 'zakaznik8@pizzeria.test', 'Marek', NULL, 'Urban', '+421900100012', 'Nitra', '17', 'Fraňa Mojtu', '949 01', 'd54953d2-4203-5b20-b631-5d903d347988', '8401f89e-debc-5f5d-9d33-151c2bd433e2', 52.8, 2, 4, 5, 13),
                                                                                                                                                                                                                                                                                                                                        (6, '2026-12-03 23:00:00.000000', '2026-12-03 23:03:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'd0d928dd-ed02-571d-a5e7-b8b79534bd41', 'c0b48eeb-7447-5eac-97df-0d3b907ea15d', 8.0, NULL, NULL, 6, 6),
                                                                                                                                                                                                                                                                                                                                        (7, '2026-12-28 08:24:00.000000', '2026-12-28 08:24:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '13efc14e-b5b0-5016-9500-45d27a50a960', '12c8bbf8-5975-551f-b138-a01ff25892f9', 28.2, NULL, NULL, 1, 6),
                                                                                                                                                                                                                                                                                                                                        (8, '2026-12-28 08:28:00.000000', '2026-12-28 08:31:00.000000', 'zakaznik2@pizzeria.test', 'Martin', 'Zvoňte dvakrát.', 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', '506479ad-1abe-54d2-9548-14b700cb0dd3', '0372971a-aa10-5070-8c70-cad00541aba9', 42.2, 3, NULL, 2, 7),
                                                                                                                                                                                                                                                                                                                                        (9, '2026-12-28 08:32:00.000000', '2026-12-28 08:38:00.000000', 'zakaznik12@pizzeria.test', 'Róbert', NULL, 'Sloboda', '+421900100016', 'Nitra', '25', 'Mostná', '949 01', '8bad5c28-b4f2-565c-95df-94a4ddc7cf15', 'c348ef54-7f3a-5ffc-9c7f-e99403526ae2', 15.8, 3, 5, 3, 17),
                                                                                                                                                                                                                                                                                                                                        (10, '2026-12-28 08:36:00.000000', '2026-12-28 08:45:00.000000', 'zakaznik3@pizzeria.test', 'Eva', NULL, 'Molnárová', '+421900100007', 'Nitra', '7', 'Farská', '949 01', '66f34ce7-ebe9-5a89-ae08-72820492c73b', 'd1889e57-f7ed-5735-8548-506098c93714', 26.4, 3, 5, 4, 8),
                                                                                                                                                                                                                                                                                                                                        (11, '2026-12-06 01:00:00.000000', '2026-12-06 01:12:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '06b5e333-2cd3-58ba-bf07-70d711e79cf3', 'b3871140-230a-5a68-a91d-af9801df2aa5', 46.2, 3, 5, 5, 6),
                                                                                                                                                                                                                                                                                                                                        (12, '2026-12-06 11:00:00.000000', '2026-12-06 11:03:00.000000', 'zakaznik1@pizzeria.test', 'Jana', 'Zvoňte dvakrát.', 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '8d5c0b4d-a468-5cef-a251-2d84d22bcf4c', 'a7c336a5-2f54-5d55-b939-d018eb1f7b60', 7.4, NULL, NULL, 6, 6),
                                                                                                                                                                                                                                                                                                                                        (13, '2026-12-28 08:48:00.000000', '2026-12-28 08:48:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'fc7c04f0-7e71-5940-975d-da4ad7821177', 'd04d5fef-061c-57e0-9d46-f14e736eb49c', 29.2, NULL, NULL, 1, 7),
                                                                                                                                                                                                                                                                                                                                        (14, '2026-12-28 08:52:00.000000', '2026-12-28 08:55:00.000000', 'zakaznik7@pizzeria.test', 'Katarína', NULL, 'Poláková', '+421900100011', 'Nitra', '15', 'Kupecká', '949 01', '4668c3df-bf7f-59b6-8c2b-4ec9a0cfcc73', 'd4fbe94d-b55f-5130-9ed2-8809abc5ea68', 41.1, 2, NULL, 2, 12),
                                                                                                                                                                                                                                                                                                                                        (15, '2026-12-28 08:56:00.000000', '2026-12-28 09:02:00.000000', 'zakaznik8@pizzeria.test', 'Marek', NULL, 'Urban', '+421900100012', 'Nitra', '17', 'Fraňa Mojtu', '949 01', '94b8ee2f-0ddb-5c94-bd1d-c2813eeb385f', '68c117d4-ccb3-534d-afdc-cbd2f9dbea65', 14.0, 2, 4, 3, 13),
                                                                                                                                                                                                                                                                                                                                        (16, '2026-12-28 09:00:00.000000', '2026-12-28 09:09:00.000000', 'zakaznik1@pizzeria.test', 'Jana', 'Zvoňte dvakrát.', 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '8c581a78-b624-5ce4-b23a-9ba890226122', '98be23db-5950-5e3d-9c60-d1ee9663efcc', 26.1, 2, 4, 4, 6),
                                                                                                                                                                                                                                                                                                                                        (17, '2026-12-08 13:00:00.000000', '2026-12-08 13:12:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '4443b707-c724-58fc-98ba-ef8cc0e7190d', 'ec58bec2-ae8d-5c2f-9951-3911808c1742', 53.6, 2, 4, 5, 6),
                                                                                                                                                                                                                                                                                                                                        (18, '2026-12-08 23:00:00.000000', '2026-12-08 23:03:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'ba0283df-8428-580e-9215-77e6988bd0b1', '14597cd9-3364-5093-b910-95d12316ba54', 8.5, NULL, NULL, 6, 7),
                                                                                                                                                                                                                                                                                                                                        (19, '2026-12-28 09:12:00.000000', '2026-12-28 09:12:00.000000', 'zakaznik12@pizzeria.test', 'Róbert', NULL, 'Sloboda', '+421900100016', 'Nitra', '25', 'Mostná', '949 01', 'd18ae9a0-a322-541d-8ad7-7f8accd5357a', 'fe6ecf76-16f6-5dc3-8c8a-6cdf8ecef6ca', 30.0, NULL, NULL, 1, 17),
                                                                                                                                                                                                                                                                                                                                        (20, '2026-12-28 09:16:00.000000', '2026-12-28 09:19:00.000000', 'zakaznik3@pizzeria.test', 'Eva', 'Zvoňte dvakrát.', 'Molnárová', '+421900100007', 'Nitra', '7', 'Farská', '949 01', 'f9b9ffe6-dcae-5ca5-a16a-5762410b4d39', '80d21697-7cb1-5924-8ce2-ca28143e3283', 42.3, 3, NULL, 2, 8),
                                                                                                                                                                                                                                                                                                                                        (21, '2026-12-28 09:20:00.000000', '2026-12-28 09:26:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'c7e2a5dd-cdfd-5021-88e4-842a97d4c5e4', '3c5e29e9-ec91-549d-8e77-91eb4b2e26a1', 11.2, 3, NULL, 3, 6),
                                                                                                                                                                                                                                                                                                                                        (22, '2026-12-28 09:24:00.000000', '2026-12-28 09:33:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '0144f25b-6cd5-52af-a29a-f88fe9566010', '1cbdbc31-66bd-5e76-909b-03dcfa6baf5b', 24.5, 3, 5, 4, 6),
                                                                                                                                                                                                                                                                                                                                        (23, '2026-12-11 01:00:00.000000', '2026-12-11 01:12:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'e931dbe4-3f70-5082-a899-3114a9e672ae', 'ffef9c01-e625-5d89-9c95-adbf3391cacb', 50.1, 3, 5, 5, 7),
                                                                                                                                                                                                                                                                                                                                        (24, '2026-12-11 11:00:00.000000', '2026-12-11 11:03:00.000000', 'zakaznik7@pizzeria.test', 'Katarína', 'Zvoňte dvakrát.', 'Poláková', '+421900100011', 'Nitra', '15', 'Kupecká', '949 01', '65242927-6c77-5f31-bb7a-f2eb4d5fd434', 'e76cabbb-aa35-59bb-ba28-599265bf83dd', 8.6, NULL, NULL, 6, 12),
                                                                                                                                                                                                                                                                                                                                        (25, '2026-12-28 09:36:00.000000', '2026-12-28 09:36:00.000000', 'host@pizzeria.test', 'Hosť', NULL, 'Testovací', '+421900100012', 'Nitra', '17', 'Fraňa Mojtu', '949 01', '06548ec1-3cb1-5fdd-86b4-384c8ca01a95', 'a6751458-2075-5e33-b6b3-6cb20ebd214e', 27.9, NULL, NULL, 1, NULL),
                                                                                                                                                                                                                                                                                                                                        (26, '2026-12-28 09:40:00.000000', '2026-12-28 09:43:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '3c30c8de-0837-505d-ba6d-299511954729', 'cae39e33-b433-54e5-930b-e74cdd6ad334', 41.5, 2, NULL, 2, 6),
                                                                                                                                                                                                                                                                                                                                        (27, '2026-12-28 09:44:00.000000', '2026-12-28 09:50:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'e66b0689-9995-5620-8d55-b5382d08794a', 'cc8bfa27-a92f-5ca1-8199-52231785f4aa', 14.4, 2, 4, 3, 6),
                                                                                                                                                                                                                                                                                                                                        (28, '2026-12-28 09:48:00.000000', '2026-12-28 09:57:00.000000', 'zakaznik2@pizzeria.test', 'Martin', 'Zvoňte dvakrát.', 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'd7625cb3-6117-5b9f-bd3f-344236745631', 'bb46f1cf-64f8-54ba-ae6a-5864454474f6', 20.7, 2, 4, 4, 7),
                                                                                                                                                                                                                                                                                                                                        (29, '2026-12-13 13:00:00.000000', '2026-12-13 13:12:00.000000', 'zakaznik12@pizzeria.test', 'Róbert', NULL, 'Sloboda', '+421900100016', 'Nitra', '25', 'Mostná', '949 01', '5cf50856-3f83-5cd5-bac4-1801feed0827', 'e8fbacfd-78d7-55be-981c-58b76d248403', 51.9, 2, 4, 5, 17),
                                                                                                                                                                                                                                                                                                                                        (30, '2026-12-13 23:00:00.000000', '2026-12-13 23:03:00.000000', 'zakaznik3@pizzeria.test', 'Eva', NULL, 'Molnárová', '+421900100007', 'Nitra', '7', 'Farská', '949 01', '0b053af8-7490-55e7-a5e2-d09f666a07d3', 'edfd0904-c5d7-560c-ae53-e0c2c9405bfb', 8.2, NULL, NULL, 6, 8),
                                                                                                                                                                                                                                                                                                                                        (31, '2026-12-28 10:00:00.000000', '2026-12-28 10:00:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'c3b7035c-4132-572a-8aef-78df2855a1a3', '60733113-2196-557e-a47c-00054ecd7053', 28.6, NULL, NULL, 1, 6),
                                                                                                                                                                                                                                                                                                                                        (32, '2026-12-28 10:04:00.000000', '2026-12-28 10:07:00.000000', 'zakaznik1@pizzeria.test', 'Jana', 'Zvoňte dvakrát.', 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '44996e12-50be-59dd-a92b-b411eb962b60', '6dc7d90b-52c7-5934-b66f-380e18c76061', 41.2, 3, NULL, 2, 6),
                                                                                                                                                                                                                                                                                                                                        (33, '2026-12-28 10:08:00.000000', '2026-12-28 10:14:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', '91e2c092-ec08-5e43-832a-05c2fa76040d', '51c65c5e-6287-52d1-8721-c38ea1ab3532', 15.8, 3, 5, 3, 7),
                                                                                                                                                                                                                                                                                                                                        (34, '2026-12-28 10:12:00.000000', '2026-12-28 10:21:00.000000', 'zakaznik7@pizzeria.test', 'Katarína', NULL, 'Poláková', '+421900100011', 'Nitra', '15', 'Kupecká', '949 01', '85114fff-564b-558e-a196-b2caa7bd1918', 'be813fb9-8f6c-530c-bef8-648be5203fe7', 25.1, 3, 5, 4, 12),
                                                                                                                                                                                                                                                                                                                                        (35, '2026-12-16 01:00:00.000000', '2026-12-16 01:12:00.000000', 'zakaznik8@pizzeria.test', 'Marek', NULL, 'Urban', '+421900100012', 'Nitra', '17', 'Fraňa Mojtu', '949 01', '52873912-3b56-57a9-8af5-b4583ace47b4', '7927565e-c3c7-5dda-b692-073b0b7ea648', 47.1, 3, 5, 5, 13),
                                                                                                                                                                                                                                                                                                                                        (36, '2026-12-16 11:00:00.000000', '2026-12-16 11:03:00.000000', 'zakaznik1@pizzeria.test', 'Jana', 'Zvoňte dvakrát.', 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'c83fbba6-4972-5ba6-8d19-9dcfbc60d7c1', '45ff0cf3-0d16-52e3-80f3-a460411e0fe0', 8.9, NULL, NULL, 6, 6),
                                                                                                                                                                                                                                                                                                                                        (37, '2026-12-28 10:24:00.000000', '2026-12-28 10:24:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '927dd627-87db-5346-a3a4-47d6669c7173', 'b90376c8-75bf-5afe-9f48-2c62e3c5190c', 28.6, NULL, NULL, 1, 6),
                                                                                                                                                                                                                                                                                                                                        (38, '2026-12-28 10:28:00.000000', '2026-12-28 10:31:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'fc5bd645-d828-57fd-a232-04a43ebe675d', '08ea9edd-f182-5fbe-847d-c7dc5af76d26', 41.3, 2, NULL, 2, 7),
                                                                                                                                                                                                                                                                                                                                        (39, '2026-12-28 10:32:00.000000', '2026-12-28 10:38:00.000000', 'zakaznik12@pizzeria.test', 'Róbert', NULL, 'Sloboda', '+421900100016', 'Nitra', '25', 'Mostná', '949 01', 'fc9f70b9-8b30-50d3-a9d3-9df06d417245', '61fc8f4e-3ce7-5ab6-9d28-62ddbc77b663', 16.2, 2, NULL, 3, 17),
                                                                                                                                                                                                                                                                                                                                        (40, '2026-12-28 10:36:00.000000', '2026-12-28 10:45:00.000000', 'zakaznik3@pizzeria.test', 'Eva', 'Zvoňte dvakrát.', 'Molnárová', '+421900100007', 'Nitra', '7', 'Farská', '949 01', 'b680f7cf-5ef3-52fb-bb09-bc89de6196b3', 'b1d9e687-45f5-50f9-8c22-1daa15ed1602', 24.9, 2, 4, 4, 8),
                                                                                                                                                                                                                                                                                                                                        (41, '2026-12-18 13:00:00.000000', '2026-12-18 13:12:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '67cc7e91-9bd9-5e2a-9f63-d0b43985456f', 'e1bd5a22-a41e-5d30-8144-40ca2731d653', 49.7, 2, 4, 5, 6),
                                                                                                                                                                                                                                                                                                                                        (42, '2026-12-18 23:00:00.000000', '2026-12-18 23:03:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '82dcc051-506d-5c17-928e-e4097917a102', 'b8eaf32a-a751-5241-bf9e-53ed066d8fa8', 7.3, NULL, NULL, 6, 6),
                                                                                                                                                                                                                                                                                                                                        (43, '2026-12-28 10:48:00.000000', '2026-12-28 10:48:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'ccc79e41-0133-5f5d-8d0d-b92525d725f0', '31dd9427-36d5-504e-876c-d8f5251ae309', 26.1, NULL, NULL, 1, 7),
                                                                                                                                                                                                                                                                                                                                        (44, '2026-12-28 10:52:00.000000', '2026-12-28 10:55:00.000000', 'zakaznik7@pizzeria.test', 'Katarína', 'Zvoňte dvakrát.', 'Poláková', '+421900100011', 'Nitra', '15', 'Kupecká', '949 01', '214d278a-eb29-5d9f-bcd7-987bcbb36b1c', '8be69685-75af-5b9f-b87d-d57fd2f775ef', 42.4, 3, NULL, 2, 12),
                                                                                                                                                                                                                                                                                                                                        (45, '2026-12-28 10:56:00.000000', '2026-12-28 11:02:00.000000', 'zakaznik8@pizzeria.test', 'Marek', NULL, 'Urban', '+421900100012', 'Nitra', '17', 'Fraňa Mojtu', '949 01', 'abbc4c1a-f0b6-5ead-a7f4-1f6b0302fecd', '42701748-fc73-5eaf-83cc-70a4b9c6a36c', 14.2, 3, 5, 3, 13),
                                                                                                                                                                                                                                                                                                                                        (46, '2026-12-28 11:00:00.000000', '2026-12-28 11:09:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '5d8d8731-af56-5d6e-a0f4-3979a8702239', 'ef7b680e-6cbc-5a45-a313-e932c06e45a4', 27.0, 3, 5, 4, 6),
                                                                                                                                                                                                                                                                                                                                        (47, '2026-12-21 01:00:00.000000', '2026-12-21 01:12:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '51635669-2339-5ea2-8ce6-2322239d45bf', '22d84623-663f-5be9-8812-aaee63d44662', 46.7, 3, 5, 5, 6),
                                                                                                                                                                                                                                                                                                                                        (48, '2026-12-21 11:00:00.000000', '2026-12-21 11:03:00.000000', 'zakaznik2@pizzeria.test', 'Martin', 'Zvoňte dvakrát.', 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', '64a4e739-3adb-55eb-8eff-e4555f8bbf13', '6c41f075-c8af-59e2-b5a1-1ec1fb2531ed', 7.6, NULL, NULL, 6, 7),
                                                                                                                                                                                                                                                                                                                                        (49, '2026-12-28 11:12:00.000000', '2026-12-28 11:12:00.000000', 'zakaznik12@pizzeria.test', 'Róbert', NULL, 'Sloboda', '+421900100016', 'Nitra', '25', 'Mostná', '949 01', 'b906b6ec-bf76-58bd-ab68-53d1a40a7719', '78d38bae-503d-5749-aa8d-26d811dcc604', 28.1, NULL, NULL, 1, 17),
                                                                                                                                                                                                                                                                                                                                        (50, '2026-12-28 11:16:00.000000', '2026-12-28 11:19:00.000000', 'host@pizzeria.test', 'Hosť', NULL, 'Testovací', '+421900100007', 'Nitra', '7', 'Farská', '949 01', '97aeda11-b8cb-5b0f-aabe-40ddf8c8569a', '462296de-c249-5b26-857a-d751e4f3851e', 40.0, 2, NULL, 2, NULL),
                                                                                                                                                                                                                                                                                                                                        (51, '2026-12-28 11:20:00.000000', '2026-12-28 11:26:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'a447337c-6181-56b4-8d62-0702daba0863', 'eba59626-006e-5760-867b-ee7917488ec3', 16.6, 2, 4, 3, 6),
                                                                                                                                                                                                                                                                                                                                        (52, '2026-12-28 11:24:00.000000', '2026-12-28 11:33:00.000000', 'zakaznik1@pizzeria.test', 'Jana', 'Zvoňte dvakrát.', 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', 'cd193d20-47ab-5847-b4e8-f4373bf24187', 'ca933599-5f0c-5315-a50e-6bffd9636bca', 24.5, 2, 4, 4, 6),
                                                                                                                                                                                                                                                                                                                                        (53, '2026-12-23 13:00:00.000000', '2026-12-23 13:12:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'cdfdc603-2418-58bf-826a-25334d232a68', '8d41092c-c3f3-59fa-a0ca-85b49c179021', 52.0, 2, 4, 5, 7),
                                                                                                                                                                                                                                                                                                                                        (54, '2026-12-23 23:00:00.000000', '2026-12-23 23:03:00.000000', 'zakaznik7@pizzeria.test', 'Katarína', NULL, 'Poláková', '+421900100011', 'Nitra', '15', 'Kupecká', '949 01', '7a743229-f8a9-562f-8a0e-5aadbce6255b', '76c8269e-4d6b-5a4a-b36d-0313b6ba907f', 7.8, NULL, NULL, 6, 12),
                                                                                                                                                                                                                                                                                                                                        (55, '2026-12-28 11:36:00.000000', '2026-12-28 11:36:00.000000', 'zakaznik8@pizzeria.test', 'Marek', NULL, 'Urban', '+421900100012', 'Nitra', '17', 'Fraňa Mojtu', '949 01', '3fafb11c-b144-59ee-b13c-30d6f21d177b', '13e67b78-8a78-55f2-8057-af448a2328c1', 27.2, NULL, NULL, 1, 13),
                                                                                                                                                                                                                                                                                                                                        (56, '2026-12-28 11:40:00.000000', '2026-12-28 11:43:00.000000', 'zakaznik1@pizzeria.test', 'Jana', 'Zvoňte dvakrát.', 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '6b013526-4ff6-5fae-8ffe-69ebea742682', '0abc400c-baf2-5bc8-9721-ec985d89c492', 41.6, 3, NULL, 2, 6),
                                                                                                                                                                                                                                                                                                                                        (57, '2026-12-28 11:44:00.000000', '2026-12-28 11:50:00.000000', 'zakaznik1@pizzeria.test', 'Jana', NULL, 'Nováková', '+421900100005', 'Nitra', '3', 'Trieda Andreja Hlinku', '949 01', '1f8cc77c-6f69-5281-875d-20a368d35f4b', '5b363ea6-1e38-5ad8-9e81-a263cdd7143e', 13.4, 3, NULL, 3, 6),
                                                                                                                                                                                                                                                                                                                                        (58, '2026-12-28 11:48:00.000000', '2026-12-28 11:57:00.000000', 'zakaznik2@pizzeria.test', 'Martin', NULL, 'Baláž', '+421900100006', 'Nitra', '5', 'Štefánikova trieda', '949 01', 'c405dd71-91f4-5cb0-acb3-3473fd4a0f95', 'd69cafee-7ec0-5bdb-b2e1-ccf64848bfb0', 26.0, 3, 5, 4, 7),
                                                                                                                                                                                                                                                                                                                                        (59, '2026-12-26 01:00:00.000000', '2026-12-26 01:12:00.000000', 'zakaznik12@pizzeria.test', 'Róbert', NULL, 'Sloboda', '+421900100016', 'Nitra', '25', 'Mostná', '949 01', 'c020542b-9b45-5aea-b7e9-81fdf04953d7', 'e25a3fc5-6989-5f54-9138-9005f439eb59', 50.9, 3, 5, 5, 17),
                                                                                                                                                                                                                                                                                                                                        (60, '2026-12-26 11:00:00.000000', '2026-12-26 11:03:00.000000', 'zakaznik3@pizzeria.test', 'Eva', 'Zvoňte dvakrát.', 'Molnárová', '+421900100007', 'Nitra', '7', 'Farská', '949 01', 'd5018a7a-8f84-5209-b775-052c822e3893', 'f453270f-d3dc-5a83-92ee-d12058fe6144', 6.2, NULL, NULL, 6, 8);

INSERT INTO `order_items` (`id`, `pizza_description`, `pizza_html_description`, `pizza_title`, `quantity`, `size_diameter_cm`, `size_name`, `unit_price`, `order_id`, `pizza_variant_id`) VALUES
                                                                                                                                                                                              (1, 'Šunka, saláma a slanina pre milovníkov mäsa.', '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Mäsová', 2, 32, 'Stredná', 10.9, 1, 8),
                                                                                                                                                                                              (2, 'Pikantná saláma a feferóny.', '<p>Pikantná saláma a feferóny.</p>', 'Diavola', 1, 26, 'Malá', 7.8, 1, 19),
                                                                                                                                                                                              (3, 'Krevety a tuniak na paradajkovom základe.', '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Morské plody', 1, 42, 'Veľká', 14.2, 2, 15),
                                                                                                                                                                                              (4, 'Šunka a ananás.', '<p>Šunka a ananás.</p>', 'Hawai', 2, 32, 'Stredná', 9.8, 2, 26),
                                                                                                                                                                                              (5, 'Tuniak a červená cibuľa.', '<p>Tuniak a červená cibuľa.</p>', 'Tonno', 1, 26, 'Malá', 7.6, 2, 37),
                                                                                                                                                                                              (6, 'Štyri syry na smotanovom základe.', '<p>Štyri syry na smotanovom základe.</p>', 'Quattro Formaggi', 2, 26, 'Malá', 8.4, 3, 22),
                                                                                                                                                                                              (7, 'Paradajková omáčka, olivy a bazalka bez syra.', '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Marinara', 1, 32, 'Stredná', 8.0, 4, 29),
                                                                                                                                                                                              (8, 'Šampiňóny a mozzarella.', '<p>Šampiňóny a mozzarella.</p>', 'Funghi', 2, 26, 'Malá', 6.7, 4, 40),
                                                                                                                                                                                              (9, 'Smotana, slanina, vajce a parmezán.', '<p>Smotana, slanina, vajce a parmezán.</p>', 'Carbonara', 2, 42, 'Veľká', 13.4, 5, 36),
                                                                                                                                                                                              (10, 'Zelenina a rukola bez živočíšnych surovín.', '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Vegana', 1, 32, 'Stredná', 9.4, 5, 47),
                                                                                                                                                                                              (11, 'Saláma, kukurica a feferóny.', '<p>Saláma, kukurica a feferóny.</p>', 'Mexicana', 2, 26, 'Malá', 8.3, 5, 58),
                                                                                                                                                                                              (12, 'Šunka, šampiňóny, olivy a vajce.', '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Capricciosa', 1, 26, 'Malá', 8.0, 6, 43),
                                                                                                                                                                                              (13, 'Slanina, cibuľa, niva a vajce.', '<p>Slanina, cibuľa, niva a vajce.</p>', 'Gazdovská', 2, 32, 'Stredná', 11.0, 7, 50),
                                                                                                                                                                                              (14, 'Paradajky, mozzarella a čerstvá bazalka.', '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Margherita', 1, 26, 'Malá', 6.2, 7, 1),
                                                                                                                                                                                              (15, 'Rukola, parmezán a mozzarella.', '<p>Rukola, parmezán a mozzarella.</p>', 'Rucola', 1, 42, 'Veľká', 12.6, 8, 57),
                                                                                                                                                                                              (16, 'Šunka, saláma a slanina pre milovníkov mäsa.', '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Mäsová', 2, 32, 'Stredná', 10.9, 8, 8),
                                                                                                                                                                                              (17, 'Pikantná saláma a feferóny.', '<p>Pikantná saláma a feferóny.</p>', 'Diavola', 1, 26, 'Malá', 7.8, 8, 19),
                                                                                                                                                                                              (18, 'Jemné prosciutto crudo, mozzarella a rukola.', '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Prosciutto', 2, 26, 'Malá', 7.9, 9, 4),
                                                                                                                                                                                              (19, 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Zeleninová', 1, 32, 'Stredná', 9.6, 10, 11),
                                                                                                                                                                                              (20, 'Štyri syry na smotanovom základe.', '<p>Štyri syry na smotanovom základe.</p>', 'Quattro Formaggi', 2, 26, 'Malá', 8.4, 10, 22),
                                                                                                                                                                                              (21, 'Šunka, mozzarella a šampiňóny.', '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunková', 2, 42, 'Veľká', 12.4, 11, 18),
                                                                                                                                                                                              (22, 'Paradajková omáčka, olivy a bazalka bez syra.', '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Marinara', 1, 32, 'Stredná', 8.0, 11, 29),
                                                                                                                                                                                              (23, 'Šampiňóny a mozzarella.', '<p>Šampiňóny a mozzarella.</p>', 'Funghi', 2, 26, 'Malá', 6.7, 11, 40),
                                                                                                                                                                                              (24, 'Šunka a ananás.', '<p>Šunka a ananás.</p>', 'Hawai', 1, 26, 'Malá', 7.4, 12, 25),
                                                                                                                                                                                              (25, 'Kuracie mäso, BBQ omáčka a cibuľa.', '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracia BBQ', 2, 32, 'Stredná', 10.6, 13, 32),
                                                                                                                                                                                              (26, 'Šunka, šampiňóny, olivy a vajce.', '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Capricciosa', 1, 26, 'Malá', 8.0, 13, 43),
                                                                                                                                                                                              (27, 'Tuniak a červená cibuľa.', '<p>Tuniak a červená cibuľa.</p>', 'Tonno', 1, 42, 'Veľká', 12.9, 14, 39),
                                                                                                                                                                                              (28, 'Slanina, cibuľa, niva a vajce.', '<p>Slanina, cibuľa, niva a vajce.</p>', 'Gazdovská', 2, 32, 'Stredná', 11.0, 14, 50),
                                                                                                                                                                                              (29, 'Paradajky, mozzarella a čerstvá bazalka.', '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Margherita', 1, 26, 'Malá', 6.2, 14, 1),
                                                                                                                                                                                              (30, 'Zelenina a rukola bez živočíšnych surovín.', '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Vegana', 2, 26, 'Malá', 7.0, 15, 46),
                                                                                                                                                                                              (31, 'Kuracie mäso a kukurica na smotane.', '<p>Kuracie mäso a kukurica na smotane.</p>', 'Pollo', 1, 32, 'Stredná', 10.3, 16, 53),
                                                                                                                                                                                              (32, 'Jemné prosciutto crudo, mozzarella a rukola.', '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Prosciutto', 2, 26, 'Malá', 7.9, 16, 4),
                                                                                                                                                                                              (33, 'Saláma, kukurica a feferóny.', '<p>Saláma, kukurica a feferóny.</p>', 'Mexicana', 2, 42, 'Veľká', 13.6, 17, 60),
                                                                                                                                                                                              (34, 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Zeleninová', 1, 32, 'Stredná', 9.6, 17, 11),
                                                                                                                                                                                              (35, 'Štyri syry na smotanovom základe.', '<p>Štyri syry na smotanovom základe.</p>', 'Quattro Formaggi', 2, 26, 'Malá', 8.4, 17, 22),
                                                                                                                                                                                              (36, 'Šunka, saláma a slanina pre milovníkov mäsa.', '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Mäsová', 1, 26, 'Malá', 8.5, 18, 7),
                                                                                                                                                                                              (37, 'Krevety a tuniak na paradajkovom základe.', '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Morské plody', 2, 32, 'Stredná', 11.3, 19, 14),
                                                                                                                                                                                              (38, 'Šunka a ananás.', '<p>Šunka a ananás.</p>', 'Hawai', 1, 26, 'Malá', 7.4, 19, 25),
                                                                                                                                                                                              (39, 'Pikantná saláma a feferóny.', '<p>Pikantná saláma a feferóny.</p>', 'Diavola', 1, 42, 'Veľká', 13.1, 20, 21),
                                                                                                                                                                                              (40, 'Kuracie mäso, BBQ omáčka a cibuľa.', '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracia BBQ', 2, 32, 'Stredná', 10.6, 20, 32),
                                                                                                                                                                                              (41, 'Šunka, šampiňóny, olivy a vajce.', '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Capricciosa', 1, 26, 'Malá', 8.0, 20, 43),
                                                                                                                                                                                              (42, 'Paradajková omáčka, olivy a bazalka bez syra.', '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Marinara', 2, 26, 'Malá', 5.6, 21, 28),
                                                                                                                                                                                              (43, 'Smotana, slanina, vajce a parmezán.', '<p>Smotana, slanina, vajce a parmezán.</p>', 'Carbonara', 1, 32, 'Stredná', 10.5, 22, 35),
                                                                                                                                                                                              (44, 'Zelenina a rukola bez živočíšnych surovín.', '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Vegana', 2, 26, 'Malá', 7.0, 22, 46),
                                                                                                                                                                                              (45, 'Šampiňóny a mozzarella.', '<p>Šampiňóny a mozzarella.</p>', 'Funghi', 2, 42, 'Veľká', 12.0, 23, 42),
                                                                                                                                                                                              (46, 'Kuracie mäso a kukurica na smotane.', '<p>Kuracie mäso a kukurica na smotane.</p>', 'Pollo', 1, 32, 'Stredná', 10.3, 23, 53),
                                                                                                                                                                                              (47, 'Jemné prosciutto crudo, mozzarella a rukola.', '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Prosciutto', 2, 26, 'Malá', 7.9, 23, 4),
                                                                                                                                                                                              (48, 'Slanina, cibuľa, niva a vajce.', '<p>Slanina, cibuľa, niva a vajce.</p>', 'Gazdovská', 1, 26, 'Malá', 8.6, 24, 49),
                                                                                                                                                                                              (49, 'Rukola, parmezán a mozzarella.', '<p>Rukola, parmezán a mozzarella.</p>', 'Rucola', 2, 32, 'Stredná', 9.7, 25, 56),
                                                                                                                                                                                              (50, 'Šunka, saláma a slanina pre milovníkov mäsa.', '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Mäsová', 1, 26, 'Malá', 8.5, 25, 7),
                                                                                                                                                                                              (51, 'Paradajky, mozzarella a čerstvá bazalka.', '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Margherita', 1, 42, 'Veľká', 11.5, 26, 3),
                                                                                                                                                                                              (52, 'Krevety a tuniak na paradajkovom základe.', '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Morské plody', 2, 32, 'Stredná', 11.3, 26, 14),
                                                                                                                                                                                              (53, 'Šunka a ananás.', '<p>Šunka a ananás.</p>', 'Hawai', 1, 26, 'Malá', 7.4, 26, 25),
                                                                                                                                                                                              (54, 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Zeleninová', 2, 26, 'Malá', 7.2, 27, 10),
                                                                                                                                                                                              (55, 'Šunka, mozzarella a šampiňóny.', '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunková', 1, 32, 'Stredná', 9.5, 28, 17),
                                                                                                                                                                                              (56, 'Paradajková omáčka, olivy a bazalka bez syra.', '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Marinara', 2, 26, 'Malá', 5.6, 28, 28),
                                                                                                                                                                                              (57, 'Štyri syry na smotanovom základe.', '<p>Štyri syry na smotanovom základe.</p>', 'Quattro Formaggi', 2, 42, 'Veľká', 13.7, 29, 24),
                                                                                                                                                                                              (58, 'Smotana, slanina, vajce a parmezán.', '<p>Smotana, slanina, vajce a parmezán.</p>', 'Carbonara', 1, 32, 'Stredná', 10.5, 29, 35),
                                                                                                                                                                                              (59, 'Zelenina a rukola bez živočíšnych surovín.', '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Vegana', 2, 26, 'Malá', 7.0, 29, 46),
                                                                                                                                                                                              (60, 'Kuracie mäso, BBQ omáčka a cibuľa.', '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracia BBQ', 1, 26, 'Malá', 8.2, 30, 31),
                                                                                                                                                                                              (61, 'Tuniak a červená cibuľa.', '<p>Tuniak a červená cibuľa.</p>', 'Tonno', 2, 32, 'Stredná', 10.0, 31, 38),
                                                                                                                                                                                              (62, 'Slanina, cibuľa, niva a vajce.', '<p>Slanina, cibuľa, niva a vajce.</p>', 'Gazdovská', 1, 26, 'Malá', 8.6, 31, 49),
                                                                                                                                                                                              (63, 'Šunka, šampiňóny, olivy a vajce.', '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Capricciosa', 1, 42, 'Veľká', 13.3, 32, 45),
                                                                                                                                                                                              (64, 'Rukola, parmezán a mozzarella.', '<p>Rukola, parmezán a mozzarella.</p>', 'Rucola', 2, 32, 'Stredná', 9.7, 32, 56),
                                                                                                                                                                                              (65, 'Šunka, saláma a slanina pre milovníkov mäsa.', '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Mäsová', 1, 26, 'Malá', 8.5, 32, 7),
                                                                                                                                                                                              (66, 'Kuracie mäso a kukurica na smotane.', '<p>Kuracie mäso a kukurica na smotane.</p>', 'Pollo', 2, 26, 'Malá', 7.9, 33, 52),
                                                                                                                                                                                              (67, 'Saláma, kukurica a feferóny.', '<p>Saláma, kukurica a feferóny.</p>', 'Mexicana', 1, 32, 'Stredná', 10.7, 34, 59),
                                                                                                                                                                                              (68, 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Zeleninová', 2, 26, 'Malá', 7.2, 34, 10),
                                                                                                                                                                                              (69, 'Jemné prosciutto crudo, mozzarella a rukola.', '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Prosciutto', 2, 42, 'Veľká', 13.2, 35, 6),
                                                                                                                                                                                              (70, 'Šunka, mozzarella a šampiňóny.', '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunková', 1, 32, 'Stredná', 9.5, 35, 17),
                                                                                                                                                                                              (71, 'Paradajková omáčka, olivy a bazalka bez syra.', '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Marinara', 2, 26, 'Malá', 5.6, 35, 28),
                                                                                                                                                                                              (72, 'Krevety a tuniak na paradajkovom základe.', '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Morské plody', 1, 26, 'Malá', 8.9, 36, 13),
                                                                                                                                                                                              (73, 'Pikantná saláma a feferóny.', '<p>Pikantná saláma a feferóny.</p>', 'Diavola', 2, 32, 'Stredná', 10.2, 37, 20),
                                                                                                                                                                                              (74, 'Kuracie mäso, BBQ omáčka a cibuľa.', '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracia BBQ', 1, 26, 'Malá', 8.2, 37, 31),
                                                                                                                                                                                              (75, 'Šunka a ananás.', '<p>Šunka a ananás.</p>', 'Hawai', 1, 42, 'Veľká', 12.7, 38, 27),
                                                                                                                                                                                              (76, 'Tuniak a červená cibuľa.', '<p>Tuniak a červená cibuľa.</p>', 'Tonno', 2, 32, 'Stredná', 10.0, 38, 38),
                                                                                                                                                                                              (77, 'Slanina, cibuľa, niva a vajce.', '<p>Slanina, cibuľa, niva a vajce.</p>', 'Gazdovská', 1, 26, 'Malá', 8.6, 38, 49),
                                                                                                                                                                                              (78, 'Smotana, slanina, vajce a parmezán.', '<p>Smotana, slanina, vajce a parmezán.</p>', 'Carbonara', 2, 26, 'Malá', 8.1, 39, 34),
                                                                                                                                                                                              (79, 'Šampiňóny a mozzarella.', '<p>Šampiňóny a mozzarella.</p>', 'Funghi', 1, 32, 'Stredná', 9.1, 40, 41),
                                                                                                                                                                                              (80, 'Kuracie mäso a kukurica na smotane.', '<p>Kuracie mäso a kukurica na smotane.</p>', 'Pollo', 2, 26, 'Malá', 7.9, 40, 52),
                                                                                                                                                                                              (81, 'Zelenina a rukola bez živočíšnych surovín.', '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Vegana', 2, 42, 'Veľká', 12.3, 41, 48),
                                                                                                                                                                                              (82, 'Saláma, kukurica a feferóny.', '<p>Saláma, kukurica a feferóny.</p>', 'Mexicana', 1, 32, 'Stredná', 10.7, 41, 59),
                                                                                                                                                                                              (83, 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Zeleninová', 2, 26, 'Malá', 7.2, 41, 10),
                                                                                                                                                                                              (84, 'Rukola, parmezán a mozzarella.', '<p>Rukola, parmezán a mozzarella.</p>', 'Rucola', 1, 26, 'Malá', 7.3, 42, 55),
                                                                                                                                                                                              (85, 'Paradajky, mozzarella a čerstvá bazalka.', '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Margherita', 2, 32, 'Stredná', 8.6, 43, 2),
                                                                                                                                                                                              (86, 'Krevety a tuniak na paradajkovom základe.', '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Morské plody', 1, 26, 'Malá', 8.9, 43, 13),
                                                                                                                                                                                              (87, 'Šunka, saláma a slanina pre milovníkov mäsa.', '<p>Šunka, saláma a slanina pre milovníkov mäsa.</p>', 'Mäsová', 1, 42, 'Veľká', 13.8, 44, 9),
                                                                                                                                                                                              (88, 'Pikantná saláma a feferóny.', '<p>Pikantná saláma a feferóny.</p>', 'Diavola', 2, 32, 'Stredná', 10.2, 44, 20),
                                                                                                                                                                                              (89, 'Kuracie mäso, BBQ omáčka a cibuľa.', '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracia BBQ', 1, 26, 'Malá', 8.2, 44, 31),
                                                                                                                                                                                              (90, 'Šunka, mozzarella a šampiňóny.', '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunková', 2, 26, 'Malá', 7.1, 45, 16),
                                                                                                                                                                                              (91, 'Štyri syry na smotanovom základe.', '<p>Štyri syry na smotanovom základe.</p>', 'Quattro Formaggi', 1, 32, 'Stredná', 10.8, 46, 23),
                                                                                                                                                                                              (92, 'Smotana, slanina, vajce a parmezán.', '<p>Smotana, slanina, vajce a parmezán.</p>', 'Carbonara', 2, 26, 'Malá', 8.1, 46, 34),
                                                                                                                                                                                              (93, 'Paradajková omáčka, olivy a bazalka bez syra.', '<p>Paradajková omáčka, olivy a bazalka bez syra.</p>', 'Marinara', 2, 42, 'Veľká', 10.9, 47, 30),
                                                                                                                                                                                              (94, 'Šampiňóny a mozzarella.', '<p>Šampiňóny a mozzarella.</p>', 'Funghi', 1, 32, 'Stredná', 9.1, 47, 41),
                                                                                                                                                                                              (95, 'Kuracie mäso a kukurica na smotane.', '<p>Kuracie mäso a kukurica na smotane.</p>', 'Pollo', 2, 26, 'Malá', 7.9, 47, 52),
                                                                                                                                                                                              (96, 'Tuniak a červená cibuľa.', '<p>Tuniak a červená cibuľa.</p>', 'Tonno', 1, 26, 'Malá', 7.6, 48, 37),
                                                                                                                                                                                              (97, 'Šunka, šampiňóny, olivy a vajce.', '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Capricciosa', 2, 32, 'Stredná', 10.4, 49, 44),
                                                                                                                                                                                              (98, 'Rukola, parmezán a mozzarella.', '<p>Rukola, parmezán a mozzarella.</p>', 'Rucola', 1, 26, 'Malá', 7.3, 49, 55),
                                                                                                                                                                                              (99, 'Slanina, cibuľa, niva a vajce.', '<p>Slanina, cibuľa, niva a vajce.</p>', 'Gazdovská', 1, 42, 'Veľká', 13.9, 50, 51),
                                                                                                                                                                                              (100, 'Paradajky, mozzarella a čerstvá bazalka.', '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Margherita', 2, 32, 'Stredná', 8.6, 50, 2),
                                                                                                                                                                                              (101, 'Krevety a tuniak na paradajkovom základe.', '<p>Krevety a tuniak na paradajkovom základe.</p>', 'Morské plody', 1, 26, 'Malá', 8.9, 50, 13),
                                                                                                                                                                                              (102, 'Saláma, kukurica a feferóny.', '<p>Saláma, kukurica a feferóny.</p>', 'Mexicana', 2, 26, 'Malá', 8.3, 51, 58),
                                                                                                                                                                                              (103, 'Jemné prosciutto crudo, mozzarella a rukola.', '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Prosciutto', 1, 32, 'Stredná', 10.3, 52, 5),
                                                                                                                                                                                              (104, 'Šunka, mozzarella a šampiňóny.', '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunková', 2, 26, 'Malá', 7.1, 52, 16),
                                                                                                                                                                                              (105, 'Šampiňóny, paprika, olivy, cibuľa a kukurica.', '<p>Šampiňóny, paprika, olivy, cibuľa a kukurica.</p>', 'Zeleninová', 2, 42, 'Veľká', 12.5, 53, 12),
                                                                                                                                                                                              (106, 'Štyri syry na smotanovom základe.', '<p>Štyri syry na smotanovom základe.</p>', 'Quattro Formaggi', 1, 32, 'Stredná', 10.8, 53, 23),
                                                                                                                                                                                              (107, 'Smotana, slanina, vajce a parmezán.', '<p>Smotana, slanina, vajce a parmezán.</p>', 'Carbonara', 2, 26, 'Malá', 8.1, 53, 34),
                                                                                                                                                                                              (108, 'Pikantná saláma a feferóny.', '<p>Pikantná saláma a feferóny.</p>', 'Diavola', 1, 26, 'Malá', 7.8, 54, 19),
                                                                                                                                                                                              (109, 'Šunka a ananás.', '<p>Šunka a ananás.</p>', 'Hawai', 2, 32, 'Stredná', 9.8, 55, 26),
                                                                                                                                                                                              (110, 'Tuniak a červená cibuľa.', '<p>Tuniak a červená cibuľa.</p>', 'Tonno', 1, 26, 'Malá', 7.6, 55, 37),
                                                                                                                                                                                              (111, 'Kuracie mäso, BBQ omáčka a cibuľa.', '<p>Kuracie mäso, BBQ omáčka a cibuľa.</p>', 'Kuracia BBQ', 1, 42, 'Veľká', 13.5, 56, 33),
                                                                                                                                                                                              (112, 'Šunka, šampiňóny, olivy a vajce.', '<p>Šunka, šampiňóny, olivy a vajce.</p>', 'Capricciosa', 2, 32, 'Stredná', 10.4, 56, 44),
                                                                                                                                                                                              (113, 'Rukola, parmezán a mozzarella.', '<p>Rukola, parmezán a mozzarella.</p>', 'Rucola', 1, 26, 'Malá', 7.3, 56, 55),
                                                                                                                                                                                              (114, 'Šampiňóny a mozzarella.', '<p>Šampiňóny a mozzarella.</p>', 'Funghi', 2, 26, 'Malá', 6.7, 57, 40),
                                                                                                                                                                                              (115, 'Zelenina a rukola bez živočíšnych surovín.', '<p>Zelenina a rukola bez živočíšnych surovín.</p>', 'Vegana', 1, 32, 'Stredná', 9.4, 58, 47),
                                                                                                                                                                                              (116, 'Saláma, kukurica a feferóny.', '<p>Saláma, kukurica a feferóny.</p>', 'Mexicana', 2, 26, 'Malá', 8.3, 58, 58),
                                                                                                                                                                                              (117, 'Kuracie mäso a kukurica na smotane.', '<p>Kuracie mäso a kukurica na smotane.</p>', 'Pollo', 2, 42, 'Veľká', 13.2, 59, 54),
                                                                                                                                                                                              (118, 'Jemné prosciutto crudo, mozzarella a rukola.', '<p>Jemné prosciutto crudo, mozzarella a rukola.</p>', 'Prosciutto', 1, 32, 'Stredná', 10.3, 59, 5),
                                                                                                                                                                                              (119, 'Šunka, mozzarella a šampiňóny.', '<p>Šunka, mozzarella a šampiňóny.</p>', 'Šunková', 2, 26, 'Malá', 7.1, 59, 16),
                                                                                                                                                                                              (120, 'Paradajky, mozzarella a čerstvá bazalka.', '<p>Paradajky, mozzarella a čerstvá bazalka.</p>', 'Margherita', 1, 26, 'Malá', 6.2, 60, 1);

INSERT INTO `order_status_history` (`id`, `created_at`, `changed_by`, `order_id`, `status_id`) VALUES
                                                                                                   (1, '2026-12-28 08:00:00.000000', 6, 1, 1),
                                                                                                   (2, '2026-12-28 08:04:00.000000', 6, 2, 1),
                                                                                                   (3, '2026-12-28 08:07:00.000000', 2, 2, 2),
                                                                                                   (4, '2026-12-28 08:08:00.000000', 7, 3, 1),
                                                                                                   (5, '2026-12-28 08:11:00.000000', 2, 3, 2),
                                                                                                   (6, '2026-12-28 08:14:00.000000', 2, 3, 3),
                                                                                                   (7, '2026-12-28 08:12:00.000000', 12, 4, 1),
                                                                                                   (8, '2026-12-28 08:15:00.000000', 2, 4, 2),
                                                                                                   (9, '2026-12-28 08:18:00.000000', 2, 4, 3),
                                                                                                   (10, '2026-12-28 08:21:00.000000', 4, 4, 4),
                                                                                                   (11, '2026-12-03 13:00:00.000000', 13, 5, 1),
                                                                                                   (12, '2026-12-03 13:03:00.000000', 2, 5, 2),
                                                                                                   (13, '2026-12-03 13:06:00.000000', 2, 5, 3),
                                                                                                   (14, '2026-12-03 13:09:00.000000', 4, 5, 4),
                                                                                                   (15, '2026-12-03 13:12:00.000000', 4, 5, 5),
                                                                                                   (16, '2026-12-03 23:00:00.000000', 6, 6, 1),
                                                                                                   (17, '2026-12-03 23:03:00.000000', 6, 6, 6),
                                                                                                   (18, '2026-12-28 08:24:00.000000', 6, 7, 1),
                                                                                                   (19, '2026-12-28 08:28:00.000000', 7, 8, 1),
                                                                                                   (20, '2026-12-28 08:31:00.000000', 3, 8, 2),
                                                                                                   (21, '2026-12-28 08:32:00.000000', 17, 9, 1),
                                                                                                   (22, '2026-12-28 08:35:00.000000', 3, 9, 2),
                                                                                                   (23, '2026-12-28 08:38:00.000000', 3, 9, 3),
                                                                                                   (24, '2026-12-28 08:36:00.000000', 8, 10, 1),
                                                                                                   (25, '2026-12-28 08:39:00.000000', 3, 10, 2),
                                                                                                   (26, '2026-12-28 08:42:00.000000', 3, 10, 3),
                                                                                                   (27, '2026-12-28 08:45:00.000000', 5, 10, 4),
                                                                                                   (28, '2026-12-06 01:00:00.000000', 6, 11, 1),
                                                                                                   (29, '2026-12-06 01:03:00.000000', 3, 11, 2),
                                                                                                   (30, '2026-12-06 01:06:00.000000', 3, 11, 3),
                                                                                                   (31, '2026-12-06 01:09:00.000000', 5, 11, 4),
                                                                                                   (32, '2026-12-06 01:12:00.000000', 5, 11, 5),
                                                                                                   (33, '2026-12-06 11:00:00.000000', 6, 12, 1),
                                                                                                   (34, '2026-12-06 11:03:00.000000', 6, 12, 6),
                                                                                                   (35, '2026-12-28 08:48:00.000000', 7, 13, 1),
                                                                                                   (36, '2026-12-28 08:52:00.000000', 12, 14, 1),
                                                                                                   (37, '2026-12-28 08:55:00.000000', 2, 14, 2),
                                                                                                   (38, '2026-12-28 08:56:00.000000', 13, 15, 1),
                                                                                                   (39, '2026-12-28 08:59:00.000000', 2, 15, 2),
                                                                                                   (40, '2026-12-28 09:02:00.000000', 2, 15, 3),
                                                                                                   (41, '2026-12-28 09:00:00.000000', 6, 16, 1),
                                                                                                   (42, '2026-12-28 09:03:00.000000', 2, 16, 2),
                                                                                                   (43, '2026-12-28 09:06:00.000000', 2, 16, 3),
                                                                                                   (44, '2026-12-28 09:09:00.000000', 4, 16, 4),
                                                                                                   (45, '2026-12-08 13:00:00.000000', 6, 17, 1),
                                                                                                   (46, '2026-12-08 13:03:00.000000', 2, 17, 2),
                                                                                                   (47, '2026-12-08 13:06:00.000000', 2, 17, 3),
                                                                                                   (48, '2026-12-08 13:09:00.000000', 4, 17, 4),
                                                                                                   (49, '2026-12-08 13:12:00.000000', 4, 17, 5),
                                                                                                   (50, '2026-12-08 23:00:00.000000', 7, 18, 1),
                                                                                                   (51, '2026-12-08 23:03:00.000000', 7, 18, 6),
                                                                                                   (52, '2026-12-28 09:12:00.000000', 17, 19, 1),
                                                                                                   (53, '2026-12-28 09:16:00.000000', 8, 20, 1),
                                                                                                   (54, '2026-12-28 09:19:00.000000', 3, 20, 2),
                                                                                                   (55, '2026-12-28 09:20:00.000000', 6, 21, 1),
                                                                                                   (56, '2026-12-28 09:23:00.000000', 3, 21, 2),
                                                                                                   (57, '2026-12-28 09:26:00.000000', 3, 21, 3),
                                                                                                   (58, '2026-12-28 09:24:00.000000', 6, 22, 1),
                                                                                                   (59, '2026-12-28 09:27:00.000000', 3, 22, 2),
                                                                                                   (60, '2026-12-28 09:30:00.000000', 3, 22, 3),
                                                                                                   (61, '2026-12-28 09:33:00.000000', 5, 22, 4),
                                                                                                   (62, '2026-12-11 01:00:00.000000', 7, 23, 1),
                                                                                                   (63, '2026-12-11 01:03:00.000000', 3, 23, 2),
                                                                                                   (64, '2026-12-11 01:06:00.000000', 3, 23, 3),
                                                                                                   (65, '2026-12-11 01:09:00.000000', 5, 23, 4),
                                                                                                   (66, '2026-12-11 01:12:00.000000', 5, 23, 5),
                                                                                                   (67, '2026-12-11 11:00:00.000000', 12, 24, 1),
                                                                                                   (68, '2026-12-11 11:03:00.000000', 12, 24, 6),
                                                                                                   (69, '2026-12-28 09:36:00.000000', NULL, 25, 1),
                                                                                                   (70, '2026-12-28 09:40:00.000000', 6, 26, 1),
                                                                                                   (71, '2026-12-28 09:43:00.000000', 2, 26, 2),
                                                                                                   (72, '2026-12-28 09:44:00.000000', 6, 27, 1),
                                                                                                   (73, '2026-12-28 09:47:00.000000', 2, 27, 2),
                                                                                                   (74, '2026-12-28 09:50:00.000000', 2, 27, 3),
                                                                                                   (75, '2026-12-28 09:48:00.000000', 7, 28, 1),
                                                                                                   (76, '2026-12-28 09:51:00.000000', 2, 28, 2),
                                                                                                   (77, '2026-12-28 09:54:00.000000', 2, 28, 3),
                                                                                                   (78, '2026-12-28 09:57:00.000000', 4, 28, 4),
                                                                                                   (79, '2026-12-13 13:00:00.000000', 17, 29, 1),
                                                                                                   (80, '2026-12-13 13:03:00.000000', 2, 29, 2),
                                                                                                   (81, '2026-12-13 13:06:00.000000', 2, 29, 3),
                                                                                                   (82, '2026-12-13 13:09:00.000000', 4, 29, 4),
                                                                                                   (83, '2026-12-13 13:12:00.000000', 4, 29, 5),
                                                                                                   (84, '2026-12-13 23:00:00.000000', 8, 30, 1),
                                                                                                   (85, '2026-12-13 23:03:00.000000', 8, 30, 6),
                                                                                                   (86, '2026-12-28 10:00:00.000000', 6, 31, 1),
                                                                                                   (87, '2026-12-28 10:04:00.000000', 6, 32, 1),
                                                                                                   (88, '2026-12-28 10:07:00.000000', 3, 32, 2),
                                                                                                   (89, '2026-12-28 10:08:00.000000', 7, 33, 1),
                                                                                                   (90, '2026-12-28 10:11:00.000000', 3, 33, 2),
                                                                                                   (91, '2026-12-28 10:14:00.000000', 3, 33, 3),
                                                                                                   (92, '2026-12-28 10:12:00.000000', 12, 34, 1),
                                                                                                   (93, '2026-12-28 10:15:00.000000', 3, 34, 2),
                                                                                                   (94, '2026-12-28 10:18:00.000000', 3, 34, 3),
                                                                                                   (95, '2026-12-28 10:21:00.000000', 5, 34, 4),
                                                                                                   (96, '2026-12-16 01:00:00.000000', 13, 35, 1),
                                                                                                   (97, '2026-12-16 01:03:00.000000', 3, 35, 2),
                                                                                                   (98, '2026-12-16 01:06:00.000000', 3, 35, 3),
                                                                                                   (99, '2026-12-16 01:09:00.000000', 5, 35, 4),
                                                                                                   (100, '2026-12-16 01:12:00.000000', 5, 35, 5),
                                                                                                   (101, '2026-12-16 11:00:00.000000', 6, 36, 1),
                                                                                                   (102, '2026-12-16 11:03:00.000000', 6, 36, 6),
                                                                                                   (103, '2026-12-28 10:24:00.000000', 6, 37, 1),
                                                                                                   (104, '2026-12-28 10:28:00.000000', 7, 38, 1),
                                                                                                   (105, '2026-12-28 10:31:00.000000', 2, 38, 2),
                                                                                                   (106, '2026-12-28 10:32:00.000000', 17, 39, 1),
                                                                                                   (107, '2026-12-28 10:35:00.000000', 2, 39, 2),
                                                                                                   (108, '2026-12-28 10:38:00.000000', 2, 39, 3),
                                                                                                   (109, '2026-12-28 10:36:00.000000', 8, 40, 1),
                                                                                                   (110, '2026-12-28 10:39:00.000000', 2, 40, 2),
                                                                                                   (111, '2026-12-28 10:42:00.000000', 2, 40, 3),
                                                                                                   (112, '2026-12-28 10:45:00.000000', 4, 40, 4),
                                                                                                   (113, '2026-12-18 13:00:00.000000', 6, 41, 1),
                                                                                                   (114, '2026-12-18 13:03:00.000000', 2, 41, 2),
                                                                                                   (115, '2026-12-18 13:06:00.000000', 2, 41, 3),
                                                                                                   (116, '2026-12-18 13:09:00.000000', 4, 41, 4),
                                                                                                   (117, '2026-12-18 13:12:00.000000', 4, 41, 5),
                                                                                                   (118, '2026-12-18 23:00:00.000000', 6, 42, 1),
                                                                                                   (119, '2026-12-18 23:03:00.000000', 6, 42, 6),
                                                                                                   (120, '2026-12-28 10:48:00.000000', 7, 43, 1),
                                                                                                   (121, '2026-12-28 10:52:00.000000', 12, 44, 1),
                                                                                                   (122, '2026-12-28 10:55:00.000000', 3, 44, 2),
                                                                                                   (123, '2026-12-28 10:56:00.000000', 13, 45, 1),
                                                                                                   (124, '2026-12-28 10:59:00.000000', 3, 45, 2),
                                                                                                   (125, '2026-12-28 11:02:00.000000', 3, 45, 3),
                                                                                                   (126, '2026-12-28 11:00:00.000000', 6, 46, 1),
                                                                                                   (127, '2026-12-28 11:03:00.000000', 3, 46, 2),
                                                                                                   (128, '2026-12-28 11:06:00.000000', 3, 46, 3),
                                                                                                   (129, '2026-12-28 11:09:00.000000', 5, 46, 4),
                                                                                                   (130, '2026-12-21 01:00:00.000000', 6, 47, 1),
                                                                                                   (131, '2026-12-21 01:03:00.000000', 3, 47, 2),
                                                                                                   (132, '2026-12-21 01:06:00.000000', 3, 47, 3),
                                                                                                   (133, '2026-12-21 01:09:00.000000', 5, 47, 4),
                                                                                                   (134, '2026-12-21 01:12:00.000000', 5, 47, 5),
                                                                                                   (135, '2026-12-21 11:00:00.000000', 7, 48, 1),
                                                                                                   (136, '2026-12-21 11:03:00.000000', 7, 48, 6),
                                                                                                   (137, '2026-12-28 11:12:00.000000', 17, 49, 1),
                                                                                                   (138, '2026-12-28 11:16:00.000000', NULL, 50, 1),
                                                                                                   (139, '2026-12-28 11:19:00.000000', 2, 50, 2),
                                                                                                   (140, '2026-12-28 11:20:00.000000', 6, 51, 1),
                                                                                                   (141, '2026-12-28 11:23:00.000000', 2, 51, 2),
                                                                                                   (142, '2026-12-28 11:26:00.000000', 2, 51, 3),
                                                                                                   (143, '2026-12-28 11:24:00.000000', 6, 52, 1),
                                                                                                   (144, '2026-12-28 11:27:00.000000', 2, 52, 2),
                                                                                                   (145, '2026-12-28 11:30:00.000000', 2, 52, 3),
                                                                                                   (146, '2026-12-28 11:33:00.000000', 4, 52, 4),
                                                                                                   (147, '2026-12-23 13:00:00.000000', 7, 53, 1),
                                                                                                   (148, '2026-12-23 13:03:00.000000', 2, 53, 2),
                                                                                                   (149, '2026-12-23 13:06:00.000000', 2, 53, 3),
                                                                                                   (150, '2026-12-23 13:09:00.000000', 4, 53, 4),
                                                                                                   (151, '2026-12-23 13:12:00.000000', 4, 53, 5),
                                                                                                   (152, '2026-12-23 23:00:00.000000', 12, 54, 1),
                                                                                                   (153, '2026-12-23 23:03:00.000000', 12, 54, 6),
                                                                                                   (154, '2026-12-28 11:36:00.000000', 13, 55, 1),
                                                                                                   (155, '2026-12-28 11:40:00.000000', 6, 56, 1),
                                                                                                   (156, '2026-12-28 11:43:00.000000', 3, 56, 2),
                                                                                                   (157, '2026-12-28 11:44:00.000000', 6, 57, 1),
                                                                                                   (158, '2026-12-28 11:47:00.000000', 3, 57, 2),
                                                                                                   (159, '2026-12-28 11:50:00.000000', 3, 57, 3),
                                                                                                   (160, '2026-12-28 11:48:00.000000', 7, 58, 1),
                                                                                                   (161, '2026-12-28 11:51:00.000000', 3, 58, 2),
                                                                                                   (162, '2026-12-28 11:54:00.000000', 3, 58, 3),
                                                                                                   (163, '2026-12-28 11:57:00.000000', 5, 58, 4),
                                                                                                   (164, '2026-12-26 01:00:00.000000', 17, 59, 1),
                                                                                                   (165, '2026-12-26 01:03:00.000000', 3, 59, 2),
                                                                                                   (166, '2026-12-26 01:06:00.000000', 3, 59, 3),
                                                                                                   (167, '2026-12-26 01:09:00.000000', 5, 59, 4),
                                                                                                   (168, '2026-12-26 01:12:00.000000', 5, 59, 5),
                                                                                                   (169, '2026-12-26 11:00:00.000000', 8, 60, 1),
                                                                                                   (170, '2026-12-26 11:03:00.000000', 8, 60, 6);

COMMIT;