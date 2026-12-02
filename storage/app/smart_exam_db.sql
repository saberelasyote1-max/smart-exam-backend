-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 06:13 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smart_exam_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Computer Science', NULL, '2026-12-01 19:36:03', '2026-12-01 19:36:03'),
(2, 'Information Systems', 'IS', '2026-12-01 19:56:45', '2026-12-01 19:56:45'),
(5, 'Business', 'BIS', '2026-12-01 23:55:46', '2026-12-01 23:55:46'),
(6, 'Medicine', 'MED', '2026-12-02 01:01:30', '2026-12-02 01:07:54');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_30_211111_create_departments_table', 1),
(5, '2026_11_30_211122_create_subjects_table', 1),
(6, '2026_11_30_211135_create_questions_table', 1),
(7, '2026_11_30_211144_create_options_table', 1),
(8, '2026_11_30_211153_create_results_table', 1),
(9, '2026_11_30_211204_create_result_answers_table', 1),
(10, '2026_11_30_212109_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `text` varchar(255) NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `question_id`, `text`, `is_correct`, `created_at`, `updated_at`) VALUES
(9, 3, 'Intel 8086', 1, '2026-12-01 19:40:44', '2026-12-01 19:40:44'),
(10, 3, 'Intel 8080', 0, '2026-12-01 19:40:44', '2026-12-01 19:40:44'),
(11, 3, 'AMD 8086', 0, '2026-12-01 19:40:44', '2026-12-01 19:40:44'),
(12, 3, 'Intel 80286', 0, '2026-12-01 19:40:44', '2026-12-01 19:40:44'),
(23, 5, '20 lines (1 MB)', 1, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(24, 5, '16 lines (64 KB)', 0, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(25, 5, '24 lines (16 MB)', 0, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(26, 5, '8 lines (256 B)', 0, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(27, 6, '6 bytes', 1, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(28, 6, '4 bytes', 0, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(29, 6, '8 bytes', 0, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(30, 6, '2 bytes', 0, '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(31, 7, 'AX', 1, '2026-12-02 00:14:19', '2026-12-02 00:14:19'),
(32, 7, 'BX', 0, '2026-12-02 00:14:19', '2026-12-02 00:14:19'),
(33, 7, 'CX', 0, '2026-12-02 00:14:19', '2026-12-02 00:14:19'),
(34, 7, 'DX', 0, '2026-12-02 00:14:19', '2026-12-02 00:14:19'),
(35, 8, 'Executes decoded instructions and performs ALU operations', 0, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(36, 8, 'Fetches instructions, reads/writes memory and I/O, and maintains the instruction queue', 1, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(37, 8, 'Stores interrupt vector addresses only', 0, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(38, 8, 'Controls external DMA transfers exclusively', 0, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(39, 9, '(Segment Register × 16) + Offset', 1, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(40, 9, '(Segment Register × 4) + Offset', 0, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(41, 9, 'Segment Register + (Offset × 16)', 0, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(42, 9, 'Base Register + Index Register', 0, '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(43, 10, 'Carry Flag (CF)', 0, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(44, 10, 'Parity Flag (PF)', 0, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(45, 10, 'Overflow Flag (OF)', 1, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(46, 10, 'Sign Flag (SF)', 0, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(47, 11, 'Points to the top of the current stack within the Stack Segment (SS)', 1, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(48, 11, 'Holds the offset of the next instruction to be fetched', 0, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(49, 11, 'Stores the base address of the Extra Segment', 0, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(50, 11, 'Stores the base address of the Extra Segment', 0, '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(51, 12, 'Immediate addressing mode', 0, '2026-12-02 00:20:37', '2026-12-02 00:20:37'),
(52, 12, 'Register direct addressing mode', 0, '2026-12-02 00:20:37', '2026-12-02 00:20:37'),
(53, 12, 'Based indexed with displacement addressing mode', 1, '2026-12-02 00:20:37', '2026-12-02 00:20:37'),
(54, 12, 'Direct port addressing mode', 0, '2026-12-02 00:20:37', '2026-12-02 00:20:37'),
(55, 13, 'MOV', 1, '2026-12-02 00:24:38', '2026-12-02 00:24:38'),
(56, 13, 'XCHG', 0, '2026-12-02 00:24:38', '2026-12-02 00:24:38'),
(57, 13, 'LEA', 0, '2026-12-02 00:24:38', '2026-12-02 00:24:38'),
(58, 13, 'CMP', 0, '2026-12-02 00:24:38', '2026-12-02 00:24:38'),
(59, 14, 'Intel', 1, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(60, 14, 'AMD', 0, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(61, 14, 'IBM', 0, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(62, 14, 'Texas Instruments', 0, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(63, 15, 'Intel 80286', 1, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(64, 15, 'Intel 80386', 0, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(65, 15, 'Intel 80486', 0, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(66, 15, 'All of the above', 0, '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(67, 16, 'a) rendering pipeline', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(68, 16, 'b) renders', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(69, 16, 'c) graphics rendering', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(70, 16, 'd) not all', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(71, 17, 'a) OpenLG library', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(72, 17, 'b) OpenGL library', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(73, 17, 'c) OpenGL package', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(74, 17, 'd) OpenLG package', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(75, 18, 'a) violet memory', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(76, 18, 'b) virtual memory', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(77, 18, 'c) video memory', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(78, 18, 'd) not all', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(79, 19, 'a) operations', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(80, 19, 'b) Transformation', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(81, 19, 'c) fragmentation', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(82, 19, 'd) rasterization', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(83, 20, 'a) Game engine', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(84, 20, 'b) Photo Editor', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(85, 20, 'c) Gimp', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(86, 20, 'd) ProBuilder', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(87, 21, 'a) RCTs', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(88, 21, 'b) CRTs', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(89, 21, 'c) CTRs', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(90, 21, 'd) TCRs', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(91, 22, 'a) BGR', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(92, 22, 'b) GBR', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(93, 22, 'c) RGB', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(94, 22, 'd) not all', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(95, 23, 'a) Position', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(96, 23, 'b) Rotation', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(97, 23, 'c) Scale', 0, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(98, 23, 'd) All', 1, '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(103, 2, 'Intel 4004', 1, '2026-12-02 01:09:59', '2026-12-02 01:09:59'),
(104, 2, 'Intel 8008', 0, '2026-12-02 01:09:59', '2026-12-02 01:09:59'),
(105, 2, 'Zilog Z80', 0, '2026-12-02 01:09:59', '2026-12-02 01:09:59'),
(106, 2, 'Motorola 6800', 0, '2026-12-02 01:09:59', '2026-12-02 01:09:59');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth_token', '6b2bbbee1eba0b1c13e7d419d5d470e7d848998cc169153756b3e4a94e645b4f', '[\"*\"]', NULL, NULL, '2026-12-01 17:35:06', '2026-12-01 17:35:06'),
(2, 'App\\Models\\User', 2, 'auth_token', '7f0745db4076365deb2eedeb4b47b8906226c8946457054104fc949714a697c9', '[\"*\"]', '2026-12-01 17:52:30', NULL, '2026-12-01 17:51:09', '2026-12-01 17:52:30'),
(3, 'App\\Models\\User', 1, 'auth_token', '8022b2787307fe293ed436c7a7a48b54b6f31e2ac836828f414c9adeb120c59a', '[\"*\"]', '2026-12-01 19:05:16', NULL, '2026-12-01 18:45:37', '2026-12-01 19:05:16'),
(5, 'App\\Models\\User', 1, 'auth_token', 'e98f67b5c2234258c249331c37281521d8bb152ca9d45345c3bd734a13ed4477', '[\"*\"]', '2026-12-01 21:01:06', NULL, '2026-12-01 20:26:40', '2026-12-01 21:01:06'),
(6, 'App\\Models\\User', 3, 'auth_token', '8bd67a2bb8ce5420cbbc5ed5ffdeae34b19536dc43da84e22043dfd447aad3ff', '[\"*\"]', '2026-12-01 20:57:31', NULL, '2026-12-01 20:47:40', '2026-12-01 20:57:31'),
(7, 'App\\Models\\User', 3, 'auth_token', 'fb1fd59c7d6107feda84eccbec1d7b8c2cbfcab5df1f3d8151aa623edeaa6580', '[\"*\"]', '2026-12-01 22:47:26', NULL, '2026-12-01 22:23:42', '2026-12-01 22:47:26'),
(24, 'App\\Models\\User', 4, 'auth_token', '7ea5696210f6d936a0f91c5fdb2a83214b8039aa9831a4e21b57e4f6c2474bec', '[\"*\"]', '2026-12-02 01:18:40', NULL, '2026-12-02 01:11:13', '2026-12-02 01:18:40');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `question_text` text NOT NULL,
  `difficulty` enum('easy','medium','hard') NOT NULL DEFAULT 'medium',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `subject_id`, `question_text`, `difficulty`, `created_at`, `updated_at`) VALUES
(2, 1, 'What was the first microprocessor ever created?', 'medium', '2026-12-01 19:40:44', '2026-12-02 01:09:59'),
(3, 1, 'Which microprocessor is known as the first 16-bit microprocessor?', 'medium', '2026-12-01 19:40:44', '2026-12-01 19:40:44'),
(5, 1, 'How many address lines does the Intel 8086 have?', 'medium', '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(6, 1, 'What is the size of the instruction queue in Intel 8086?', 'hard', '2026-12-01 20:41:04', '2026-12-01 20:41:04'),
(7, 1, 'Which register in the Intel 8086 is primarily used as a loop counter by instructions such as LOOP?', 'medium', '2026-12-02 00:14:19', '2026-12-02 00:14:19'),
(8, 1, 'What is the function of the Bus Interface Unit (BIU) in the Intel 8086 architecture?', 'medium', '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(9, 1, 'How are physical memory addresses calculated in real mode on the Intel 8086?', 'medium', '2026-12-02 00:15:41', '2026-12-02 00:15:41'),
(10, 1, 'Which flag in the Intel 8086 FLAGS register is set when a signed arithmetic operation produces a result that overflows the destination operand?', 'medium', '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(11, 1, 'What is the purpose of the Stack Pointer (SP) register in the Intel 8086?  الاختيارات:', 'medium', '2026-12-02 00:19:54', '2026-12-02 00:19:54'),
(12, 1, 'Which addressing mode uses a base register (BX or BP) plus an index register (SI or DI) plus a displacement?', 'medium', '2026-12-02 00:20:37', '2026-12-02 00:20:37'),
(13, 1, 'Which instruction in the Intel 8086 exchanges the contents of two operands (register or memory)?', 'medium', '2026-12-02 00:24:38', '2026-12-02 00:24:38'),
(14, 1, '3. Which company developed the first commercially successful microprocessor?', 'medium', '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(15, 1, '4. Which microprocessor series succeeded the Intel 8086?', 'medium', '2026-12-02 00:38:45', '2026-12-02 00:38:45'),
(16, 4, '1. The _____ is the process by which images are prepared and output onto the screen.', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(17, 4, '2. _____, Defined ten types of graphics in C++', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(18, 4, '3. Graphics Processing Unit (GPU) have _____', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(19, 4, '4. The process of filling in the horizontal spans of pixels belonging to a primitive is called _____', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(20, 4, '5. Unity is_____?', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(21, 4, '6. _____ contain an array of picture elements known as pixels', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(22, 4, '7. For color displays, each pixel contains _____', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37'),
(23, 4, '8. The Transform component determines the _____', 'medium', '2026-12-02 01:04:37', '2026-12-02 01:04:37');

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `score` int(10) UNSIGNED NOT NULL,
  `total_questions` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `results`
--

INSERT INTO `results` (`id`, `student_id`, `subject_id`, `score`, `total_questions`, `created_at`, `updated_at`) VALUES
(4, 6, 1, 3, 3, '2026-12-01 23:37:41', '2026-12-01 23:37:41'),
(7, 5, 1, 1, 6, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(8, 4, 1, 1, 5, '2026-12-02 01:11:45', '2026-12-02 01:11:45');

-- --------------------------------------------------------

--
-- Table structure for table `result_answers`
--

CREATE TABLE `result_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `result_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `selected_option_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `result_answers`
--

INSERT INTO `result_answers` (`id`, `result_id`, `question_id`, `selected_option_id`, `created_at`, `updated_at`) VALUES
(10, 4, 2, NULL, '2026-12-01 23:37:41', '2026-12-01 23:37:41'),
(11, 4, 3, 9, '2026-12-01 23:37:41', '2026-12-01 23:37:41'),
(12, 4, 5, 23, '2026-12-01 23:37:41', '2026-12-01 23:37:41'),
(19, 7, 2, NULL, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(20, 7, 3, 9, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(21, 7, 12, 52, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(22, 7, 13, 56, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(23, 7, 14, 60, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(24, 7, 15, 66, '2026-12-02 00:56:24', '2026-12-02 00:56:24'),
(25, 8, 2, 103, '2026-12-02 01:11:45', '2026-12-02 01:11:45'),
(26, 8, 7, 34, '2026-12-02 01:11:45', '2026-12-02 01:11:45'),
(27, 8, 8, 38, '2026-12-02 01:11:45', '2026-12-02 01:11:45'),
(28, 8, 9, 41, '2026-12-02 01:11:45', '2026-12-02 01:11:45'),
(29, 8, 12, 54, '2026-12-02 01:11:45', '2026-12-02 01:11:45');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('E6JKN3I6rihTMitdDn5BHftSeZfsoFLwovyQQJBQ', NULL, '127.0.0.1', 'PostmanRuntime/2.18.0', 'eyJfdG9rZW4iOiJWdVpZUVZrcVRJSlp4QWN6Nmtkb3lsSDJHdmMwMUFLSkdCaGE1T0VRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796165963);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `department_id` bigint(20) UNSIGNED NOT NULL,
  `level` tinyint(3) UNSIGNED NOT NULL,
  `duration_minutes` int(10) UNSIGNED NOT NULL DEFAULT 30,
  `exam_questions_count` int(10) UNSIGNED NOT NULL DEFAULT 10,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `name`, `department_id`, `level`, `duration_minutes`, `exam_questions_count`, `created_at`, `updated_at`) VALUES
(1, 'Microprocessors', 1, 3, 30, 5, '2026-12-01 19:36:03', '2026-12-02 01:03:13'),
(4, 'Operating Systems', 1, 4, 15, 10, '2026-12-02 01:02:36', '2026-12-02 01:02:36');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','admin') NOT NULL DEFAULT 'student',
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `level` tinyint(3) UNSIGNED DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `department_id`, `level`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Saber Mohamed', 'saber@admin.com', NULL, '$2y$12$D1rn/gEvjYv95BINC4o3du01BpShNEsSZ7FXJxJaaVTrgAEaqnROO', 'admin', NULL, NULL, NULL, '2026-12-01 17:35:06', '2026-12-01 17:35:06'),
(3, 'sadek', 'sadek@exam.com', NULL, '$2y$12$x6BJ6/P36HCvj1X0MqShr.dc9Ne6AsGSlXArmkmhGUcrXIejy4HFi', 'student', 1, 3, NULL, '2026-12-01 20:25:35', '2026-12-01 20:25:35'),
(4, 'saif mohamed', 'saif@student.com', NULL, '$2y$12$338Yx6T17TXsqHahvWzO0OviEWpdGyucECVYCyYxNAMNje3Ql3Ou6', 'student', 1, 3, NULL, '2026-12-01 23:09:45', '2026-12-01 23:09:45'),
(5, 'zeyad mohamed', 'zeyad@student.com', NULL, '$2y$12$pn3tOl4sYQGszWRA904d7eDhEj5DAqBeGZm5z0MNPj4lqeDVGwU6y', 'student', 1, 3, NULL, '2026-12-01 23:25:19', '2026-12-01 23:25:19'),
(6, 'hassan khaled', 'hassan@student.com', NULL, '$2y$12$rG8T.ILzhfsl0BR8apo9C.I1cWfUBezeO9TARljRnzPNwOReoiG8u', 'student', 1, 3, NULL, '2026-12-01 23:36:52', '2026-12-01 23:36:52');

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
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `departments_name_unique` (`name`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `options_question_id_foreign` (`question_id`);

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
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `questions_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `results_student_id_subject_id_unique` (`student_id`,`subject_id`),
  ADD KEY `results_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `result_answers`
--
ALTER TABLE `result_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `result_answers_result_id_foreign` (`result_id`),
  ADD KEY `result_answers_question_id_foreign` (`question_id`),
  ADD KEY `result_answers_selected_option_id_foreign` (`selected_option_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subjects_department_id_foreign` (`department_id`);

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
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `result_answers`
--
ALTER TABLE `result_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `options`
--
ALTER TABLE `options`
  ADD CONSTRAINT `options_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `results_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `result_answers`
--
ALTER TABLE `result_answers`
  ADD CONSTRAINT `result_answers_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `result_answers_result_id_foreign` FOREIGN KEY (`result_id`) REFERENCES `results` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `result_answers_selected_option_id_foreign` FOREIGN KEY (`selected_option_id`) REFERENCES `options` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
