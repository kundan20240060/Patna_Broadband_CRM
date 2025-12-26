-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 26, 2025 at 09:38 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crm_patnabroadband`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_fields`
--

DROP TABLE IF EXISTS `custom_fields`;
CREATE TABLE IF NOT EXISTS `custom_fields` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name_slug` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `placeholder` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `custom_field` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_option` text COLLATE utf8mb4_unicode_ci,
  `location` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT '0',
  `position` int DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_fields`
--

INSERT INTO `custom_fields` (`id`, `name`, `name_slug`, `placeholder`, `custom_field`, `type`, `type_option`, `location`, `category`, `class`, `is_required`, `position`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Name', 'name', 'Enter Name', 'text', 'input', NULL, 'creation', 'general', NULL, 1, NULL, 1, '2025-10-31 05:39:42', '2025-11-12 01:43:07', NULL),
(2, 'Contact Number', 'contact_number', 'Enter Contact Number', 'text', 'number', NULL, 'creation', 'general', NULL, 1, NULL, 1, '2025-10-31 05:40:21', '2025-10-31 05:40:21', NULL),
(3, 'Address', 'address', 'Enter Address', 'text', 'textarea', NULL, 'creation', 'general', NULL, 1, NULL, 1, '2025-10-31 05:40:58', '2025-10-31 05:40:58', NULL),
(4, 'Image', 'image', 'Upload Image', 'media', 'file', NULL, 'creation', 'general', NULL, 0, NULL, 1, '2025-10-31 05:41:31', '2025-10-31 05:41:31', NULL),
(5, 'Work Type', 'work_type', NULL, 'select', 'select', 'Type11, Type31', 'creation', 'general', NULL, 1, NULL, 1, '2025-10-31 05:42:35', '2025-10-31 06:39:19', NULL),
(6, 'Reply Needed', 'reply_needed', NULL, 'select', 'checkbox', NULL, 'creation', 'general', NULL, 0, NULL, 1, '2025-10-31 05:44:44', '2025-10-31 05:44:44', NULL),
(7, 'Income', 'income', 'What is your income', 'select', 'radio', '1Below 2 lakh, 1No Income', 'creation', 'general', NULL, 0, NULL, 1, '2025-10-31 05:45:52', '2025-10-31 06:39:56', NULL),
(8, 'Age Category', 'age_category', 'Are you 18?', 'select', 'switch', NULL, 'creation', 'general', NULL, 1, NULL, 1, '2025-10-31 05:46:35', '2025-10-31 05:47:50', NULL),
(9, 'Age', 'age', 'What is age', 'select', 'date', NULL, 'creation', 'general', NULL, 0, NULL, 1, '2025-10-31 05:51:09', '2025-10-31 05:51:09', NULL),
(10, 'Text Color', 'text_color', 'What is text color?', 'select', 'color', NULL, 'creation', 'general', NULL, 0, NULL, 1, '2025-10-31 05:53:36', '2025-10-31 05:53:36', NULL),
(11, 'Text Color', 'text_color', 'What is text color?', 'select', 'color', NULL, 'submission', 'general', NULL, 0, NULL, 1, '2025-10-31 05:53:37', '2025-10-31 05:53:37', NULL),
(12, 'Email ID', 'email_id', 'Write email id', 'link', 'email', NULL, 'creation', 'general', NULL, 1, NULL, 1, '2025-10-31 05:54:15', '2025-10-31 05:54:15', NULL),
(13, 'URL', 'url', 'Enter URL', 'link', 'url', NULL, 'creation', 'general', NULL, 0, NULL, 1, '2025-10-31 05:54:58', '2025-10-31 05:54:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `custom_field_categories`
--

DROP TABLE IF EXISTS `custom_field_categories`;
CREATE TABLE IF NOT EXISTS `custom_field_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_history` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `custom_field_categories`
--

INSERT INTO `custom_field_categories` (`id`, `name`, `color`, `color_history`, `position`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'General', '#a23939', '#a23939', 0, 1, '2025-10-25 09:45:20', '2025-10-25 10:06:32', NULL),
(2, 'Category2', '#88c926', '#88c926,#d74747,#000000', 2, 1, '2025-10-25 09:57:52', '2025-10-28 23:35:40', NULL),
(3, 'Category1', '#2ed6cb', '#2ed6cb,#d62e2e', 1, 1, '2025-10-25 09:58:02', '2025-10-28 23:35:32', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `email_links`
--

DROP TABLE IF EXISTS `email_links`;
CREATE TABLE IF NOT EXISTS `email_links` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `magic_link` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_links_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_links`
--

INSERT INTO `email_links` (`id`, `email`, `token`, `magic_link`, `status`, `created_at`, `updated_at`) VALUES
(1, 'kundan.techiesquad@gmail.com', 'Yb1A9gOYCLh6ioVPeaW1hQNeH5R9Zl', 'http://127.0.0.1:8000/m-l/Yb1A9gOYCLh6ioVPeaW1hQNeH5R9Zl', 'active', '2025-10-09 04:22:15', '2025-10-15 03:51:21');

-- --------------------------------------------------------

--
-- Table structure for table `email_otps`
--

DROP TABLE IF EXISTS `email_otps`;
CREATE TABLE IF NOT EXISTS `email_otps` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_otps_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_otps`
--

INSERT INTO `email_otps` (`id`, `email`, `otp`, `created_at`, `updated_at`) VALUES
(1, 'kundan.techiesquad@gmail.com', '356409', '2025-10-09 05:06:17', '2025-10-09 06:10:39');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_10_09_085107_create_email_links_table', 2),
(5, '2025_10_09_103224_create_email_otps_table', 3),
(6, '2025_10_14_104749_create_task_settings_table', 4),
(7, '2025_10_15_063732_create_task_statuses_table', 5),
(8, '2025_10_15_073028_create_task_priorities_table', 6),
(9, '2025_10_25_104942_create_custom_field_categories_table', 7),
(10, '2025_10_26_045237_create_custom_fields_table', 8),
(11, '2025_10_29_095214_create_tasks_table', 9),
(12, '2025_10_29_115803_create_task_custom_fields_table', 10);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('c4XFA8MaKlqumEaxyQmbKkwkruTQczJ3INhHk84u', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiTWs4TWg4Z0FmdjlkcmEwTDk1dGJ1R1Y2a0tlckFhb2plR3ZReUtUcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyLXRhc2siO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTM6InNlc3Npb25fdG9rZW4iO3M6NjA6IjNSd2Y0aEQ5VGhpNm1QcGlJNFpWaUU5U2hnclU4b2Q5NTFTSllielAzY0Mwb0EyY2dVeW42ODZxSEFMNCI7fQ==', 1764140350),
('xUU5yQluTEbTKCpMmxN5dj6vbPiKKqDRMnKhJsdk', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZ0NyVHFrb0VKTDBUZmVPSnZiaUdHVnBMTHhkZmtDTjFIcHZzTm5BYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyLXRhc2siO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTM6InNlc3Npb25fdG9rZW4iO3M6NjA6IlNtVWZOemg2R2hSdTJWeVdUQ2xDNGFiTUxLbTVSWmtMNXZPOUM3MDQydG56TmVKd3JSZG1IV2NsRzdwYSI7fQ==', 1763978243);

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
CREATE TABLE IF NOT EXISTS `tasks` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `assign_to` int DEFAULT NULL,
  `task_type` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `badge` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `custom_fields` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `assign_to`, `task_type`, `priority`, `badge`, `label`, `custom_fields`, `created_at`, `updated_at`, `deleted_at`) VALUES
(13, NULL, 'General', 'HIGH', 'DOING', 'Billable', NULL, '2025-11-12 05:09:01', '2025-11-12 05:09:01', NULL),
(14, NULL, 'Site Visit', 'LOW', 'DONE', 'Free', NULL, '2025-11-12 05:27:02', '2025-11-12 05:27:02', NULL),
(15, NULL, 'Site Visit', 'MEDIUM', 'COMPLETE', 'Billable', NULL, '2025-11-12 05:38:29', '2025-11-12 05:38:29', NULL),
(16, NULL, 'Site Visit', 'LOW', 'TO DO', 'Billable', NULL, '2025-11-12 06:32:48', '2025-11-12 06:32:48', NULL),
(17, NULL, 'Site Visit', 'HIGH', 'DOING', 'Billable', NULL, '2025-11-12 06:51:14', '2025-11-12 06:51:14', NULL),
(18, NULL, 'Site Visit', 'LOW', 'HOLD', 'Billable', NULL, '2025-11-12 07:16:39', '2025-11-12 07:16:39', NULL),
(19, NULL, 'Site Visit', 'MEDIUM', 'DONE', 'Billable', NULL, '2025-11-12 07:17:19', '2025-11-12 07:17:19', NULL),
(20, NULL, 'Site Visit', 'NO PRIORITY', 'DONE', 'Billable', NULL, '2025-11-12 07:17:36', '2025-11-12 07:17:36', NULL),
(21, NULL, 'Site Visit', 'MEDIUM', 'HOLD', 'Billable', NULL, '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(22, NULL, 'Installation', 'HIGH', 'TO DO', 'Special', NULL, '2025-11-12 23:45:11', '2025-11-12 23:45:11', NULL),
(23, 1, 'Site Visit', 'HIGH', 'DOING', 'Billable', NULL, '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `task_custom_fields`
--

DROP TABLE IF EXISTS `task_custom_fields`;
CREATE TABLE IF NOT EXISTS `task_custom_fields` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `task_id` bigint UNSIGNED NOT NULL,
  `field_id` int DEFAULT NULL,
  `field_key` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `field_value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `task_custom_fields_task_id_foreign` (`task_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_custom_fields`
--

INSERT INTO `task_custom_fields` (`id`, `task_id`, `field_id`, `field_key`, `field_value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 21, 1, 'custom_field_name', 'kundan', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(2, 21, 2, 'custom_field_contact_number', '654654654656', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(3, 21, 3, 'custom_field_address', 'fgfg dfgfdg dfgfdg', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(4, 21, 4, 'custom_field_image', 'C:\\fakepath\\pic4.jpg', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(5, 21, 5, 'custom_field_work_type', 'Type11', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(6, 21, 6, 'custom_field_reply_needed', '1', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(7, 21, 7, 'custom_field_income_0', '1Below 2 lakh', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(8, 21, 7, 'custom_field_income_1', '1No Income', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(9, 21, 8, 'custom_field_age_category', '1', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(10, 21, 9, 'custom_field_age', '2025-11-06', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(11, 21, 10, 'custom_field_text_color', '#42cd6b', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(12, 21, 12, 'custom_field_email_id', 'kundan123@gmail.com', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(13, 21, 13, 'custom_field_url', 'www.www.ssss', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(14, 21, 11, 'custom_field_text_color', '#cdf04c', '2025-11-12 07:28:27', '2025-11-12 07:28:27', NULL),
(15, 22, 1, 'custom_field_name', 'Mohan', '2025-11-12 23:45:11', '2025-11-12 23:45:11', NULL),
(16, 22, 2, 'custom_field_contact_number', '9898989898', '2025-11-12 23:45:11', '2025-11-12 23:45:11', NULL),
(17, 22, 3, 'custom_field_address', 'PPatna', '2025-11-12 23:45:11', '2025-11-12 23:45:11', NULL),
(18, 22, 4, 'custom_field_image', 'C:\\fakepath\\pic5.jpg', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(19, 22, 5, 'custom_field_work_type', 'Type31', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(20, 22, 6, 'custom_field_reply_needed', '0', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(21, 22, 7, 'custom_field_income_0', '1Below 2 lakh', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(22, 22, 7, 'custom_field_income_1', '1No Income', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(23, 22, 8, 'custom_field_age_category', '1', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(24, 22, 9, 'custom_field_age', '2025-11-05', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(25, 22, 10, 'custom_field_text_color', '#643f3f', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(26, 22, 12, 'custom_field_email_id', 'kundan123@gmail.com', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(27, 22, 13, 'custom_field_url', 'www.www.ssss', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(28, 22, 11, 'custom_field_text_color', '#8c2b2b', '2025-11-12 23:45:12', '2025-11-12 23:45:12', NULL),
(29, 23, 1, 'custom_field_name', 'mohan', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(30, 23, 2, 'custom_field_contact_number', '4554545', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(31, 23, 3, 'custom_field_address', 'gfgfgfgfgfg', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(32, 23, 4, 'custom_field_image', 'C:\\fakepath\\10.jpg', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(33, 23, 5, 'custom_field_work_type', 'Type11', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(34, 23, 6, 'custom_field_reply_needed', '1', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(35, 23, 7, 'custom_field_income_0', '1Below 2 lakh', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(36, 23, 7, 'custom_field_income_1', '1No Income', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(37, 23, 8, 'custom_field_age_category', '1', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(38, 23, 9, 'custom_field_age', '2025-11-04', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(39, 23, 10, 'custom_field_text_color', '#000000', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(40, 23, 12, 'custom_field_email_id', 'kundan123@gmail.com', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(41, 23, 13, 'custom_field_url', 'cxvcxvcxvxcvxcvcx', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL),
(42, 23, 11, 'custom_field_text_color', '#ba1717', '2025-11-21 06:37:18', '2025-11-21 06:37:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `task_labels`
--

DROP TABLE IF EXISTS `task_labels`;
CREATE TABLE IF NOT EXISTS `task_labels` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_history` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_labels`
--

INSERT INTO `task_labels` (`id`, `name`, `position`, `color`, `color_history`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Medium', 1, '#ea6161', NULL, 1, '2025-10-14 06:29:03', '2025-10-25 10:03:48', NULL),
(2, 'General', 2, '#a23ad9', NULL, 1, '2025-10-14 06:51:37', '2025-10-25 10:03:48', NULL),
(3, 'Easy', 0, '#38571a', NULL, 1, '2025-10-14 06:52:27', '2025-10-25 10:03:48', NULL),
(4, 'Free', 1, '#3cadd3', '#3cadd3,#51aa4b,', 1, '2025-10-15 01:03:44', '2025-10-25 09:58:42', NULL),
(7, 'Urgent', NULL, '#2c907c', '#2c907c', 1, '2025-10-25 09:44:26', '2025-10-28 23:35:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `task_priorities`
--

DROP TABLE IF EXISTS `task_priorities`;
CREATE TABLE IF NOT EXISTS `task_priorities` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_history` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_priorities`
--

INSERT INTO `task_priorities` (`id`, `name`, `color`, `color_history`, `position`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Low', '#000000', NULL, 0, 1, '2025-10-15 02:19:32', '2025-10-22 19:30:15', NULL),
(2, 'High', '#ff0000', NULL, 2, 1, '2025-10-15 02:19:42', '2025-10-22 19:30:15', NULL),
(3, 'Medium', '#20cf6c', NULL, 1, 1, '2025-10-15 02:20:27', '2025-10-22 19:30:15', NULL),
(4, 'Pro Level', '#7b3cc8', NULL, 3, 1, '2025-10-15 19:35:58', '2025-10-22 19:30:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `task_statuses`
--

DROP TABLE IF EXISTS `task_statuses`;
CREATE TABLE IF NOT EXISTS `task_statuses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_history` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_statuses`
--

INSERT INTO `task_statuses` (`id`, `name`, `color`, `color_history`, `position`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'To Do', '#d53f3f', '#d53f3f,', 0, 1, '2025-10-15 01:27:37', '2025-10-22 19:30:15', NULL),
(2, 'Doing', '#23af5f', NULL, 3, 1, '2025-10-15 01:28:17', '2025-10-22 19:30:15', NULL),
(3, 'Not Done', '#b02907', NULL, 2, 1, '2025-10-15 03:36:06', '2025-10-22 19:30:15', NULL),
(4, 'Done', '#14d266', '#14d266,', 1, 1, '2025-10-15 19:34:51', '2025-10-22 19:30:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `plain_password` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lock_password` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `session_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `type`, `email`, `email_verified_at`, `password`, `plain_password`, `lock_password`, `remember_token`, `session_token`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Kundan', 'admin', 'kundan.techiesquad@gmail.com', NULL, '$2y$12$R8x9xd7u9Zwc2Ww6F8eR8uqNTy0OE9fTQICwS8w5isV0wPqEZOR9G', '12345678', '1234', 'MeH9Z05UbfGNB2lhorpnEW4FMuDPKeDF91u4vnKJUtETSrWXUvkK6uQgXj0H', '3Rwf4hD9Thi6mPpiI4ZViE9ShgrU8od951SJYbzP3cC0oA2cgUyn686qHAL4', 1, '2025-10-09 07:24:29', '2025-11-26 01:10:24', NULL),
(2, 'Super Admin', 'admin', 'admin@techiesquad.in', NULL, '$2y$12$R8x9xd7u9Zwc2Ww6F8eR8uqNTy0OE9fTQICwS8w5isV0wPqEZOR9G', '12345678', '1234', 'xwKItcSE4y8WPd6xZ7QlsqLbAzUwUCDQLC21XEVhZXGehTQAIJ5UW501VNXe', 'hrmCgBAcAu7fldMtsiupKr5JlwJ9k16n773oaupW8D3Wnij2t1KFcRIjrR1u', 1, '2025-10-09 07:24:29', '2025-10-22 13:02:46', NULL),
(3, 'Aman', 'user', 'aman123@gmail.com', NULL, '', NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(4, 'Shyam', 'user', 'shyam@gmail.com', NULL, '', NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `task_custom_fields`
--
ALTER TABLE `task_custom_fields`
  ADD CONSTRAINT `task_custom_fields_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
