-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 05, 2026 at 06:35 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bango_api`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mechanics`
--

CREATE TABLE `mechanics` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` double NOT NULL DEFAULT '5',
  `reviews_count` int NOT NULL DEFAULT '0',
  `plate_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mechanics`
--

INSERT INTO `mechanics` (`id`, `name`, `phone`, `rating`, `reviews_count`, `plate_number`, `latitude`, `longitude`, `is_available`, `created_at`, `updated_at`) VALUES
(1, 'Ahmad Saputra', '+6281234567890', 4.8, 234, 'B 1234 XYZ', -7.915, 113.825, 1, '2026-04-26 11:12:09', '2026-04-26 11:12:09'),
(2, 'Budi Santoso', '+6289876543210', 4.9, 156, 'P 9999 ABC', -7.916, 113.826, 1, '2026-04-26 11:12:09', '2026-04-26 11:12:09'),
(3, 'Cak Nono', '+628111222333', 4.7, 89, 'P 1234 ZZ', -7.917, 113.827, 1, '2026-04-26 11:12:09', '2026-04-26 11:12:09'),
(4, 'Dewi Lestari', '+628444555666', 4.6, 45, 'B 5678 XYZ', -7.918, 113.828, 1, '2026-04-26 11:12:09', '2026-04-26 11:12:09');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(6, '0001_01_01_000000_create_users_table', 1),
(7, '0001_01_01_000001_create_cache_table', 1),
(8, '0001_01_01_000002_create_jobs_table', 1),
(9, '2026_04_24_084055_create_personal_access_tokens_table', 1),
(10, '2026_04_26_165626_create_orders_table', 1),
(11, '2026_04_26_180956_create_mechanics_table', 2),
(12, '2026_04_26_182255_create_reviews_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `vehicle_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `issue_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `total_cost` int NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Completed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `vehicle_type`, `issue_title`, `image`, `note`, `total_cost`, `payment_method`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Motorcycle', 'Bocor Halus', 'issues/3J6PxFEVOdDmhHD6WyPvAHYPCyytx3puqwP32qer.jpg', 'gass', 40000, 'QRIS', 'Completed', '2026-04-26 10:48:30', '2026-04-26 10:48:30'),
(2, 1, 'Motorcycle', 'Ganti Ban Dalam', 'issues/gAYLESrLhR8IAkowIpapbVswwf5DtfVz9FWWKFhv.jpg', 'gass', 65000, 'Cash', 'Completed', '2026-04-26 10:49:11', '2026-04-26 10:49:11'),
(3, 1, 'Motorcycle', 'Ban Luar Sobek', 'issues/yWgEF45FbXPv7QE0O38AMvFrHsSQJN9GyIyGXYjm.jpg', 'gass', 90000, 'Cash', 'Completed', '2026-04-26 10:49:36', '2026-04-26 10:49:36'),
(4, 1, 'Motorcycle', 'Bocor Halus', 'issues/s1Dz7vQ2f5Zb3dojMqm5KBJLoF72sscY4MQAjRrh.jpg', 'gddgh', 40000, 'Cash', 'Completed', '2026-04-26 11:17:52', '2026-04-26 11:17:52'),
(5, 1, 'Motorcycle', 'Bocor Halus', 'issues/ehX5lUh9mQoutXxokKtRUuIrzcwzHipGP2waXnTN.jpg', 'gddgh', 40000, 'QRIS', 'Completed', '2026-04-26 11:22:35', '2026-04-26 11:22:35'),
(6, 1, 'Motorcycle', 'Bocor Halus', 'issues/g3PwzMuN6wXCfOYz4ZcdZzuVjR3pem8eDD149Qil.jpg', 'gddgh', 40000, 'Cash', 'Completed', '2026-04-26 11:25:30', '2026-04-26 11:25:30'),
(7, 1, 'Motorcycle', 'Ban Luar Sobek', 'issues/ZsFruYsbfwM5lZ30ra3gnz59xI9PLRwNYfafkQ5i.jpg', 'fgg', 90000, 'QRIS', 'Completed', '2026-04-26 11:26:40', '2026-04-26 11:26:40'),
(8, 1, 'Motorcycle', 'Bocor Halus', 'issues/tRzbqJz7XIhR5cn0y5voBhoaYcV7MNvGv2B7ukrH.jpg', 'vvvv', 40000, 'E-Wallet', 'Completed', '2026-04-26 11:36:34', '2026-04-26 11:36:34'),
(9, 1, 'Motorcycle', 'Ganti Ban Dalam', 'issues/kTPt7ci01hBThbzJwinwxdgXZ9JnJljuBMCl7l2K.jpg', 'vnn', 65000, 'Cash', 'Completed', '2026-04-26 11:37:09', '2026-04-26 11:37:09'),
(10, 2, 'Motorcycle', 'Bocor Halus', 'issues/SKWQFwvdwjoSbvy948ee55FW1K8hl8N89G9Kv0EX.jpg', 'sfasdasd', 40000, 'QRIS', 'Completed', '2026-04-26 18:35:31', '2026-04-26 18:35:31'),
(11, 3, 'Motorcycle', 'Ganti Ban Dalam', 'issues/xk3ARr0Aa3vIEcG9nVa3zw2Btnhefy3MOfmxMi7R.jpg', 'bannga rusak', 65000, 'E-Wallet', 'Completed', '2026-04-26 18:55:54', '2026-04-26 18:55:54'),
(12, 3, 'Motorcycle', 'Bocor Halus', 'issues/DFm6fX2xqyodhcHeBAHJoHiDhG5BBFOEkQWXRNVk.jpg', NULL, 40000, 'E-Wallet', 'Completed', '2026-04-26 19:13:15', '2026-04-26 19:13:15'),
(13, 4, 'Motorcycle', 'Bocor Halus', 'issues/IuTGqFDBnBwM6Hj30AGt6uqEDptUqSDcfnWbLtyy.jpg', 'jhk', 40000, 'Cash', 'Completed', '2026-05-06 07:17:02', '2026-05-06 07:17:02'),
(14, 5, 'Motorcycle', 'Bocor Halus', 'issues/cTPCdZasf7MPFvYY3cue3bIyegGm8IvhCau7k218.jpg', 'heheh', 40000, 'E-Wallet', 'Completed', '2026-05-09 20:15:36', '2026-05-09 20:15:36'),
(15, 5, 'Motorcycle', 'Bocor Halus', 'issues/mDDcFRSuD7BmNm1zPUQmZIvkPmr7MkYYNJG8V83v.jpg', 'bocorrr', 40000, 'DANA', 'Completed', '2026-05-09 21:48:21', '2026-05-09 21:48:21'),
(16, 5, 'Motorcycle', 'Bocor Halus', 'issues/tWFDvoDpMf4N9JcZbkuDknwXT3TnffVrvOetZwCM.jpg', 'nnn', 40000, 'GoPay', 'Completed', '2026-05-09 21:55:03', '2026-05-09 21:55:03'),
(17, 5, 'Motorcycle', 'Bocor Halus', 'issues/HAwM7wtkEeY9TEI49PyVqq7oo7jtK8lujTQZon7U.jpg', 'gg', 40000, 'Cash', 'Completed', '2026-05-10 19:07:22', '2026-05-10 19:07:22'),
(18, 1, 'Motorcycle', 'Bocor Halus', 'issues/ZOrGAtCjohtcsXTtHQm9ITA8uId3aKZXtFGOTPam.jpg', 'ban bocor', 40000, 'Cash', 'Completed', '2026-05-11 23:18:10', '2026-05-11 23:18:10'),
(19, 5, 'Motorcycle', 'Bocor Halus', 'issues/lfsqHWYQnnx1CvXFT4QGRSLwJy2orHoQBs2TJ8bE.jpg', 'hdhhdd', 40000, 'Cash', 'Completed', '2026-05-17 08:18:47', '2026-05-17 08:18:47'),
(20, 5, 'Motor', 'Bocor Halus', 'issues/VXPOqoPAouWuczYpHlaqM2MKicH1RXxpDRObWZ9u.jpg', 'hj', 40000, 'Tunai', 'Completed', '2026-05-17 09:15:52', '2026-05-17 09:15:52'),
(21, 5, 'Motor', 'Bocor Halus', 'issues/b03jxOr5dVPlYfNJxXWXCXoM9h1x5DYGbqzQAsT8.jpg', 'bocor sobek', 40000, 'Tunai', 'Completed', '2026-05-17 09:49:19', '2026-05-17 09:49:19'),
(22, 5, 'Motor', 'Bocor Halus', 'issues/5DwySiFcuEaI0yRezO2mHHvNvQAjwIsYqByW4fEB.jpg', NULL, 40000, 'Tunai', 'Completed', '2026-05-17 09:50:22', '2026-05-17 09:50:22'),
(23, 5, 'Motor', 'Bocor Halus', 'issues/cpDBFy7xrDTrAobrk5bwOxagDkIeaGx4BcRI4rZp.jpg', NULL, 40000, 'Tunai', 'Completed', '2026-05-17 09:51:18', '2026-05-17 09:51:18'),
(24, 5, 'Mobil', 'Bocor Halus', 'issues/LvrHDHX011C4EeNXc2anzyeHGZwDzbHFeGm9dbZX.jpg', NULL, 40000, 'Tunai', 'Completed', '2026-05-17 09:52:40', '2026-05-17 09:52:40'),
(25, 5, 'Motor', 'Bocor Halus', 'issues/HTUXA7PKfIcu0mgbH8IjRQ5LtAQScthbOpz5dzZX.jpg', NULL, 40000, 'Tunai', 'Completed', '2026-05-17 09:53:35', '2026-05-17 09:53:35'),
(26, 5, 'Motor', 'Ganti Ban Dalam', 'issues/20eHkX76RDoDqZRWMPgPvuCZkuHlmWiLf1lbjIjj.jpg', 'bbb', 65000, 'Tunai', 'Completed', '2026-05-17 10:03:20', '2026-05-17 10:03:20'),
(27, 5, 'Mobil', 'Bocor Halus', 'issues/LYNhrEKwwCxiRGg150xl20MfJLbQgj3rRyE1WnHW.jpg', NULL, 40000, 'BCA', 'Completed', '2026-05-17 10:09:36', '2026-05-17 10:09:36'),
(28, 7, 'Motor', 'Bocor Halus', 'issues/HQPthg73LHCSyr6geoqfg2x5lFhqV1YArh2O5a0a.jpg', 'ban bocor', 40000, 'Tunai', 'Completed', '2026-05-17 17:27:17', '2026-05-17 17:27:17'),
(29, 7, 'Motor', 'Ban Luar Sobek', 'issues/KGB3wXJwwGaxWiLPL0p3QmWowr4zRqvj9zatL97S.jpg', 'gg', 90000, 'Tunai', 'Completed', '2026-05-17 20:09:56', '2026-05-17 20:09:56'),
(30, 7, 'Motor', 'Bocor Halus', 'issues/Vu3FxX4llXNehA3jfxSXYhyrUbVFZayxQ2jPHjjf.jpg', 'ok', 40000, 'Tunai', 'Completed', '2026-05-17 20:48:32', '2026-05-17 20:48:32'),
(31, 7, 'Motor', 'Bocor Halus', 'issues/JYBJLVggvJPeeUt0xJIPkFpHQbP5XQAt9MeXJA03.jpg', NULL, 40000, 'LinkAja', 'Completed', '2026-05-17 20:55:27', '2026-05-17 20:55:27'),
(32, 7, 'Motor', 'Bocor Halus', 'issues/PudM9uSSkvsMVzEeCCw8O6exjhJuk1jd5bCwgov2.jpg', 'ggs', 40000, 'DANA', 'Pending', '2026-05-28 07:02:21', '2026-05-28 07:02:21'),
(33, 7, 'Mobil', 'Bocor Halus', NULL, NULL, 40000, 'OVO', 'Pending', '2026-05-28 07:11:20', '2026-05-28 07:11:20'),
(34, 7, 'Motor', 'Bocor Halus', 'issues/MMYqqMSmFwiQqNt8Q0Yli2KquOY7GWA9pWbPUDMj.jpg', NULL, 40000, 'DANA', 'Pending', '2026-05-28 07:18:43', '2026-05-28 07:18:43'),
(35, 7, 'Motor', 'Bocor Halus', 'issues/oU2nuA19INnmaGsEXzavjPKpMpByzLnz5AmPVfdY.jpg', NULL, 40000, 'DANA', 'Pending', '2026-05-28 07:21:28', '2026-05-28 07:21:28'),
(36, 7, 'Motor', 'Bocor Halus', 'issues/gmGCClZgq1WqwYmf99YcsW1FU4TNOzWdmkSIrIqr.jpg', NULL, 40000, 'DANA', 'Pending', '2026-05-28 07:30:32', '2026-05-28 07:30:32');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'bango_auth', '4ee1a05df59ec7ac3840dbb02b1c90916500394c7007f15bb441e5784f6b1244', '[\"*\"]', '2026-04-26 11:37:17', NULL, '2026-04-26 10:47:36', '2026-04-26 11:37:17'),
(2, 'App\\Models\\User', 2, 'bango_auth', 'da0c7f8ef7575f42508e861fcf6a864c0323e3f1b87080d6c6122e6792ce5d22', '[\"*\"]', '2026-04-26 18:35:46', NULL, '2026-04-26 18:34:13', '2026-04-26 18:35:46'),
(3, 'App\\Models\\User', 3, 'bango_auth', '0770e2d0a0ede7f39aaa993ac9f2f49d4e42fb32a81943d7a0d6a3a5309fb9dc', '[\"*\"]', '2026-04-26 19:16:23', NULL, '2026-04-26 18:47:40', '2026-04-26 19:16:23'),
(4, 'App\\Models\\User', 3, 'bango_auth', 'bf873580a5b167a6f4193b77ad6bd10178ed6df36c5e09faf811d72cc9ef9b4e', '[\"*\"]', '2026-04-26 19:42:44', NULL, '2026-04-26 19:41:35', '2026-04-26 19:42:44'),
(5, 'App\\Models\\User', 4, 'bango_auth', '84d5739299a564de25fb0f4d2f1bbf1264d09ca429334fcf1b8bde7a07590d56', '[\"*\"]', '2026-05-06 07:17:29', NULL, '2026-05-06 07:03:21', '2026-05-06 07:17:29'),
(6, 'App\\Models\\User', 4, 'bango_auth', '8026b1b114e456f75f923926cb52b1f0cd778678342263dc2687a19ca20f12c5', '[\"*\"]', '2026-05-06 08:11:10', NULL, '2026-05-06 08:10:24', '2026-05-06 08:11:10'),
(7, 'App\\Models\\User', 4, 'bango_auth', '47b85fdec83b5d73b04e4a8fc9d49febfabf169795fc0445dda1fb27c3516d32', '[\"*\"]', '2026-05-06 08:20:40', NULL, '2026-05-06 08:20:07', '2026-05-06 08:20:40'),
(8, 'App\\Models\\User', 4, 'bango_auth', '0c31d2f47ed1f4451c9249fc30c805ceb14cc7cceeef5b464ba5edff884e2ae6', '[\"*\"]', '2026-05-06 08:34:01', NULL, '2026-05-06 08:33:30', '2026-05-06 08:34:01'),
(9, 'App\\Models\\User', 4, 'bango_auth', 'f901853e2b2aeec55c1e0f3de81e51b2782fb7fef5b9784bb8704e2277a46289', '[\"*\"]', '2026-05-06 08:48:22', NULL, '2026-05-06 08:47:51', '2026-05-06 08:48:22'),
(10, 'App\\Models\\User', 4, 'bango_auth', 'fc71915a54f52ab16e4366414ed39e374efd7cfacf1683a30dc2a090b711a1dd', '[\"*\"]', '2026-05-06 08:59:14', NULL, '2026-05-06 08:49:48', '2026-05-06 08:59:14'),
(11, 'App\\Models\\User', 5, 'bango_auth', '5c48fa74abc0fed91c2e941c5182d5d5f7333d1d02423330ac355222910d08fe', '[\"*\"]', '2026-05-09 20:15:55', NULL, '2026-05-09 20:13:30', '2026-05-09 20:15:55'),
(12, 'App\\Models\\User', 5, 'bango_auth', 'fae28a53d250ac1c6bc58267d9e64ffdd80e6ea88973517551f2cd6b5ce5e0a0', '[\"*\"]', '2026-05-09 20:34:35', NULL, '2026-05-09 20:32:03', '2026-05-09 20:34:35'),
(13, 'App\\Models\\User', 5, 'bango_auth', '400e902234c9fb77e210d032b131c3fac5b96e16b92146fee5e54cb4c5bb8bef', '[\"*\"]', '2026-05-09 20:42:26', NULL, '2026-05-09 20:40:52', '2026-05-09 20:42:26'),
(14, 'App\\Models\\User', 5, 'bango_auth', 'fde6402fde2a571c2860488897c30aa58c570bf113f6de52b63293c14c946b82', '[\"*\"]', '2026-05-09 20:56:33', NULL, '2026-05-09 20:56:02', '2026-05-09 20:56:33'),
(15, 'App\\Models\\User', 5, 'bango_auth', 'bc8cde2568556bee04bb73499104cba22ec2ea77cba0fc4699463112b4557ea0', '[\"*\"]', NULL, NULL, '2026-05-09 21:02:14', '2026-05-09 21:02:14'),
(16, 'App\\Models\\User', 5, 'bango_auth', '84ba9252749afc5de81174ff378d4efc8199fe4a2f4f21bd36137c1508af52a5', '[\"*\"]', '2026-05-09 21:14:45', NULL, '2026-05-09 21:13:46', '2026-05-09 21:14:45'),
(17, 'App\\Models\\User', 5, 'bango_auth', '65779e70cb9f3422130f06a0093bb36e47c0693b8693dc8dd76428698d80bbfa', '[\"*\"]', '2026-05-09 21:21:42', NULL, '2026-05-09 21:21:39', '2026-05-09 21:21:42'),
(18, 'App\\Models\\User', 5, 'bango_auth', 'c69ee3741bb98690afb22542ff509c0650fc3cb9a24e7922c2eff50d91432dcc', '[\"*\"]', '2026-05-09 21:29:03', NULL, '2026-05-09 21:28:34', '2026-05-09 21:29:03'),
(19, 'App\\Models\\User', 5, 'bango_auth', '6db63282ecbbb2955d8090f154cde5a7b45597eb0d2b3a206b43a1e20e4422bc', '[\"*\"]', '2026-05-09 21:33:46', NULL, '2026-05-09 21:33:05', '2026-05-09 21:33:46'),
(20, 'App\\Models\\User', 5, 'bango_auth', '9f128086132ca2d4384fd8c5dc72bca7199ae232f03009ec5101202e32b9a822', '[\"*\"]', '2026-05-09 21:48:54', NULL, '2026-05-09 21:46:11', '2026-05-09 21:48:54'),
(21, 'App\\Models\\User', 5, 'bango_auth', '3e27034ce633ff16ca0fd97f17cd1920db1891084363ac2de1df6a1d85f82a15', '[\"*\"]', '2026-05-09 21:55:46', NULL, '2026-05-09 21:53:41', '2026-05-09 21:55:46'),
(22, 'App\\Models\\User', 5, 'bango_auth', '548e86586c7a1556dd58b9138cd5cf0663164fcc91d2c67c453c03dc0972619d', '[\"*\"]', '2026-05-09 21:59:22', NULL, '2026-05-09 21:58:34', '2026-05-09 21:59:22'),
(23, 'App\\Models\\User', 5, 'bango_auth', 'a3431eaf5ea3c536785af4a1b9a9687ddda7d311f4aa9f1bff5b9e28fa729086', '[\"*\"]', '2026-05-10 18:57:46', NULL, '2026-05-10 18:57:36', '2026-05-10 18:57:46'),
(24, 'App\\Models\\User', 5, 'bango_auth', 'f8033b4756d2f1e53c7d364c65b11f99cbbf7b9a68903488fb2ff8dabce23362', '[\"*\"]', '2026-05-10 19:00:09', NULL, '2026-05-10 18:59:21', '2026-05-10 19:00:09'),
(25, 'App\\Models\\User', 5, 'bango_auth', 'eaa18a59cdd16b199f7bb15ee8e2971d4953cf3d058b22a396b07e303f1fc7f6', '[\"*\"]', '2026-05-10 19:07:49', NULL, '2026-05-10 19:01:53', '2026-05-10 19:07:49'),
(26, 'App\\Models\\User', 6, 'bango_auth', '49bec59ad8c65ba2d319d649db082245112d56505df43ab5bbecbd4622b6838b', '[\"*\"]', '2026-05-11 22:28:23', NULL, '2026-05-11 22:28:15', '2026-05-11 22:28:23'),
(27, 'App\\Models\\User', 1, 'bango_auth', '35bda54aab2a5ae71996885a835a62805aa3a36b42824cf05bc50e1682c85a29', '[\"*\"]', '2026-05-11 22:59:34', NULL, '2026-05-11 22:59:29', '2026-05-11 22:59:34'),
(28, 'App\\Models\\User', 1, 'bango_auth', '0a55b09eebfb905847b9b49626d33f0a53da6f8bcf24954730c1e7eba110e0d3', '[\"*\"]', '2026-05-11 23:12:34', NULL, '2026-05-11 23:12:30', '2026-05-11 23:12:34'),
(29, 'App\\Models\\User', 1, 'bango_auth', 'e9ae63ed9123a95210962bce34f2af909e3f8a63540c459fcf58dc0d1c6e80bd', '[\"*\"]', '2026-05-11 23:18:22', NULL, '2026-05-11 23:16:46', '2026-05-11 23:18:22'),
(30, 'App\\Models\\User', 5, 'bango_auth', '559b1d4ddf706c9df0e064aa5e31c014c8b9f6d6ade1ba12885adce16b4d393f', '[\"*\"]', '2026-05-17 08:18:54', NULL, '2026-05-17 08:16:20', '2026-05-17 08:18:54'),
(31, 'App\\Models\\User', 5, 'bango_auth', '490bb871f52d6d91d08dd313440336408275a0c109b11c0bf48d8911067c03ee', '[\"*\"]', '2026-05-17 08:24:12', NULL, '2026-05-17 08:23:37', '2026-05-17 08:24:12'),
(32, 'App\\Models\\User', 5, 'bango_auth', 'c161c5929a5d2c2492a464fea398b29958fccb90747f69aea36e8d4b3b97982f', '[\"*\"]', '2026-05-17 08:36:03', NULL, '2026-05-17 08:32:54', '2026-05-17 08:36:03'),
(33, 'App\\Models\\User', 5, 'bango_auth', 'db1ef4ab3b0280229246794d5f904d20a284e8cd2ccd9ee0abe359d834bbdf78', '[\"*\"]', '2026-05-17 08:46:54', NULL, '2026-05-17 08:45:48', '2026-05-17 08:46:54'),
(34, 'App\\Models\\User', 5, 'bango_auth', '77278ab4643ae8389c29d3b515dea97e26a8685707a95b672f1906e831b50b25', '[\"*\"]', '2026-05-17 09:42:03', NULL, '2026-05-17 08:57:27', '2026-05-17 09:42:03'),
(35, 'App\\Models\\User', 5, 'bango_auth', '4291832ba797d185b9ae6a0495ca1be52cf69bba86310fb567779dde129e455f', '[\"*\"]', '2026-05-17 10:03:28', NULL, '2026-05-17 09:44:24', '2026-05-17 10:03:28'),
(36, 'App\\Models\\User', 5, 'bango_auth', '47892b8456ad49e35680d5262e4b09ede5d688b20d0a40e8b2ecae555f1097eb', '[\"*\"]', '2026-05-17 10:10:16', NULL, '2026-05-17 10:08:55', '2026-05-17 10:10:16'),
(37, 'App\\Models\\User', 7, 'bango_auth', '4ddde820e647760eee036f6ee462b350241b0bfeecfbdc15c2eb448cd567e7fe', '[\"*\"]', '2026-05-17 17:27:32', NULL, '2026-05-17 17:24:38', '2026-05-17 17:27:32'),
(38, 'App\\Models\\User', 7, 'bango_auth', 'c23341d82e57f1be9ffbd244e9da6ba1aabb9d79412a9b883f2d4da95e4e2ac4', '[\"*\"]', '2026-05-17 17:54:34', NULL, '2026-05-17 17:54:31', '2026-05-17 17:54:34'),
(39, 'App\\Models\\User', 7, 'bango_auth', '38d961e4f0d580e10058260dc1737e7996c4b465d06492e7a265db1daecc5b99', '[\"*\"]', '2026-05-17 20:55:37', NULL, '2026-05-17 20:03:20', '2026-05-17 20:55:37'),
(40, 'App\\Models\\User', 7, 'bango_auth', '283f2bb27c1b2d050e194e3086a8be53615a87b8fed98cf42de774b5fa0f9c2c', '[\"*\"]', '2026-05-28 07:11:20', NULL, '2026-05-28 07:00:43', '2026-05-28 07:11:20'),
(41, 'App\\Models\\User', 7, 'bango_auth', '1301e9f2a5c08d3079ea38b29b20460bfd3f73eb4f053dc103a342b085ad8ac5', '[\"*\"]', '2026-05-28 07:18:43', NULL, '2026-05-28 07:17:56', '2026-05-28 07:18:43'),
(42, 'App\\Models\\User', 7, 'bango_auth', 'f4356651ff48614958d4bbfae32474d2a86e88667fcc08a6f1548c291a22fdcd', '[\"*\"]', '2026-05-28 07:21:28', NULL, '2026-05-28 07:20:12', '2026-05-28 07:21:28'),
(43, 'App\\Models\\User', 7, 'bango_auth', 'ec59ef699d0f15fbb9e6c1db8eb415d261226bfdc9dd113a469bf750b0bc0d88', '[\"*\"]', '2026-05-28 07:34:47', NULL, '2026-05-28 07:28:49', '2026-05-28 07:34:47'),
(44, 'App\\Models\\User', 7, 'bango_auth', '56f32557be282c145b25e8cde984206f1d1b842f1e0519a39aac023b95a27041', '[\"*\"]', '2026-06-03 19:36:54', NULL, '2026-06-03 19:36:48', '2026-06-03 19:36:54');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `mechanic_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL,
  `feedback` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `mechanic_name`, `rating`, `feedback`, `created_at`, `updated_at`) VALUES
(1, 1, 'Ahmad Saputra', 5, 'ggh', '2026-04-26 11:25:42', '2026-04-26 11:25:42'),
(2, 1, 'Ahmad Saputra', 4, 'ghhh', '2026-04-26 11:26:47', '2026-04-26 11:26:47'),
(3, 1, 'Ahmad Saputra', 3, 'kkkkkk', '2026-04-26 11:36:44', '2026-04-26 11:36:44'),
(4, 1, 'Cak Nono', 5, 'gg', '2026-04-26 11:37:17', '2026-04-26 11:37:17'),
(5, 2, 'Dewi Lestari', 4, 'gg', '2026-04-26 18:35:41', '2026-04-26 18:35:41'),
(6, 3, 'Ahmad Saputra', 5, 'Ahmad ini baikk', '2026-04-26 18:56:22', '2026-04-26 18:56:22'),
(7, 3, 'Dewi Lestari', 5, 'gg bro patsk bro', '2026-04-26 19:13:55', '2026-04-26 19:13:55'),
(8, 4, 'Cak Nono', 4, 'gg', '2026-05-06 07:17:10', '2026-05-06 07:17:10'),
(9, 5, 'Dewi Lestari', 5, 'ggg', '2026-05-09 20:15:52', '2026-05-09 20:15:52'),
(10, 5, 'Cak Nono', 4, 'hebat banget cak nono the bestt', '2026-05-09 21:48:47', '2026-05-09 21:48:47'),
(11, 5, 'Ahmad Saputra', 5, 'jjj', '2026-05-09 21:55:18', '2026-05-09 21:55:18'),
(12, 5, 'Ahmad Saputra', 5, 'gg broo', '2026-05-10 19:07:40', '2026-05-10 19:07:40'),
(13, 1, 'Budi Santoso', 4, 'gg bro', '2026-05-11 23:18:19', '2026-05-11 23:18:19'),
(14, 5, 'Dewi Lestari', 5, 'hgg', '2026-05-17 08:18:54', '2026-05-17 08:18:54'),
(15, 5, 'Cak Nono', 5, 'y', '2026-05-17 09:21:35', '2026-05-17 09:21:35'),
(16, 5, 'Ahmad Saputra', 5, 'gg brooo mantappp', '2026-05-17 09:49:48', '2026-05-17 09:49:48'),
(17, 5, 'Ahmad Saputra', 5, 'gg brooo', '2026-05-17 09:51:45', '2026-05-17 09:51:45'),
(18, 5, 'Cak Nono', 4, NULL, '2026-05-17 09:52:47', '2026-05-17 09:52:47'),
(19, 5, 'Budi Santoso', 5, NULL, '2026-05-17 09:53:39', '2026-05-17 09:53:39'),
(20, 5, 'Ahmad Saputra', 4, NULL, '2026-05-17 10:03:25', '2026-05-17 10:03:25'),
(21, 5, 'Budi Santoso', 5, NULL, '2026-05-17 10:09:40', '2026-05-17 10:09:40'),
(22, 7, 'Budi Santoso', 5, 'gg broo', '2026-05-17 17:27:24', '2026-05-17 17:27:24'),
(23, 7, 'Budi Santoso', 5, 'hh', '2026-05-17 20:10:03', '2026-05-17 20:10:03'),
(24, 7, 'Cak Nono', 5, 'gg bro', '2026-05-17 20:48:42', '2026-05-17 20:48:42'),
(25, 7, 'Budi Santoso', 4, 'u', '2026-05-17 20:55:35', '2026-05-17 20:55:35'),
(26, 7, 'Cak Nono', 5, NULL, '2026-05-28 07:34:41', '2026-05-28 07:34:41');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('saGlkDC4Pu5jGIkPxXh1PJxGneyay7cxG2l24uUr', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVBJcllqWFJPUTJBT3FLU256TWJ1SHl4QlBBT2hyYUJyQ3BCbEpweiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1780542062);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'yased', 'yased@gmail.com', NULL, '$2y$12$slNXMOrfglhRZQ0/L8sCnewH20zr9x0RQpG6dOuwC1GfS73WNbfKy', NULL, '2026-04-26 10:47:36', '2026-04-26 10:47:36'),
(2, 'yazid', 'yazid@gmail.com', NULL, '$2y$12$sut.9oDttMPJbP4BUmFgfOVJ8GI5FfoFrQtZ6tbkGdTKGxrBsB8Z.', NULL, '2026-04-26 18:34:12', '2026-04-26 18:34:12'),
(3, 'eka yuniar', 'yuniar@gmail.com', NULL, '$2y$12$xOIIazJIoN8E1MGjMz/sQ.K1fwLEgm9EV9ddrJBETD4ijA.sMpChq', NULL, '2026-04-26 18:47:40', '2026-04-26 18:47:40'),
(4, 'irpan', 'irpan@gmail.com', NULL, '$2y$12$14lxz62G6mEOHcaOzg5dE.S82eeysMKjfwRp/Etnycre1j5CoG54i', NULL, '2026-05-06 07:03:20', '2026-05-06 07:03:20'),
(5, 'yased', 'yased18@gmail.com', NULL, '$2y$12$/IKLlR3imMIfXVjeZ5kede/U8jOHpGqYdKVGDcZPoUdNEdx5HaMFm', NULL, '2026-05-09 20:13:29', '2026-05-09 20:13:29'),
(6, 'irfan', 'irpannn@gmail.com', NULL, '$2y$12$vuMf5dR5E.Wot4nygbJD2.lZWPDRQZRsKNT2PoVkpXa9CeSIOvbNu', NULL, '2026-05-11 22:28:14', '2026-05-11 22:28:14'),
(7, 'Ahmad Irfan', 'irfan1@gmail.com', NULL, '$2y$12$3tHiG.uAmAxalFy/qTKliu8pXmOSLInEXyF2Lr1yuWD7cYuGXK0LK', NULL, '2026-05-17 17:24:37', '2026-05-17 17:24:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mechanics`
--
ALTER TABLE `mechanics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mechanics`
--
ALTER TABLE `mechanics`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
