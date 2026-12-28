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