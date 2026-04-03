-- STUDY HUB localhost SQL (single admin panel ready)
-- Import this file in phpMyAdmin

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

START TRANSACTION;

-- InfinityFree note:
-- phpMyAdmin me pehle apna existing DB (e.g. if0_xxxxxxxx_dbname) select karo,
-- phir is file ko import karo. CREATE DATABASE / USE statements intentionally removed.

-- Community members table
CREATE TABLE IF NOT EXISTS `members` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `full_name` VARCHAR(120) NOT NULL,
  `college_name` VARCHAR(180) NOT NULL,
  `gender` VARCHAR(20) NOT NULL,
  `email` VARCHAR(190) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `photo_data` LONGTEXT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_members_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Optional: single admin table (for future PHP/Node backend use)
CREATE TABLE IF NOT EXISTS `admin_users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(80) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_admin_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- default admin / admin123 (bcrypt hash)
INSERT INTO `admin_users` (`username`, `password_hash`)
SELECT 'admin', '$2y$10$y4sN9Z0J3uIv38fN4GJ2oOZ9K32XuVMTf1Wb9QqC1rN3oJXkzD3fW'
WHERE NOT EXISTS (
  SELECT 1 FROM `admin_users` WHERE `username` = 'admin'
);

COMMIT;
