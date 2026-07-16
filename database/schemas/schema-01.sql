-- Disabilita temporaneamente i controlli sulle chiavi esterne per sicurezza durante il drop
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `category_product`;
DROP TABLE IF EXISTS `order_product`;
DROP TABLE IF EXISTS `categories`;
DROP TABLE IF EXISTS `orders`;
DROP TABLE IF EXISTS `products`;

-- Riabilita i controlli
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `products`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(150) NOT NULL,
    `slug` VARCHAR(150) NOT NULL,
    `size` VARCHAR(50) NOT NULL,
    `short_description` VARCHAR(255) NOT NULL,
    `mktg_description` TEXT NOT NULL,
    `price` DECIMAL(7, 2) NOT NULL,
    `ingredients` TEXT NOT NULL,
    `created_at` TIMESTAMP NOT NULL,
    `updated_at` TIMESTAMP NOT NULL,
    `image_main` TEXT NOT NULL,
    `image_pt01` TEXT NOT NULL
);
ALTER TABLE
    `products` ADD UNIQUE `products_slug_unique`(`slug`);
CREATE TABLE `category_product`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `category_id` BIGINT UNSIGNED NOT NULL,
    `product_id` BIGINT UNSIGNED NOT NULL
);
ALTER TABLE
    `category_product` ADD INDEX `category_product_category_id_product_id_index`(`category_id`, `product_id`);
CREATE TABLE `categories`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(100) NOT NULL,
    `slug` VARCHAR(100) NOT NULL,
    `type` VARCHAR(100) NOT NULL
);
CREATE TABLE `order_product`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `product_id` BIGINT UNSIGNED NOT NULL,
    `order_id` BIGINT UNSIGNED NOT NULL,
    `quantity` SMALLINT NOT NULL,
    `price_at_purchase` DECIMAL(7, 2) NOT NULL
);
ALTER TABLE
    `order_product` ADD INDEX `order_product_product_id_order_id_index`(`product_id`, `order_id`);
CREATE TABLE `orders`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `guest_email` VARCHAR(255) NOT NULL,
    `guest_name` VARCHAR(200) NOT NULL,
    `guest_surname` VARCHAR(200) NOT NULL,
    `phone_number` VARCHAR(20) NOT NULL,
    `address` VARCHAR(255) NOT NULL,
    `house_number` VARCHAR(15) NOT NULL,
    `postal_code` VARCHAR(12) NOT NULL,
    `city` VARCHAR(100) NOT NULL,
    `country` VARCHAR(100) NOT NULL,
    `total_amount` DECIMAL(10, 2) NOT NULL,
    `created_at` TIMESTAMP NOT NULL
);
ALTER TABLE
    `order_product` ADD CONSTRAINT `order_product_product_id_foreign` FOREIGN KEY(`product_id`) REFERENCES `products`(`id`);
ALTER TABLE
    `category_product` ADD CONSTRAINT `category_product_category_id_foreign` FOREIGN KEY(`category_id`) REFERENCES `categories`(`id`) ON DELETE CASCADE;
ALTER TABLE
    `category_product` ADD CONSTRAINT `category_product_product_id_foreign` FOREIGN KEY(`product_id`) REFERENCES `products`(`id`) ON DELETE CASCADE;
ALTER TABLE
    `order_product` ADD CONSTRAINT `order_product_order_id_foreign` FOREIGN KEY(`order_id`) REFERENCES `orders`(`id`);