SET NAMES utf8mb4;
SET time_zone = '+00:00';
START TRANSACTION;

INSERT INTO `roles` (`id`, `name`, `slug`) VALUES
                                               (1, 'Zákazník', 'customer'),
                                               (2, 'Kuchár', 'cook'),
                                               (3, 'Kuriér', 'courier'),
                                               (4, 'Administrátor', 'admin');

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

INSERT INTO `users` (`id`, `created_at`, `updated_at`, `deleted_at`, `email`, `name`, `password`, `surname`, `telephone`, `role_id`, `user_states_id`) VALUES
                                                                                                                                                           (1, '2026-10-01 10:00:00.000000', '2026-10-01 10:00:00.000000', NULL, 'zakaznik1@pizzeria.sk', 'Martin', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Kováč', '+421901111222', 1, 1),
                                                                                                                                                           (2, '2026-10-02 11:15:00.000000', '2026-10-02 11:15:00.000000', NULL, 'zakaznik2@pizzeria.sk', 'Lucia', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Horváthová', '+421902333444', 1, 1),
                                                                                                                                                           (3, '2026-09-15 08:00:00.000000', '2026-09-15 08:00:00.000000', NULL, 'kuchar1@pizzeria.sk', 'Peter', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Novák', '+421903555666', 2, 1),
                                                                                                                                                           (4, '2026-09-15 08:05:00.000000', '2026-09-15 08:05:00.000000', NULL, 'kuchar2@pizzeria.sk', 'Tomáš', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Varga', '+421904777888', 2, 1),
                                                                                                                                                           (5, '2026-09-20 09:00:00.000000', '2026-09-20 09:00:00.000000', NULL, 'kurier1@pizzeria.sk', 'Jakub', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Tóth', '+421905999000', 3, 1),
                                                                                                                                                           (6, '2026-09-20 09:10:00.000000', '2026-09-20 09:10:00.000000', NULL, 'kurier2@pizzeria.sk', 'Marek', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Szabó', '+421906123123', 3, 1),
                                                                                                                                                           (7, '2026-09-01 07:30:00.000000', '2026-09-01 07:30:00.000000', NULL, 'admin@pizzeria.sk', 'Elena', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5L6Z1j1L9uQ1p5W6R8vK3xM9n2O6K', 'Králová', '+421907000001', 4, 1);

INSERT INTO `addresses` (`id`, `created_at`, `updated_at`, `city`, `house_number`, `street`, `zip`, `users_id`) VALUES
                                                                                                                    (1, '2026-10-01 10:05:00.000000', '2026-10-01 10:05:00.000000', 'Nitra', '14', 'Štefánikova trieda', '94901', 1),
                                                                                                                    (2, '2026-10-02 11:20:00.000000', '2026-10-02 11:20:00.000000', 'Nitra', '8/A', 'Chrenovská', '94901', 2);

INSERT INTO `ingredients` (`id`, `name`, `type`, `is_vegan`, `is_vegetarian`) VALUES
                                                                                  (1, 'Paradajkový základ', 'SAUCE', 1, 1),
                                                                                  (2, 'Smotanový základ', 'SAUCE', 0, 1),
                                                                                  (3, 'Mozzarella', 'CHEESE', 0, 1),
                                                                                  (4, 'Niva', 'CHEESE', 0, 1),
                                                                                  (5, 'Parmezán', 'CHEESE', 0, 1),
                                                                                  (6, 'Údený syr', 'CHEESE', 0, 1),
                                                                                  (7, 'Šunka', 'MEAT', 0, 0),
                                                                                  (8, 'Saláma pikant', 'MEAT', 0, 0),
                                                                                  (9, 'Slanina', 'MEAT', 0, 0),
                                                                                  (10, 'Kuracie mäso', 'MEAT', 0, 0),
                                                                                  (11, 'Šampiňóny', 'VEGETABLE', 1, 1),
                                                                                  (12, 'Kukurica', 'VEGETABLE', 1, 1),
                                                                                  (13, 'Červená cibuľa', 'VEGETABLE', 1, 1),
                                                                                  (14, 'Olivy čierne', 'VEGETABLE', 1, 1),
                                                                                  (15, 'Rukola', 'VEGETABLE', 1, 1),
                                                                                  (16, 'Ananás', 'FRUIT', 1, 1),
                                                                                  (17, 'Bazalka', 'HERB', 1, 1),
                                                                                  (18, 'Oregano', 'HERB', 1, 1);

INSERT INTO `tags` (`id`, `name`) VALUES
                                      (1, 'Klasika'),
                                      (2, 'Štipľavé'),
                                      (3, 'Vegetariánske'),
                                      (4, 'Vegánske'),
                                      (5, 'Syrové'),
                                      (6, 'Obľúbené');

INSERT INTO `pizzas` (`id`, `created_at`, `updated_at`, `deleted_at`, `html_description`, `main_description`, `slug`, `title`) VALUES
                                                                                                                                   (1, '2026-10-01 09:00:00.000000', '2026-10-01 09:00:00.000000', NULL, '<p>Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.</p>', 'Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.', 'margherita', 'Margherita'),
                                                                                                                                   (2, '2026-10-01 09:05:00.000000', '2026-10-01 09:05:00.000000', NULL, '<p>Obľúbená klasika so šťavnatou šunkou a čerstvými šampiňónmi.</p>', 'Obľúbená klasika so šťavnatou šunkou a čerstvými šampiňónmi.', 'capricciosa', 'Capricciosa'),
                                                                                                                                   (3, '2026-10-01 09:10:00.000000', '2026-10-01 09:10:00.000000', NULL, '<p>Výraznejšia pizza s pikantnou salámou, cibuľou a oreganom.</p>', 'Výraznejšia pizza s pikantnou salámou, cibuľou a oreganom.', 'diavola', 'Diavola'),
                                                                                                                                   (4, '2026-10-01 09:15:00.000000', '2026-10-01 09:15:00.000000', NULL, '<p>Kombinácia šunky a sladkého ananásu na paradajkovom základe.</p>', 'Kombinácia šunky a sladkého ananásu na paradajkovom základe.', 'hawai', 'Hawai'),
                                                                                                                                   (5, '2026-10-01 09:20:00.000000', '2026-10-01 09:20:00.000000', NULL, '<p>Bohatá syrová pizza z mozzarelly, nivy, parmezánu a údeného syra.</p>', 'Bohatá syrová pizza z mozzarelly, nivy, parmezánu a údeného syra.', 'quattro-formaggi', 'Quattro Formaggi'),
                                                                                                                                   (6, '2026-10-01 09:25:00.000000', '2026-10-01 09:25:00.000000', NULL, '<p>Jemná smotanová pizza s kuracím mäsom, kukuricou a mozzarellou.</p>', 'Jemná smotanová pizza s kuracím mäsom, kukuricou a mozzarellou.', 'pollo-panna', 'Pollo Panna'),
                                                                                                                                   (7, '2026-10-01 09:30:00.000000', '2026-10-01 09:30:00.000000', NULL, '<p>Chrumkavá slanina, červená cibuľa, niva a smotanový základ.</p>', 'Chrumkavá slanina, červená cibuľa, niva a smotanový základ.', 'sedliacka', 'Sedliacka'),
                                                                                                                                   (8, '2026-10-01 09:35:00.000000', '2026-10-01 09:35:00.000000', NULL, '<p>Zeleninová pizza so šampiňónmi, kukuricou, čiernymi olivami a rukolou.</p>', 'Zeleninová pizza so šampiňónmi, kukuricou, čiernymi olivami a rukolou.', 'vegetariana', 'Vegetariana'),
                                                                                                                                   (9, '2026-10-01 09:40:00.000000', '2026-10-01 09:40:00.000000', NULL, '<p>Rastlinná varianta bez živočíšnych produktov s paradajkami, zeleninou a bylinkami.</p>', 'Rastlinná varianta bez živočíšnych produktov s paradajkami, zeleninou a bylinkami.', 'vegan-orto', 'Vegan Orto'),
                                                                                                                                   (10, '2026-10-01 09:45:00.000000', '2026-10-01 09:45:00.000000', NULL, '<p>Šunka, slanina, pikantná saláma a kukurica pre milovníkov mäsa.</p>', 'Šunka, slanina, pikantná saláma a kukurica pre milovníkov mäsa.', 'carnivora', 'Carnivora'),
                                                                                                                                   (11, '2026-10-01 09:50:00.000000', '2026-10-01 09:50:00.000000', NULL, '<p>Smotanový základ, niva, údený syr a čerstvá rukola po upečení.</p>', 'Smotanový základ, niva, údený syr a čerstvá rukola po upečení.', 'niva-rukola', 'Niva & Rukola'),
                                                                                                                                   (12, '2026-10-01 09:55:00.000000', '2026-10-01 09:55:00.000000', NULL, '<p>Pikantná saláma, čierne olivy, červená cibuľa a čerstvá bazalka.</p>', 'Pikantná saláma, čierne olivy, červená cibuľa a čerstvá bazalka.', 'piccante-special', 'Piccante Special');

INSERT INTO `pizza_variants` (`id`, `created_at`, `updated_at`, `deleted_at`, `price`, `pizza_id`, `size_id`) VALUES
                                                                                                                  (1, '2026-10-01 09:00:00.000000', '2026-10-01 09:00:00.000000', NULL, 6.50, 1, 1),
                                                                                                                  (2, '2026-10-01 09:00:00.000000', '2026-10-01 09:00:00.000000', NULL, 7.90, 1, 2),
                                                                                                                  (3, '2026-10-01 09:00:00.000000', '2026-10-01 09:00:00.000000', NULL, 9.90, 1, 3),
                                                                                                                  (4, '2026-10-01 09:05:00.000000', '2026-10-01 09:05:00.000000', NULL, 7.50, 2, 1),
                                                                                                                  (5, '2026-10-01 09:05:00.000000', '2026-10-01 09:05:00.000000', NULL, 8.90, 2, 2),
                                                                                                                  (6, '2026-10-01 09:05:00.000000', '2026-10-01 09:05:00.000000', NULL, 10.90, 2, 3),
                                                                                                                  (7, '2026-10-01 09:10:00.000000', '2026-10-01 09:10:00.000000', NULL, 7.80, 3, 1),
                                                                                                                  (8, '2026-10-01 09:10:00.000000', '2026-10-01 09:10:00.000000', NULL, 9.20, 3, 2),
                                                                                                                  (9, '2026-10-01 09:10:00.000000', '2026-10-01 09:10:00.000000', NULL, 11.40, 3, 3),
                                                                                                                  (10, '2026-10-01 09:15:00.000000', '2026-10-01 09:15:00.000000', NULL, 7.40, 4, 1),
                                                                                                                  (11, '2026-10-01 09:15:00.000000', '2026-10-01 09:15:00.000000', NULL, 8.80, 4, 2),
                                                                                                                  (12, '2026-10-01 09:15:00.000000', '2026-10-01 09:15:00.000000', NULL, 10.80, 4, 3),
                                                                                                                  (13, '2026-10-01 09:20:00.000000', '2026-10-01 09:20:00.000000', NULL, 8.20, 5, 1),
                                                                                                                  (14, '2026-10-01 09:20:00.000000', '2026-10-01 09:20:00.000000', NULL, 9.60, 5, 2),
                                                                                                                  (15, '2026-10-01 09:20:00.000000', '2026-10-01 09:20:00.000000', NULL, 11.90, 5, 3),
                                                                                                                  (16, '2026-10-01 09:25:00.000000', '2026-10-01 09:25:00.000000', NULL, 7.90, 6, 1),
                                                                                                                  (17, '2026-10-01 09:25:00.000000', '2026-10-01 09:25:00.000000', NULL, 9.30, 6, 2),
                                                                                                                  (18, '2026-10-01 09:25:00.000000', '2026-10-01 09:25:00.000000', NULL, 11.50, 6, 3),
                                                                                                                  (19, '2026-10-01 09:30:00.000000', '2026-10-01 09:30:00.000000', NULL, 8.00, 7, 1),
                                                                                                                  (20, '2026-10-01 09:30:00.000000', '2026-10-01 09:30:00.000000', NULL, 9.50, 7, 2),
                                                                                                                  (21, '2026-10-01 09:30:00.000000', '2026-10-01 09:30:00.000000', NULL, 11.70, 7, 3),
                                                                                                                  (22, '2026-10-01 09:35:00.000000', '2026-10-01 09:35:00.000000', NULL, 7.30, 8, 1),
                                                                                                                  (23, '2026-10-01 09:35:00.000000', '2026-10-01 09:35:00.000000', NULL, 8.70, 8, 2),
                                                                                                                  (24, '2026-10-01 09:35:00.000000', '2026-10-01 09:35:00.000000', NULL, 10.60, 8, 3),
                                                                                                                  (25, '2026-10-01 09:40:00.000000', '2026-10-01 09:40:00.000000', NULL, 7.60, 9, 1),
                                                                                                                  (26, '2026-10-01 09:40:00.000000', '2026-10-01 09:40:00.000000', NULL, 9.00, 9, 2),
                                                                                                                  (27, '2026-10-01 09:40:00.000000', '2026-10-01 09:40:00.000000', NULL, 11.00, 9, 3),
                                                                                                                  (28, '2026-10-01 09:45:00.000000', '2026-10-01 09:45:00.000000', NULL, 8.50, 10, 1),
                                                                                                                  (29, '2026-10-01 09:45:00.000000', '2026-10-01 09:45:00.000000', NULL, 10.20, 10, 2),
                                                                                                                  (30, '2026-10-01 09:45:00.000000', '2026-10-01 09:45:00.000000', NULL, 12.50, 10, 3),
                                                                                                                  (31, '2026-10-01 09:50:00.000000', '2026-10-01 09:50:00.000000', NULL, 7.70, 11, 1),
                                                                                                                  (32, '2026-10-01 09:50:00.000000', '2026-10-01 09:50:00.000000', NULL, 9.10, 11, 2),
                                                                                                                  (33, '2026-10-01 09:50:00.000000', '2026-10-01 09:50:00.000000', NULL, 11.20, 11, 3),
                                                                                                                  (34, '2026-10-01 09:55:00.000000', '2026-10-01 09:55:00.000000', NULL, 7.90, 12, 1),
                                                                                                                  (35, '2026-10-01 09:55:00.000000', '2026-10-01 09:55:00.000000', NULL, 9.40, 12, 2),
                                                                                                                  (36, '2026-10-01 09:55:00.000000', '2026-10-01 09:55:00.000000', NULL, 11.60, 12, 3);

INSERT INTO `pizza_images` (`id`, `created_at`, `file_url`, `is_main`, `mime_type`, `original_name`, `size_bytes`, `sort_order`, `stored_filename`, `pizza_id`) VALUES
                                                                                                                                                                    (1, '2026-10-01 09:00:00.000000', '/uploads/pizzas/margherita.jpg', 1, 'image/jpeg', 'margherita.jpg', 148200, 1, 'margherita.jpg', 1),
                                                                                                                                                                    (2, '2026-10-01 09:05:00.000000', '/uploads/pizzas/capricciosa.jpg', 1, 'image/jpeg', 'capricciosa.jpg', 162400, 1, 'capricciosa.jpg', 2),
                                                                                                                                                                    (3, '2026-10-01 09:10:00.000000', '/uploads/pizzas/diavola.jpg', 1, 'image/jpeg', 'diavola.jpg', 155100, 1, 'diavola.jpg', 3),
                                                                                                                                                                    (4, '2026-10-01 09:15:00.000000', '/uploads/pizzas/hawai.jpg', 1, 'image/jpeg', 'hawai.jpg', 141900, 1, 'hawai.jpg', 4),
                                                                                                                                                                    (5, '2026-10-01 09:20:00.000000', '/uploads/pizzas/quattro-formaggi.jpg', 1, 'image/jpeg', 'quattro-formaggi.jpg', 170500, 1, 'quattro-formaggi.jpg', 5),
                                                                                                                                                                    (6, '2026-10-01 09:25:00.000000', '/uploads/pizzas/pollo-panna.jpg', 1, 'image/jpeg', 'pollo-panna.jpg', 159800, 1, 'pollo-panna.jpg', 6),
                                                                                                                                                                    (7, '2026-10-01 09:30:00.000000', '/uploads/pizzas/sedliacka.jpg', 1, 'image/jpeg', 'sedliacka.jpg', 164000, 1, 'sedliacka.jpg', 7),
                                                                                                                                                                    (8, '2026-10-01 09:35:00.000000', '/uploads/pizzas/vegetariana.jpg', 1, 'image/jpeg', 'vegetariana.jpg', 152300, 1, 'vegetariana.jpg', 8),
                                                                                                                                                                    (9, '2026-10-01 09:40:00.000000', '/uploads/pizzas/vegan-orto.jpg', 1, 'image/jpeg', 'vegan-orto.jpg', 149700, 1, 'vegan-orto.jpg', 9),
                                                                                                                                                                    (10, '2026-10-01 09:45:00.000000', '/uploads/pizzas/carnivora.jpg', 1, 'image/jpeg', 'carnivora.jpg', 175600, 1, 'carnivora.jpg', 10),
                                                                                                                                                                    (11, '2026-10-01 09:50:00.000000', '/uploads/pizzas/niva-rukola.jpg', 1, 'image/jpeg', 'niva-rukola.jpg', 158400, 1, 'niva-rukola.jpg', 11),
                                                                                                                                                                    (12, '2026-10-01 09:55:00.000000', '/uploads/pizzas/piccante-special.jpg', 1, 'image/jpeg', 'piccante-special.jpg', 161200, 1, 'piccante-special.jpg', 12);

INSERT INTO `pizza_ingredients` (`pizza_id`, `ingredient_id`) VALUES
                                                                  (1, 1), (1, 3), (1, 17), (1, 18),
                                                                  (2, 1), (2, 3), (2, 7), (2, 11),
                                                                  (3, 1), (3, 3), (3, 8), (3, 13), (3, 18),
                                                                  (4, 1), (4, 3), (4, 7), (4, 16),
                                                                  (5, 1), (5, 3), (5, 4), (5, 5), (5, 6),
                                                                  (6, 2), (6, 3), (6, 10), (6, 12),
                                                                  (7, 2), (7, 4), (7, 9), (7, 13),
                                                                  (8, 1), (8, 3), (8, 11), (8, 12), (8, 14), (8, 15),
                                                                  (9, 1), (9, 11), (9, 12), (9, 13), (9, 14), (9, 15), (9, 17),
                                                                  (10, 1), (10, 3), (10, 7), (10, 8), (10, 9), (10, 12),
                                                                  (11, 2), (11, 4), (11, 6), (11, 15),
                                                                  (12, 1), (12, 3), (12, 8), (12, 13), (12, 14), (12, 17);

INSERT INTO `pizza_tags` (`pizza_id`, `tag_id`) VALUES
                                                    (1, 1), (1, 3), (1, 6),
                                                    (2, 1), (2, 6),
                                                    (3, 2), (3, 6),
                                                    (4, 1),
                                                    (5, 3), (5, 5), (5, 6),
                                                    (6, 6),
                                                    (7, 1),
                                                    (8, 3),
                                                    (9, 3), (9, 4),
                                                    (10, 2), (10, 6),
                                                    (11, 3), (11, 5),
                                                    (12, 2);

INSERT INTO `carts` (`id`, `created_at`, `updated_at`, `identifier`, `user_id`) VALUES
                                                                                    (1, '2026-12-09 14:00:00.000000', '2026-12-09 14:05:00.000000', 'cart-user-1', 1),
                                                                                    (2, '2026-12-09 14:10:00.000000', '2026-12-09 14:10:00.000000', 'anon-cart-9f8e7d6c', NULL);

INSERT INTO `cart_items` (`quantity`, `cart_id`, `pizza_variant_id`) VALUES
                                                                         (2, 1, 2),
                                                                         (1, 1, 5),
                                                                         (1, 2, 8);

INSERT INTO `orders` (`id`, `created_at`, `updated_at`, `customer_email`, `customer_name`, `customer_note`, `customer_surname`, `customer_telephone`, `delivery_city`, `delivery_house_number`, `delivery_street`, `delivery_zip`, `idempotency_key`, `identifier`, `total_price`, `cook_id`, `courier_id`, `status_id`, `user_id`) VALUES
                                                                                                                                                                                                                                                                                                                                        (1, '2026-12-08 12:00:00.000000', '2026-12-08 12:45:00.000000', 'zakaznik1@pizzeria.sk', 'Martin', 'Zazvoniť na vrátnika', 'Kováč', '+421901111222', 'Nitra', '14', 'Štefánikova trieda', '94901', 'idem-ord-001', 'ORD-2026-0001', 16.80, 3, 5, 5, 1),
                                                                                                                                                                                                                                                                                                                                        (2, '2026-12-08 14:10:00.000000', '2026-12-08 14:55:00.000000', 'zakaznik2@pizzeria.sk', 'Lucia', NULL, 'Horváthová', '+421902333444', 'Nitra', '8/A', 'Chrenovská', '94901', 'idem-ord-002', 'ORD-2026-0002', 21.10, 3, 5, 5, 2),
                                                                                                                                                                                                                                                                                                                                        (3, '2026-12-09 10:15:00.000000', '2026-12-09 10:40:00.000000', 'zakaznik1@pizzeria.sk', 'Martin', 'Bez príboru', 'Kováč', '+421901111222', 'Nitra', '14', 'Štefánikova trieda', '94901', 'idem-ord-003', 'ORD-2026-0003', 11.40, 4, 6, 4, 1),
                                                                                                                                                                                                                                                                                                                                        (4, '2026-12-09 11:00:00.000000', '2026-12-09 11:20:00.000000', 'zakaznik2@pizzeria.sk', 'Lucia', NULL, 'Horváthová', '+421902333444', 'Nitra', '8/A', 'Chrenovská', '94901', 'idem-ord-004', 'ORD-2026-0004', 19.20, 3, NULL, 3, 2),
                                                                                                                                                                                                                                                                                                                                        (5, '2026-12-09 11:30:00.000000', '2026-12-09 11:35:00.000000', 'zakaznik1@pizzeria.sk', 'Martin', 'Dobre prepečený okraj', 'Kováč', '+421901111222', 'Nitra', '14', 'Štefánikova trieda', '94901', 'idem-ord-005', 'ORD-2026-0005', 10.20, 4, NULL, 2, 1),
                                                                                                                                                                                                                                                                                                                                        (6, '2026-12-09 12:00:00.000000', '2026-12-09 12:00:00.000000', 'zakaznik2@pizzeria.sk', 'Lucia', NULL, 'Horváthová', '+421902333444', 'Nitra', '8/A', 'Chrenovská', '94901', 'idem-ord-006', 'ORD-2026-0006', 8.70, NULL, NULL, 1, 2),
                                                                                                                                                                                                                                                                                                                                        (7, '2026-12-09 12:15:00.000000', '2026-12-09 12:15:00.000000', 'host@example.sk', 'Jana', 'Anonymná objednávka', 'Malá', '+421911222333', 'Nitra', '22', 'Mostná', '94901', 'idem-ord-007', 'ORD-2026-0007', 16.90, NULL, NULL, 1, NULL),
                                                                                                                                                                                                                                                                                                                                        (8, '2026-12-07 18:00:00.000000', '2026-12-07 18:05:00.000000', 'zakaznik1@pizzeria.sk', 'Martin', 'Zrušené na žiadosť zákazníka', 'Kováč', '+421901111222', 'Nitra', '14', 'Štefánikova trieda', '94901', 'idem-ord-008', 'ORD-2026-0008', 7.90, NULL, NULL, 6, 1);

INSERT INTO `order_items` (`id`, `pizza_description`, `pizza_html_description`, `pizza_title`, `quantity`, `size_diameter_cm`, `size_name`, `unit_price`, `order_id`, `pizza_variant_id`) VALUES
                                                                                                                                                                                              (1, 'Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.', '<p>Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.</p>', 'Margherita', 1, 32, 'Stredná', 7.90, 1, 2),
                                                                                                                                                                                              (2, 'Obľúbená klasika so šťavnatou šunkou a čerstvými šampiňónmi.', '<p>Obľúbená klasika so šťavnatou šunkou a čerstvými šampiňónmi.</p>', 'Capricciosa', 1, 32, 'Stredná', 8.90, 1, 5),
                                                                                                                                                                                              (3, 'Bohatá syrová pizza z mozzarelly, nivy, parmezánu a údeného syra.', '<p>Bohatá syrová pizza z mozzarelly, nivy, parmezánu a údeného syra.</p>', 'Quattro Formaggi', 1, 32, 'Stredná', 9.60, 2, 14),
                                                                                                                                                                                              (4, 'Jemná smotanová pizza s kuracím mäsom, kukuricou a mozzarellou.', '<p>Jemná smotanová pizza s kuracím mäsom, kukuricou a mozzarellou.</p>', 'Pollo Panna', 1, 42, 'Veľká', 11.50, 2, 18),
                                                                                                                                                                                              (5, 'Výraznejšia pizza s pikantnou salámou, cibuľou a oreganom.', '<p>Výraznejšia pizza s pikantnou salámou, cibuľou a oreganom.</p>', 'Diavola', 1, 42, 'Veľká', 11.40, 3, 9),
                                                                                                                                                                                              (6, 'Chrumkavá slanina, červená cibuľa, niva a smotanový základ.', '<p>Chrumkavá slanina, červená cibuľa, niva a smotanový základ.</p>', 'Sedliacka', 2, 32, 'Stredná', 9.60, 4, 20),
                                                                                                                                                                                              (7, 'Šunka, slanina, pikantná saláma a kukurica pre milovníkov mäsa.', '<p>Šunka, slanina, pikantná saláma a kukurica pre milovníkov mäsa.</p>', 'Carnivora', 1, 32, 'Stredná', 10.20, 5, 29),
                                                                                                                                                                                              (8, 'Zeleninová pizza so šampiňónmi, kukuricou, čiernymi olivami a rukolou.', '<p>Zeleninová pizza so šampiňónmi, kukuricou, čiernymi olivami a rukolou.</p>', 'Vegetariana', 1, 32, 'Stredná', 8.70, 6, 23),
                                                                                                                                                                                              (9, 'Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.', '<p>Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.</p>', 'Margherita', 1, 32, 'Stredná', 7.90, 7, 2),
                                                                                                                                                                                              (10, 'Rastlinná varianta bez živočíšnych produktov s paradajkami, zeleninou a bylinkami.', '<p>Rastlinná varianta bez živočíšnych produktov s paradajkami, zeleninou a bylinkami.</p>', 'Vegan Orto', 1, 32, 'Stredná', 9.00, 7, 26),
                                                                                                                                                                                              (11, 'Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.', '<p>Tradičná talianska pizza s paradajkovým základom, mozzarellou a čerstvou bazalkou.</p>', 'Margherita', 1, 32, 'Stredná', 7.90, 8, 2);

INSERT INTO `order_status_history` (`id`, `created_at`, `changed_by`, `order_id`, `status_id`) VALUES
                                                                                                   (1, '2026-12-08 12:00:00.000000', 1, 1, 1),
                                                                                                   (2, '2026-12-08 12:05:00.000000', 3, 1, 2),
                                                                                                   (3, '2026-12-08 12:20:00.000000', 3, 1, 3),
                                                                                                   (4, '2026-12-08 12:25:00.000000', 5, 1, 4),
                                                                                                   (5, '2026-12-08 12:45:00.000000', 5, 1, 5),
                                                                                                   (6, '2026-12-09 10:15:00.000000', 1, 3, 1),
                                                                                                   (7, '2026-12-09 10:20:00.000000', 4, 3, 2),
                                                                                                   (8, '2026-12-09 10:30:00.000000', 4, 3, 3),
                                                                                                   (9, '2026-12-09 10:40:00.000000', 6, 3, 4),
                                                                                                   (10, '2026-12-09 11:30:00.000000', 1, 5, 1),
                                                                                                   (11, '2026-12-09 11:35:00.000000', 4, 5, 2),
                                                                                                   (12, '2026-12-09 12:00:00.000000', 2, 6, 1),
                                                                                                   (13, '2026-12-09 12:15:00.000000', NULL, 7, 1),
                                                                                                   (14, '2026-12-07 18:00:00.000000', 1, 8, 1),
                                                                                                   (15, '2026-12-07 18:05:00.000000', 1, 8, 6);

COMMIT;