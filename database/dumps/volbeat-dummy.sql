-- Volbeat: database kosong + data dummy (kategori Girl/Men, ukuran 37-44, 4 produk sepatu).
-- Aman diimpor ke database baru ATAU yang sebelumnya gagal setengah jalan: tabel dengan nama ini dihapus lalu dibuat ulang.
-- Tidak ada akun, password, pesanan, atau data analytics di dalamnya.
SET NAMES utf8mb4;
DROP TABLE IF EXISTS `order_status_logs`;
DROP TABLE IF EXISTS `order_items`;
DROP TABLE IF EXISTS `cart_items`;
DROP TABLE IF EXISTS `product_sizes`;
DROP TABLE IF EXISTS `product_images`;
DROP TABLE IF EXISTS `orders`;
DROP TABLE IF EXISTS `collection_images`;
DROP TABLE IF EXISTS `blog_gallery`;
DROP TABLE IF EXISTS `products`;
DROP TABLE IF EXISTS `carts`;
DROP TABLE IF EXISTS `campaign_claims`;
DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `sizes`;
DROP TABLE IF EXISTS `settings`;
DROP TABLE IF EXISTS `schema_migrations`;
DROP TABLE IF EXISTS `promo_codes`;
DROP TABLE IF EXISTS `newsletter_subscribers`;
DROP TABLE IF EXISTS `migrations`;
DROP TABLE IF EXISTS `lookbook_year_titles`;
DROP TABLE IF EXISTS `lookbook_photos`;
DROP TABLE IF EXISTS `kasera_webhook_events`;
DROP TABLE IF EXISTS `home_media`;
DROP TABLE IF EXISTS `hero_slides`;
DROP TABLE IF EXISTS `email_unsubscribes`;
DROP TABLE IF EXISTS `custom_payments`;
DROP TABLE IF EXISTS `collections`;
DROP TABLE IF EXISTS `categories`;
DROP TABLE IF EXISTS `campaigns`;
DROP TABLE IF EXISTS `blogs`;
DROP TABLE IF EXISTS `analytics_events`;
DROP TABLE IF EXISTS `admin_settings`;
CREATE TABLE `admin_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `analytics_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `visitor_id` char(16) NOT NULL,
  `event` varchar(20) NOT NULL,
  `label` varchar(150) NOT NULL DEFAULT '',
  `product_id` int(10) unsigned DEFAULT NULL,
  `country_code` char(2) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `idx_event_time` (`event`,`created_at`),
  KEY `idx_visitor` (`visitor_id`,`event`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `blogs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `author` varchar(255) DEFAULT NULL,
  `main_image` varchar(255) DEFAULT NULL,
  `content` text NOT NULL,
  `extra_text` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
CREATE TABLE `campaigns` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `min_subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `product_ids` varchar(100) NOT NULL DEFAULT '',
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `usage_limit` int(10) unsigned DEFAULT NULL,
  `used_count` int(10) unsigned NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `has_size` tinyint(1) DEFAULT 0,
  `nav_section` tinyint(1) NOT NULL DEFAULT 0,
  `show_in_bar` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_categories_parent` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `collections` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `slug` varchar(100) NOT NULL,
  `label` varchar(255) NOT NULL,
  `year` year(4) NOT NULL,
  `season` enum('Spring','Summer','Autumn','Winter','Fall') NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_collections_slug` (`slug`),
  KEY `idx_collections_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `custom_payments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reference` varchar(32) NOT NULL,
  `title` varchar(190) NOT NULL,
  `amount_usd` decimal(12,2) NOT NULL,
  `source_amount` decimal(14,2) NOT NULL,
  `source_currency` char(3) NOT NULL DEFAULT 'USD',
  `exchange_rate` decimal(18,6) NOT NULL DEFAULT 1.000000,
  `status` enum('pending','paid','failed') NOT NULL DEFAULT 'pending',
  `paypal_order_id` varchar(64) DEFAULT NULL,
  `paypal_capture_id` varchar(64) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `payer_name` varchar(150) DEFAULT NULL,
  `payer_email` varchar(150) DEFAULT NULL,
  `payer_phone` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `shipping_method` varchar(10) NOT NULL DEFAULT 'dhl',
  `amount_idr` bigint(20) DEFAULT NULL,
  `payment_provider` varchar(30) DEFAULT NULL,
  `kasera_payment_request_id` varchar(64) DEFAULT NULL,
  `kasera_checkout_url` varchar(500) DEFAULT NULL,
  `link_sent_at` datetime DEFAULT NULL,
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_cp_reference` (`reference`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `email_unsubscribes` (
  `email` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `hero_slides` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(150) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `button_text` varchar(50) DEFAULT NULL,
  `button_link` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `image_mobile` varchar(500) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `home_media` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `media` varchar(500) NOT NULL,
  `placement` varchar(10) NOT NULL DEFAULT 'top',
  `title` varchar(150) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `link` varchar(500) DEFAULT NULL,
  `width` smallint(5) unsigned DEFAULT NULL,
  `height` smallint(5) unsigned DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_placement_sort` (`placement`,`is_active`,`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `kasera_webhook_events` (
  `event_id` varchar(64) NOT NULL,
  `received_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
CREATE TABLE `lookbook_photos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `year` smallint(5) unsigned NOT NULL,
  `photo_path` varchar(255) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_year_active` (`year`,`is_active`),
  KEY `idx_sort` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `lookbook_year_titles` (
  `year` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `newsletter_subscribers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(190) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_newsletter_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `promo_codes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(32) NOT NULL,
  `description` varchar(190) DEFAULT NULL,
  `type` enum('percent','fixed','free_shipping') NOT NULL,
  `value` decimal(10,2) NOT NULL DEFAULT 0.00,
  `max_discount` decimal(10,2) DEFAULT NULL,
  `min_subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `usage_limit` int(10) unsigned DEFAULT NULL,
  `used_count` int(10) unsigned NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_promo_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `schema_migrations` (
  `name` varchar(190) NOT NULL,
  `applied_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(100) NOT NULL DEFAULT 'BRAND',
  `meta_title` varchar(255) NOT NULL DEFAULT 'Lookbook',
  `meta_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `sizes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin') NOT NULL DEFAULT 'customer',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `campaign_claims` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `campaign_id` int(10) unsigned NOT NULL,
  `code` varchar(32) NOT NULL,
  `order_id` int(10) unsigned NOT NULL,
  `order_number` varchar(64) NOT NULL,
  `product_size_id` int(10) unsigned NOT NULL,
  `gift_label` varchar(190) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_campaign_code` (`code`),
  KEY `idx_campaign` (`campaign_id`),
  KEY `idx_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `carts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `guest_token` varchar(64) DEFAULT NULL,
  `status` enum('active','checked_out','abandoned') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_active_cart_user` (`user_id`,`status`),
  UNIQUE KEY `unique_active_cart_guest` (`guest_token`,`status`),
  CONSTRAINT `fk_carts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `products` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `price_idr` decimal(12,2) NOT NULL DEFAULT 0.00,
  `price_usd` decimal(10,2) NOT NULL DEFAULT 0.00,
  `price_myr` decimal(12,2) NOT NULL DEFAULT 0.00,
  `price_sgd` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_percent` decimal(5,2) DEFAULT NULL,
  `discount_start_at` datetime DEFAULT NULL,
  `discount_end_at` datetime DEFAULT NULL,
  `is_discount_active` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `composition` text DEFAULT NULL,
  `care` text DEFAULT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `size_chart_image` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_new` tinyint(1) NOT NULL DEFAULT 0,
  `weight_gram` int(11) NOT NULL DEFAULT 1000,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `fk_products_category` (`category_id`),
  CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `blog_gallery` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `blog_id` int(11) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_id` (`blog_id`),
  CONSTRAINT `blog_gallery_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
CREATE TABLE `collection_images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `collection_id` int(11) NOT NULL,
  `url` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `is_hero` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_images_collection` (`collection_id`),
  KEY `idx_images_sort` (`sort_order`),
  CONSTRAINT `collection_images_ibfk_1` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
CREATE TABLE `orders` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `customer_type` enum('guest','member') NOT NULL DEFAULT 'guest',
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `country_code` varchar(10) NOT NULL,
  `country_name` varchar(100) NOT NULL,
  `address_line_1` varchar(255) NOT NULL,
  `address_line_2` varchar(255) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) DEFAULT NULL,
  `postal_code` varchar(30) NOT NULL,
  `courier_code` varchar(50) DEFAULT NULL,
  `courier_service` varchar(100) DEFAULT NULL,
  `currency` varchar(10) NOT NULL DEFAULT 'USD',
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `shipping_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `promo_code` varchar(32) DEFAULT NULL,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_provider` varchar(50) DEFAULT NULL,
  `kasera_payment_request_id` varchar(64) DEFAULT NULL,
  `kasera_checkout_url` varchar(2048) DEFAULT NULL,
  `payment_reference` varchar(100) DEFAULT NULL,
  `payment_proof_path` varchar(255) DEFAULT NULL,
  `payment_verified_at` datetime DEFAULT NULL,
  `payment_verified_by` int(11) DEFAULT NULL,
  `payment_reject_reason` text DEFAULT NULL,
  `invoice_path` varchar(255) DEFAULT NULL,
  `payment_status` varchar(30) NOT NULL DEFAULT 'pending',
  `fulfillment_status` enum('pending','processing','shipped','completed','cancelled') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `kasera_payment_method` varchar(40) DEFAULT NULL,
  `kasera_payment_data` mediumtext DEFAULT NULL,
  `payer_name` varchar(150) DEFAULT NULL,
  `payer_email` varchar(150) DEFAULT NULL,
  `payer_phone` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `fk_orders_user` (`user_id`),
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `product_images` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `color_name` varchar(60) NOT NULL DEFAULT '',
  `sort_order` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_product_images_product_id` (`product_id`),
  KEY `idx_product_images_sort_order` (`sort_order`),
  CONSTRAINT `fk_product_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `product_sizes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL,
  `size_id` int(10) unsigned NOT NULL,
  `color_name` varchar(60) NOT NULL DEFAULT '',
  `color_hex` varchar(7) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_product_variant` (`product_id`,`size_id`,`color_name`),
  KEY `fk_product_sizes_size` (`size_id`),
  CONSTRAINT `fk_product_sizes_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_product_sizes_size` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `cart_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `cart_id` int(10) unsigned NOT NULL,
  `product_id` int(10) unsigned NOT NULL,
  `product_size_id` int(10) unsigned NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `currency` varchar(10) NOT NULL DEFAULT 'USD',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_cart_product_size_currency` (`cart_id`,`product_size_id`,`currency`),
  KEY `fk_cart_items_product` (`product_id`),
  KEY `fk_cart_items_product_size` (`product_size_id`),
  CONSTRAINT `fk_cart_items_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cart_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cart_items_product_size` FOREIGN KEY (`product_size_id`) REFERENCES `product_sizes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `order_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int(10) unsigned NOT NULL,
  `product_id` int(10) unsigned NOT NULL,
  `product_size_id` int(10) unsigned DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_slug` varchar(255) NOT NULL,
  `size_name` varchar(100) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `line_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `thumbnail` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_order_items_order` (`order_id`),
  KEY `fk_order_items_product` (`product_id`),
  KEY `fk_order_items_product_size` (`product_size_id`),
  CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_product_size` FOREIGN KEY (`product_size_id`) REFERENCES `product_sizes` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `order_status_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int(10) unsigned NOT NULL,
  `status_type` varchar(50) NOT NULL,
  `status_value` varchar(50) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_order_status_logs_order` (`order_id`),
  CONSTRAINT `fk_order_status_logs_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `has_size`, `nav_section`, `show_in_bar`, `sort_order`, `created_at`) VALUES (1,NULL,'Girl','girl',1,1,0,1,'2026-12-16 06:02:37'),(2,NULL,'Men','men',1,1,0,2,'2026-12-16 06:02:37');
INSERT INTO `sizes` (`id`, `name`, `sort_order`, `created_at`) VALUES (51,'37',1,'2026-12-17 17:08:26'),(52,'38',2,'2026-12-17 17:08:26'),(53,'39',3,'2026-12-17 17:08:26'),(54,'40',4,'2026-12-17 17:08:26'),(55,'41',5,'2026-12-17 17:08:26'),(56,'42',6,'2026-12-17 17:08:26'),(57,'43',7,'2026-12-17 17:08:26'),(58,'44',8,'2026-12-17 17:08:26');
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `price_idr`, `price_usd`, `price_myr`, `price_sgd`, `discount_percent`, `discount_start_at`, `discount_end_at`, `is_discount_active`, `description`, `composition`, `care`, `thumbnail`, `size_chart_image`, `is_active`, `sort_order`, `created_at`, `updated_at`, `is_new`, `weight_gram`) VALUES (16,1,'Aura Low - Blush','aura-low-blush',1299000.00,81.00,382.00,108.00,NULL,NULL,NULL,0,'Dummy product. Low-top sneaker in soft blush.','Upper: synthetic leather. Sole: rubber.','Wipe clean with a damp cloth.','assets/images/products/aura-low-blush.jpg',NULL,1,1,'2026-12-17 17:14:57','2026-12-17 17:14:57',1,800),(17,1,'Aura Court - Sage','aura-court-sage',1499000.00,94.00,441.00,125.00,NULL,NULL,NULL,0,'Dummy product. Court sneaker in sage green.','Upper: synthetic leather. Sole: rubber.','Wipe clean with a damp cloth.','assets/images/products/aura-court-sage.jpg',NULL,1,2,'2026-12-17 17:14:57','2026-12-17 17:14:57',1,800),(18,2,'Apex Runner - Black','apex-runner-black',1399000.00,87.00,411.00,117.00,NULL,NULL,NULL,0,'Dummy product. Everyday runner in black.','Upper: mesh and synthetic. Sole: EVA.','Wipe clean with a damp cloth.','assets/images/products/apex-runner-black.jpg',NULL,1,3,'2026-12-17 17:14:57','2026-12-17 17:14:57',1,900),(19,2,'Apex Court - Bone','apex-court-bone',1599000.00,100.00,470.00,133.00,NULL,NULL,NULL,0,'Dummy product. Court sneaker in bone white.','Upper: synthetic leather. Sole: rubber.','Wipe clean with a damp cloth.','assets/images/products/apex-court-bone.jpg',NULL,1,4,'2026-12-17 17:14:57','2026-12-17 17:14:57',1,900);
INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `color_name`, `sort_order`, `created_at`) VALUES (1,16,'assets/images/products/aura-low-blush.jpg','Blush',1,'2026-12-17 17:14:57'),(2,17,'assets/images/products/aura-court-sage.jpg','Sage',1,'2026-12-17 17:14:57'),(3,18,'assets/images/products/apex-runner-black.jpg','Black',1,'2026-12-17 17:14:57'),(4,19,'assets/images/products/apex-court-bone.jpg','Bone',1,'2026-12-17 17:14:57');
INSERT INTO `product_sizes` (`id`, `product_id`, `size_id`, `color_name`, `color_hex`, `stock`, `is_active`, `created_at`, `updated_at`) VALUES (16,19,51,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(17,18,51,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(18,17,51,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(19,16,51,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(20,19,52,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(21,18,52,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(22,17,52,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(23,16,52,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(24,19,53,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(25,18,53,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(26,17,53,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(27,16,53,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(28,19,54,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(29,18,54,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(30,17,54,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(31,16,54,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(32,19,55,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(33,18,55,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(34,17,55,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(35,16,55,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(36,19,56,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(37,18,56,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(38,17,56,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(39,16,56,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(40,19,57,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(41,18,57,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(42,17,57,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(43,16,57,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(44,19,58,'Bone','#e6dfd0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(45,18,58,'Black','#26262a',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(46,17,58,'Sage','#b8cdb0',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57'),(47,16,58,'Blush','#e9bccb',6,1,'2026-12-17 17:14:57','2026-12-17 17:14:57');
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (1,'2026_12_01_000000_create_passion_schema',1),(2,'2026_12_01_000001_add_missing_legacy_columns',1),(3,'2026_12_01_000002_port_legacy_data_migrations',1),(4,'2026_12_03_000000_add_category_parent',1),(5,'2026_12_07_000000_ensure_nav_section_categories',1),(6,'2026_12_09_000000_add_category_nav_section',1),(7,'2026_12_09_000001_add_category_bar_and_rename_merch',1),(8,'2026_12_09_000002_add_custom_payment_links',1),(9,'2026_12_09_000003_add_custom_payment_notes',1),(10,'2026_12_09_000004_add_category_sort_order',1),(11,'2026_12_16_000000_move_hero_to_admin',2);
INSERT INTO `schema_migrations` (`name`, `applied_at`) VALUES ('2026-11-21-product-images-color.php','2026-12-16 06:02:37'),('2026-11-21-product-variant-colors.php','2026-12-16 06:02:37'),('2026-11-21-products-is-new.php','2026-12-16 06:02:37'),('2026-11-28-bottom-banner-pg.php','2026-12-16 06:02:37'),('2026-11-28-hide-journal.php','2026-12-16 06:02:37');
