-- ════════════════════════════════════════════════════════════════════════
--  DevKarimi — نسخه Import داخل phpMyAdmin (وقتی دیتابیس را قبلاً ساخته‌ای)
--  ▸ داخل phpMyAdmin دیتابیس h453042_DevKarimi را انتخاب کن
--  ▸ تب Import → این فایل را بده → Go
--  (این نسخه خط CREATE DATABASE و USE ندارد که بعضی هاست‌ها اجازه‌اش را نمی‌دهند)
-- ════════════════════════════════════════════════════════════════════════

SET NAMES utf8mb4;

-- ──────────────────────────── جدول کاربران ────────────────────────────
-- رمز عبور هرگز به‌صورت خام ذخیره نمی‌شود؛ فقط هش امن (password_hash)
CREATE TABLE IF NOT EXISTS `users` (
  `id`         INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  `name`       VARCHAR(100)     NOT NULL,
  `email`      VARCHAR(190)     NOT NULL,
  `pass_hash`  VARCHAR(255)     NOT NULL,
  `role`       ENUM('user','admin') NOT NULL DEFAULT 'user',
  `created_at` DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────── جدول پیام‌های فرم تماس ───────────────────────
CREATE TABLE IF NOT EXISTS `messages` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED     NULL,
  `name`       VARCHAR(100)     NOT NULL,
  `email`      VARCHAR(190)     NOT NULL,
  `subject`    VARCHAR(190)     NOT NULL DEFAULT '',
  `message`    TEXT             NOT NULL,
  `is_read`    TINYINT(1)       NOT NULL DEFAULT 0,
  `created_at` DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_messages_email` (`email`),
  KEY `idx_messages_user`  (`user_id`),
  CONSTRAINT `fk_messages_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────── جدول نمونه‌کارها ────────────────────────
-- نمونه‌کارهایی که مدیر از پنل سایت با عکس اضافه می‌کند
CREATE TABLE IF NOT EXISTS `works` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`      VARCHAR(120) NOT NULL,
  `descr`      VARCHAR(1000) NOT NULL,
  `tags`       VARCHAR(200) NOT NULL DEFAULT '',
  `cat`        VARCHAR(10)  NOT NULL DEFAULT 'web',
  `img`        VARCHAR(255) NOT NULL DEFAULT '',
  `cat`        VARCHAR(20)  NOT NULL DEFAULT 'lua',
  `pay`        VARCHAR(20)  NOT NULL DEFAULT 'order',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────── جدول سفارش‌های فروشگاه ────────────────────────
CREATE TABLE IF NOT EXISTS `orders` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` INT UNSIGNED NULL,
  `title`      VARCHAR(120) NOT NULL,
  `price`      VARCHAR(60)  NOT NULL DEFAULT '',
  `user_id`    INT UNSIGNED NULL,
  `user_name`  VARCHAR(100) NOT NULL DEFAULT '',
  `status`     VARCHAR(20)  NOT NULL DEFAULT 'new',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────── پیام‌های چت هر سفارش ────────────────────────
CREATE TABLE IF NOT EXISTS `order_msgs` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id`   INT UNSIGNED NOT NULL,
  `sender`     VARCHAR(10)  NOT NULL DEFAULT 'buyer',
  `text`       VARCHAR(600) NOT NULL,
  `read_admin` TINYINT(1)   NOT NULL DEFAULT 0,
  `read_user`  TINYINT(1)   NOT NULL DEFAULT 0,
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_ordermsgs_order` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────── جدول نظرات کاربران ────────────────────────
-- نظراتی که بازدیدکننده‌ها ثبت می‌کنند؛ بعد از تایید مدیر نمایش داده می‌شوند
CREATE TABLE IF NOT EXISTS `reviews` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED NULL,
  `name`       VARCHAR(100) NOT NULL,
  `email`      VARCHAR(190) NOT NULL DEFAULT '',
  `rating`     TINYINT      NOT NULL DEFAULT 5,
  `text`       VARCHAR(600) NOT NULL,
  `approved`   TINYINT(1)   NOT NULL DEFAULT 0,
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_reviews_approved` (`approved`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ──────────────────────── جدول محصولات فروشگاه ────────────────────────
CREATE TABLE IF NOT EXISTS `products` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`      VARCHAR(120) NOT NULL,
  `descr`      VARCHAR(1000) NOT NULL,
  `price`      VARCHAR(60)  NOT NULL DEFAULT '',
  `img`        VARCHAR(255) NOT NULL DEFAULT '',
  `created_at` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- تمام! باید پنج جدول users و messages و works و reviews ساخته شوند.
