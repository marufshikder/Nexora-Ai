-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 02:19 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nexora_ai`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_courses`
--

CREATE TABLE `academic_courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `google_course_id` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `section` varchar(255) DEFAULT NULL,
  `description_heading` varchar(255) DEFAULT NULL,
  `room` varchar(255) DEFAULT NULL,
  `alternate_link` varchar(255) DEFAULT NULL,
  `source` varchar(255) NOT NULL DEFAULT 'manual',
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `academic_courses`
--

INSERT INTO `academic_courses` (`id`, `user_id`, `google_course_id`, `name`, `section`, `description_heading`, `room`, `alternate_link`, `source`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, NULL, 'nub', '9b', NULL, NULL, 'https://classroom.google.com/c/ODg2NzM4NTQxOTUx', 'manual', 'active', '2026-11-29 23:26:12', '2026-11-29 23:26:12', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ai_action_proposals`
--

CREATE TABLE `ai_action_proposals` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `ai_conversation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `module` varchar(255) NOT NULL,
  `action_type` varchar(255) NOT NULL,
  `parameters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`parameters`)),
  `preview_summary` text NOT NULL,
  `requires_confirmation` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `execution_result` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`execution_result`)),
  `executed_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ai_conversations`
--

CREATE TABLE `ai_conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL DEFAULT 'New Conversation',
  `module` varchar(255) NOT NULL DEFAULT 'general',
  `context_type` varchar(255) DEFAULT NULL,
  `context_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ai_conversations`
--

INSERT INTO `ai_conversations` (`id`, `user_id`, `title`, `module`, `context_type`, `context_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'sample', 'academic', 'App\\Models\\UploadedDocument', 2, '2026-11-29 07:20:36', '2026-12-01 06:27:43');

-- --------------------------------------------------------

--
-- Table structure for table `ai_messages`
--

CREATE TABLE `ai_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ai_conversation_id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `language` varchar(255) NOT NULL DEFAULT 'en',
  `tone` varchar(255) NOT NULL DEFAULT 'professional',
  `citations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`citations`)),
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `prompt_tokens` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `completion_tokens` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ai_messages`
--

INSERT INTO `ai_messages` (`id`, `ai_conversation_id`, `role`, `content`, `language`, `tone`, `citations`, `metadata`, `prompt_tokens`, `completion_tokens`, `created_at`, `updated_at`) VALUES
(1, 1, 'user', 'read the pdf', 'en', 'professional', NULL, NULL, 0, 0, '2026-12-01 06:27:43', '2026-12-01 06:27:43'),
(2, 1, 'assistant', 'Hello Nexora Super Admin. \n\nRegarding your request to read the PDF, I have accessed your currently focused document:\n\n* **Title:** sample [Document Source]\n* **File Name:** `Omar_Faruk_Computer_Architecture_Presentation.pptx.pdf` [Document Source]\n* **File Type:** PDF [Document Source]\n\n**Document Overview:**\n* **Content Excerpt:** The document currently contains title and presentation metadata relating to \"Omar_Faruk_Computer_Architecture_Presentation\" [Document Source]. Beyond the metadata container, the text payload is currently empty or minimal due to the raw data boundary [Document Source].\n\n**AI Recommendations:**\n* If you need specific analysis, summaries, or Q&A regarding the contents of this Computer Architecture presentation, please let me know if you would like to upload or paste additional sections of the text. \n\n*One Intelligence. Every Possibility.*', 'en', 'professional', '[{\"type\":\"document\",\"source\":\"sample\"}]', '{\"provider\":\"Google Gemini (gemini-3.5-flash-lite)\",\"proposal_id\":null}', 377, 189, '2026-12-01 06:27:43', '2026-12-01 06:27:43');

-- --------------------------------------------------------

--
-- Table structure for table `ai_study_materials`
--

CREATE TABLE `ai_study_materials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_document_id` bigint(20) UNSIGNED DEFAULT NULL,
  `academic_course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `material_type` varchar(255) NOT NULL,
  `language` varchar(10) NOT NULL DEFAULT 'en',
  `difficulty_level` varchar(20) NOT NULL DEFAULT 'medium',
  `content` longtext NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ai_usage_logs`
--

CREATE TABLE `ai_usage_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `feature` varchar(255) NOT NULL,
  `model` varchar(255) NOT NULL DEFAULT 'gpt-4o-mini',
  `prompt_tokens` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `completion_tokens` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `total_tokens` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'success',
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ai_usage_logs`
--

INSERT INTO `ai_usage_logs` (`id`, `user_id`, `feature`, `model`, `prompt_tokens`, `completion_tokens`, `total_tokens`, `status`, `error_message`, `created_at`) VALUES
(1, 1, 'unified_copilot', 'gemini-3.5-flash-lite', 265, 314, 579, 'success', NULL, '2026-11-24 05:44:28'),
(2, 1, 'unified_copilot', 'gemini-3.5-flash-lite', 377, 189, 566, 'success', NULL, '2026-12-01 12:27:43');

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `academic_course_id` bigint(20) UNSIGNED NOT NULL,
  `google_assignment_id` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` timestamp NULL DEFAULT NULL,
  `max_points` decimal(8,2) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `alternate_link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `auditable_type` varchar(255) DEFAULT NULL,
  `auditable_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `auditable_type`, `auditable_id`, `ip_address`, `user_agent`, `old_values`, `new_values`, `description`, `created_at`) VALUES
(1, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-19 00:46:01'),
(2, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-24 00:29:38'),
(3, 1, 'academic.document_uploaded', 'App\\Models\\UploadedDocument', 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', NULL, NULL, 'Uploaded document \'sample\' (1.44 MB)', '2026-11-24 00:34:17'),
(4, 5, 'auth.register', 'App\\Models\\User', 5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'New user registered with email: maruf1200@gmail.com', '2026-11-25 01:45:13'),
(5, 5, 'onboarding.completed', 'App\\Models\\User', 5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User completed 6-step onboarding wizard and selected business mode.', '2026-11-25 01:46:39'),
(6, 5, 'auth.logout', 'App\\Models\\User', 5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged out', '2026-11-25 01:46:58'),
(7, 6, 'auth.register', 'App\\Models\\User', 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'New user registered with email: maruf120@gmail.com', '2026-11-25 01:50:35'),
(8, 6, 'onboarding.completed', 'App\\Models\\User', 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User completed 6-step onboarding wizard and selected academic mode.', '2026-11-25 01:51:18'),
(9, 6, 'auth.logout', 'App\\Models\\User', 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged out', '2026-11-25 01:51:32'),
(10, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-25 01:52:23'),
(11, 1, 'auth.logout', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged out', '2026-11-25 01:53:33'),
(12, 6, 'auth.login', 'App\\Models\\User', 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-25 01:54:35'),
(13, 6, 'auth.logout', 'App\\Models\\User', 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged out', '2026-11-25 01:54:50'),
(14, 5, 'auth.login', 'App\\Models\\User', 5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-25 01:55:24'),
(15, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-27 11:24:35'),
(16, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-29 07:10:05'),
(17, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-11-29 23:22:12'),
(18, 1, 'business.integration_credentials_updated', 'App\\Models\\IntegrationCredential', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'Updated encrypted credentials for website', '2026-11-29 23:24:21'),
(19, 1, 'academic.course_created', 'App\\Models\\AcademicCourse', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'Created academic course: nub', '2026-11-29 23:26:12'),
(20, 1, 'auth.login', 'App\\Models\\User', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, 'User logged into NEXORA AI from IP: ::1', '2026-12-01 06:25:00');

-- --------------------------------------------------------

--
-- Table structure for table `automations`
--

CREATE TABLE `automations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `module` varchar(255) NOT NULL,
  `trigger_type` varchar(255) NOT NULL DEFAULT 'schedule',
  `action_type` varchar(255) NOT NULL,
  `schedule_interval` varchar(255) NOT NULL DEFAULT 'daily',
  `condition_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`condition_payload`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_run_at` timestamp NULL DEFAULT NULL,
  `next_run_at` timestamp NULL DEFAULT NULL,
  `last_status` varchar(255) NOT NULL DEFAULT 'idle',
  `last_error` text DEFAULT NULL,
  `consecutive_failures` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `max_retries` int(10) UNSIGNED NOT NULL DEFAULT 3,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `automation_logs`
--

CREATE TABLE `automation_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `automation_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL,
  `summary` text NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `error_message` text DEFAULT NULL,
  `execution_duration_ms` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('nexora-ai-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1796128110),
('nexora-ai-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1796128110;', 1796128110),
('nexora-ai-cache-424f74a6a7ed4d4ed4761507ebcd209a6ef0937b', 'i:1;', 1796127959),
('nexora-ai-cache-424f74a6a7ed4d4ed4761507ebcd209a6ef0937b:timer', 'i:1796127959;', 1796127959);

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
-- Table structure for table `classroom_announcements`
--

CREATE TABLE `classroom_announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `academic_course_id` bigint(20) UNSIGNED NOT NULL,
  `google_announcement_id` varchar(255) DEFAULT NULL,
  `text` text NOT NULL,
  `author_name` varchar(255) DEFAULT NULL,
  `alternate_link` varchar(255) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `class_routines`
--

CREATE TABLE `class_routines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `academic_course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `course_name` varchar(255) NOT NULL,
  `day_of_week` varchar(20) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room` varchar(255) DEFAULT NULL,
  `instructor` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `conversations`
--

CREATE TABLE `conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `channel` varchar(255) NOT NULL,
  `external_conversation_id` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'open',
  `is_ai_replies_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `conversations`
--

INSERT INTO `conversations` (`id`, `user_id`, `customer_id`, `channel`, `external_conversation_id`, `status`, `is_ai_replies_enabled`, `last_message_at`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 'whatsapp', NULL, 'open', 0, NULL, '2026-11-23 23:44:28', '2026-11-23 23:44:28');

-- --------------------------------------------------------

--
-- Table structure for table `cq_questions`
--

CREATE TABLE `cq_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ai_study_material_id` bigint(20) UNSIGNED NOT NULL,
  `stimulus_text` longtext NOT NULL,
  `question_a` text NOT NULL,
  `question_b` text NOT NULL,
  `question_c` text NOT NULL,
  `question_d` text NOT NULL,
  `answer_guide` longtext DEFAULT NULL,
  `answer_guide_bn` longtext DEFAULT NULL,
  `order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `channel` varchar(255) NOT NULL DEFAULT 'manual',
  `external_id` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `notes` text DEFAULT NULL,
  `total_spent` decimal(12,2) NOT NULL DEFAULT 0.00,
  `orders_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `name`, `email`, `phone`, `channel`, `external_id`, `address`, `city`, `status`, `tags`, `notes`, `total_spent`, `orders_count`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 3, 'Tanvir Hasan', 'tanvir@example.com', '01711111111', 'manual', NULL, NULL, NULL, 'active', NULL, NULL, 0.00, 0, '2026-11-23 23:44:28', '2026-11-23 23:44:28', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `document_extractions`
--

CREATE TABLE `document_extractions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_document_id` bigint(20) UNSIGNED NOT NULL,
  `raw_text` longtext NOT NULL,
  `clean_text` longtext DEFAULT NULL,
  `word_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `slide_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `page_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `extraction_metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`extraction_metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_extractions`
--

INSERT INTO `document_extractions` (`id`, `uploaded_document_id`, `raw_text`, `clean_text`, `word_count`, `slide_count`, `page_count`, `extraction_metadata`, `created_at`, `updated_at`) VALUES
(1, 1, 'An operating system (OS) is system software that manages computer hardware, software resources, and provides common services for computer programs. Key components include Kernel, Memory Manager, Process Scheduler, and File System.', 'An operating system (OS) is system software that manages computer hardware, software resources, and provides common services for computer programs. Key components include Kernel, Memory Manager, Process Scheduler, and File System.', 32, 0, 1, NULL, '2026-11-23 23:44:30', '2026-11-23 23:44:30');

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
-- Table structure for table `integrations`
--

CREATE TABLE `integrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `organization_id` bigint(20) UNSIGNED DEFAULT NULL,
  `provider` varchar(255) NOT NULL,
  `account_id` varchar(255) DEFAULT NULL,
  `account_name` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'disconnected',
  `scopes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`scopes`)),
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`settings`)),
  `last_synced_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `integrations`
--

INSERT INTO `integrations` (`id`, `user_id`, `organization_id`, `provider`, `account_id`, `account_name`, `status`, `scopes`, `settings`, `last_synced_at`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'website', 'web_165829d05d4e', 'Website Webhook (web_165829d05d4e)', 'connected', '[\"webhooks.read\",\"orders.ingest\",\"leads.ingest\"]', '{\"site_id\":\"web_165829d05d4e\",\"website_url\":null,\"webhook_url\":\"http:\\/\\/localhost\\/NexoraAi\\/public\\/webhooks\\/website\",\"last_connected_at\":\"2026-11-30T05:24:21+00:00\"}', '2026-11-29 23:24:33', '2026-11-29 23:24:21', '2026-11-29 23:24:33');

-- --------------------------------------------------------

--
-- Table structure for table `integration_credentials`
--

CREATE TABLE `integration_credentials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(255) NOT NULL,
  `client_id` text DEFAULT NULL,
  `client_secret` text DEFAULT NULL,
  `access_token` text DEFAULT NULL,
  `webhook_secret` text DEFAULT NULL,
  `verify_token` text DEFAULT NULL,
  `external_account_id` varchar(255) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `integration_credentials`
--

INSERT INTO `integration_credentials` (`id`, `user_id`, `provider`, `client_id`, `client_secret`, `access_token`, `webhook_secret`, `verify_token`, `external_account_id`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 1, 'website', NULL, NULL, NULL, 'eyJpdiI6IjdPVUdEV0xOMmVlbjh4WUgrVVlUQ3c9PSIsInZhbHVlIjoiQWl4c2FpRFNzUUtpWHhtR1NMSTdwSkt1QTdqcTh1eUU4VUpQREplL0x1bXUrZnVhS0NCNjBsbHJ0OXFDeUtuRm11NkJPZ01GWm43ODdnenZEdUZTQWc9PSIsIm1hYyI6ImZiOTNjN2U1YTBkZWQ3OTMwNDM0NzIwMjEwMGU0NTUwYWRlYTcxYzBmNzY5MmYxZmE4ZTI1NmI2N2E4ODNiMGQiLCJ0YWciOiIifQ==', 'eyJpdiI6Imd1Mi9GVGhuMUk4RjI2Y3RFU25Banc9PSIsInZhbHVlIjoidU03aWo5bUdsT2xhTmdhYmhQWXlHSW1LQWNyaG5iTmlGSGJKL1pCdkw3VT0iLCJtYWMiOiI4MzAyOWI5NzgwZGY5MTJiMzQ3MjA3ODg4MjNjYmMyYzc4ZTllM2RhNjhmZDJmMTU0M2Q5ZDAyMTVlNTIwMzQ1IiwidGFnIjoiIn0=', 'web_165829d05d4e', '{\"website_url\":null}', '2026-11-29 23:24:21', '2026-11-29 23:24:21');

-- --------------------------------------------------------

--
-- Table structure for table `integration_sync_logs`
--

CREATE TABLE `integration_sync_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `integration_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL,
  `records_synced` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `error_message` text DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `integration_sync_logs`
--

INSERT INTO `integration_sync_logs` (`id`, `integration_id`, `status`, `records_synced`, `error_message`, `details`, `created_at`) VALUES
(1, 1, 'success', 0, NULL, '{\"provider\":\"website\",\"webhook_events_processed\":0,\"webhook_url\":\"http:\\/\\/localhost\\/NexoraAi\\/public\\/webhooks\\/website\"}', '2026-11-29 23:24:33');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subscription_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_number` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) NOT NULL DEFAULT 'USD',
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `payment_gateway` varchar(50) NOT NULL DEFAULT 'manual',
  `transaction_id` varchar(255) DEFAULT NULL,
  `payment_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payment_details`)),
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `mcq_questions`
--

CREATE TABLE `mcq_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ai_study_material_id` bigint(20) UNSIGNED NOT NULL,
  `question_text` text NOT NULL,
  `option_a` text NOT NULL,
  `option_b` text NOT NULL,
  `option_c` text NOT NULL,
  `option_d` text NOT NULL,
  `correct_option` varchar(2) NOT NULL,
  `explanation` text DEFAULT NULL,
  `explanation_bn` text DEFAULT NULL,
  `order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) UNSIGNED NOT NULL,
  `sender_type` varchar(255) NOT NULL,
  `sender_id` bigint(20) UNSIGNED DEFAULT NULL,
  `message_text` text NOT NULL,
  `external_message_id` varchar(255) DEFAULT NULL,
  `ai_intent` varchar(255) DEFAULT NULL,
  `ai_suggested_reply` text DEFAULT NULL,
  `approval_status` varchar(255) NOT NULL DEFAULT 'not_applicable',
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `conversation_id`, `sender_type`, `sender_id`, `message_text`, `external_message_id`, `ai_intent`, `ai_suggested_reply`, `approval_status`, `metadata`, `sent_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'customer', NULL, 'Hello, what is the price of your premium plan and how can I order?', NULL, 'order_request', 'Hello Tanvir! \n\nThank you for reaching out. Regarding our premium plan, I currently don\'t have the specific pricing details in my catalog for Sarah Jenkins\' business. \n\nCould you please specify which service or product the premium plan is for? Once you let me know, I can check the details and guide you on how to place your order right away!', 'pending_approval', NULL, '2026-11-23 23:44:28', '2026-11-23 23:44:28', '2026-11-23 23:44:30');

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
(4, '2026_11_10_000001_create_roles_and_permissions_tables', 1),
(5, '2026_11_10_000002_create_organizations_and_members_tables', 1),
(6, '2026_11_10_000003_create_user_profiles_table', 1),
(7, '2026_11_10_000004_create_integrations_and_oauth_tables', 1),
(8, '2026_11_10_000005_create_academic_hub_tables', 1),
(9, '2026_11_10_000006_create_business_hub_tables', 1),
(10, '2026_11_10_000007_create_system_logs_and_subscriptions_tables', 1),
(11, '2026_11_10_000008_add_business_hub_phase4_fields', 1),
(12, '2026_11_10_000009_create_phase5_unified_ai_and_automation_tables', 1),
(13, '2026_11_10_000010_create_phase6_saas_monetization_tables', 1),
(14, '2026_11_29_124454_create_integration_credentials_table', 2),
(15, '2026_11_29_124457_add_encrypted_tokens_to_oauth_accounts_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_accounts`
--

CREATE TABLE `oauth_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(255) NOT NULL,
  `provider_user_id` varchar(255) NOT NULL,
  `token_type` varchar(255) DEFAULT NULL,
  `access_token` text NOT NULL,
  `refresh_token` text DEFAULT NULL,
  `page_tokens` text DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_accounts`
--

INSERT INTO `oauth_accounts` (`id`, `user_id`, `provider`, `provider_user_id`, `token_type`, `access_token`, `refresh_token`, `page_tokens`, `expires_at`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 1, 'website', 'web_165829d05d4e', 'HMAC-SHA256', 'eyJpdiI6IndIeW5EYzBRdWVzMDhUSWlsZGN2Wmc9PSIsInZhbHVlIjoiSUdXVll5TjVtZk0wK055cEpJN3grcWdFTnV1Ni9zYnJQZlpFTFBCQmpRaVpsK1F4Y2dyT0RiY2lvamMvQmJkTm9BTmFacU5iQmZ2ZnFndTh5Ky93Mnc9PSIsIm1hYyI6IjRhMWE4NGQ1OTY5Nzk2MDg1Yjk1M2IwYTcyMjYzOGI3YjE0OTczNjNiZDNjYTBkMDg2MGZhMDliOGNhNTVlNTciLCJ0YWciOiIifQ==', 'eyJpdiI6IkFYdk51SFJPNjVuTjBDUjBLa0hvRVE9PSIsInZhbHVlIjoiUW5MZm1sKzhlN3lLbllJbnQrSThQdEIrVG5NQWJCOEppUm4zcFJJNGQ0dz0iLCJtYWMiOiIwMmQ1MGFhNjliM2M3YzA1MTFjZjk4OGI2MDEwY2VmODM1ZDdiMjhkM2IwMjg0NjZjMjYzNjZlNDBlZDE4Y2ZhIiwidGFnIjoiIn0=', NULL, NULL, '{\"site_id\":\"web_165829d05d4e\",\"webhook_url\":\"http:\\/\\/localhost\\/NexoraAi\\/public\\/webhooks\\/website\"}', '2026-11-29 23:24:21', '2026-11-29 23:24:21');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(255) NOT NULL,
  `source_platform` varchar(255) NOT NULL DEFAULT 'manual',
  `source_reference_id` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) NOT NULL DEFAULT 'cash_on_delivery',
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipping_cost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipping_name` varchar(255) NOT NULL,
  `shipping_phone` varchar(255) NOT NULL,
  `shipping_address` text NOT NULL,
  `shipping_city` varchar(255) DEFAULT NULL,
  `customer_notes` text DEFAULT NULL,
  `internal_notes` text DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_approvals`
--

CREATE TABLE `order_approvals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `decision` varchar(255) NOT NULL,
  `reason` text DEFAULT NULL,
  `previous_status` varchar(255) NOT NULL,
  `new_status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `total_price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_status_histories`
--

CREATE TABLE `order_status_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `from_status` varchar(255) DEFAULT NULL,
  `to_status` varchar(255) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `owner_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'business',
  `settings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`settings`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_invitations`
--

CREATE TABLE `organization_invitations` (
  `id` char(36) NOT NULL,
  `organization_id` bigint(20) UNSIGNED NOT NULL,
  `invited_by` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(30) NOT NULL DEFAULT 'staff_member',
  `token` varchar(64) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_members`
--

CREATE TABLE `organization_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `organization_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'member',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` char(36) DEFAULT NULL,
  `gateway` varchar(50) NOT NULL,
  `gateway_transaction_id` varchar(255) NOT NULL,
  `idempotency_key` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) NOT NULL DEFAULT 'USD',
  `status` varchar(30) NOT NULL DEFAULT 'initiated',
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `gateway_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gateway_response`)),
  `verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `module` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `label`, `module`, `description`, `created_at`, `updated_at`) VALUES
(1, 'academic.access', 'Access Academic Hub', 'academic', 'Permission to access academic hub interface', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(2, 'academic.courses.manage', 'Manage Courses', 'academic', 'Create, edit, archive courses', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(3, 'academic.assignments.view', 'View Assignments', 'academic', 'View assignments and deadlines', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(4, 'academic.documents.upload', 'Upload Documents', 'academic', 'Upload PDF/PPT study documents', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(5, 'academic.study_assistant.use', 'Use AI Study Assistant', 'academic', 'Generate summaries, MCQs, CQs, notes', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(6, 'academic.study_planner.manage', 'Manage Study Planner', 'academic', 'Manage routines, tasks, deadlines', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(7, 'academic.classroom.sync', 'Sync Google Classroom', 'academic', 'Connect and sync Google Classroom data', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(8, 'business.access', 'Access Business Hub', 'business', 'Permission to access business hub interface', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(9, 'business.customers.manage', 'Manage Customers', 'business', 'Create and edit customers', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(10, 'business.inbox.view', 'View Customer Inbox', 'business', 'View multi-channel conversations', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(11, 'business.inbox.reply', 'Reply to Conversations', 'business', 'Send messages and approve AI suggestions', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(12, 'business.orders.view', 'View Orders', 'business', 'View customer order details and history', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(13, 'business.orders.approve', 'Approve/Reject Orders', 'business', 'Authorize order approval decisions', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(14, 'business.orders.create', 'Create Orders', 'business', 'Create manual or API orders', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(15, 'business.products.manage', 'Manage Products', 'business', 'Manage inventory catalog', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(16, 'business.integrations.manage', 'Manage Social Integrations', 'business', 'Configure FB, IG, WhatsApp, LinkedIn APIs', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(17, 'business.analytics.view', 'View Business Analytics', 'business', 'Inspect revenue and sales performance', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(18, 'system.dashboard.view', 'View Main Dashboard', 'system', 'Access the unified dashboard', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(19, 'system.ai_assistant.use', 'Use Unified AI Assistant', 'system', 'Interact with cross-hub AI assistant', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(20, 'system.audit_logs.view', 'View Audit Logs', 'system', 'Inspect security and action logs', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(21, 'system.users.manage', 'Manage Users & Roles', 'system', 'Administer users, roles, and memberships', '2026-11-19 00:37:11', '2026-11-19 00:37:11');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price_monthly` decimal(10,2) NOT NULL DEFAULT 0.00,
  `price_yearly` decimal(10,2) NOT NULL DEFAULT 0.00,
  `currency` varchar(3) NOT NULL DEFAULT 'USD',
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`)),
  `limits` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`limits`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_popular` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `slug`, `name`, `description`, `price_monthly`, `price_yearly`, `currency`, `features`, `limits`, `is_active`, `is_popular`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'free', 'Free', 'Essential tools for students and individuals exploring AI-powered academic and business workflows.', 0.00, 0.00, 'USD', '[\"basic_academic\",\"basic_business\",\"basic_analytics\",\"ai_copilot_basic\"]', '{\"ai_requests_monthly\":25,\"document_uploads_monthly\":5,\"active_automations\":1,\"organization_seats\":1,\"max_document_size_mb\":10}', 1, 0, 1, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(2, 'starter', 'Starter', 'Enhanced productivity for dedicated students and emerging entrepreneurs with higher AI usage.', 15.00, 144.00, 'USD', '[\"basic_academic\",\"basic_business\",\"basic_analytics\",\"ai_copilot_basic\",\"advanced_study_tools\",\"basic_automations\",\"priority_support\"]', '{\"ai_requests_monthly\":150,\"document_uploads_monthly\":25,\"active_automations\":3,\"organization_seats\":1,\"max_document_size_mb\":25}', 1, 0, 2, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(3, 'pro', 'Pro', 'Unleash the full power of Academic Intelligence, Omnichannel Business, and AI Copilot.', 39.00, 374.00, 'USD', '[\"basic_academic\",\"basic_business\",\"basic_analytics\",\"ai_copilot_basic\",\"advanced_study_tools\",\"basic_automations\",\"priority_support\",\"advanced_ai_tools\",\"advanced_analytics\",\"social_integrations\",\"google_classroom_sync\",\"custom_prompts\"]', '{\"ai_requests_monthly\":600,\"document_uploads_monthly\":100,\"active_automations\":10,\"organization_seats\":3,\"max_document_size_mb\":50}', 1, 1, 3, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(4, 'business', 'Business', 'Scalable enterprise infrastructure with organization seats, team roles, and advanced workflows.', 89.00, 854.00, 'USD', '[\"basic_academic\",\"basic_business\",\"basic_analytics\",\"ai_copilot_basic\",\"advanced_study_tools\",\"basic_automations\",\"priority_support\",\"advanced_ai_tools\",\"advanced_analytics\",\"social_integrations\",\"google_classroom_sync\",\"custom_prompts\",\"team_management\",\"organization_roles\",\"audit_logs\",\"webhook_management\",\"unlimited_automations\"]', '{\"ai_requests_monthly\":2500,\"document_uploads_monthly\":500,\"active_automations\":50,\"organization_seats\":10,\"max_document_size_mb\":100}', 1, 0, 4, '2026-11-19 00:37:12', '2026-11-19 00:37:12');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `sku` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reminders`
--

CREATE TABLE `reminders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `remind_at` datetime NOT NULL,
  `related_type` varchar(255) DEFAULT NULL,
  `related_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_sent` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `label`, `description`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'Super Admin', 'Full administrative access across all Nexora AI modules', '2026-11-19 00:37:11', '2026-11-19 00:37:11'),
(2, 'org_admin', 'Organization Admin', 'Administers organization members, integrations, and reports', '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(3, 'student', 'Student / Academic User', 'Student accessing courses, assignments, AI study assistant, and planner', '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(4, 'business_owner', 'Business Owner', 'Owner managing customers, inbox, social media integrations, and orders', '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(5, 'staff_member', 'Staff Member', 'Assigned staff handling support inbox, customer communication, and order preparation', '2026-11-19 00:37:12', '2026-11-19 00:37:12');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(2, 1, 2, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(3, 1, 3, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(4, 1, 4, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(5, 1, 5, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(6, 1, 6, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(7, 1, 7, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(8, 1, 8, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(9, 1, 9, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(10, 1, 10, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(11, 1, 11, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(12, 1, 12, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(13, 1, 13, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(14, 1, 14, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(15, 1, 15, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(16, 1, 16, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(17, 1, 17, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(18, 1, 18, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(19, 1, 19, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(20, 1, 20, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(21, 1, 21, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(22, 2, 1, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(23, 2, 2, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(24, 2, 3, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(25, 2, 4, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(26, 2, 5, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(27, 2, 6, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(28, 2, 7, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(29, 2, 8, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(30, 2, 9, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(31, 2, 10, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(32, 2, 11, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(33, 2, 12, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(34, 2, 13, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(35, 2, 14, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(36, 2, 15, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(37, 2, 16, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(38, 2, 17, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(39, 2, 18, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(40, 2, 19, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(41, 2, 20, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(42, 3, 1, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(43, 3, 2, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(44, 3, 3, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(45, 3, 4, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(46, 3, 5, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(47, 3, 6, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(48, 3, 7, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(49, 3, 18, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(50, 3, 19, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(51, 4, 8, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(52, 4, 9, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(53, 4, 10, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(54, 4, 11, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(55, 4, 12, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(56, 4, 13, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(57, 4, 14, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(58, 4, 15, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(59, 4, 16, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(60, 4, 17, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(61, 4, 18, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(62, 4, 19, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(63, 5, 8, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(64, 5, 9, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(65, 5, 10, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(66, 5, 11, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(67, 5, 12, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(68, 5, 14, '2026-11-19 00:37:12', '2026-11-19 00:37:12'),
(69, 5, 18, '2026-11-19 00:37:12', '2026-11-19 00:37:12');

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
('JyDTiwMsnEaynYqghpGwPsesmDrr0jRmbymqyuIU', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJSQldYQm9vbXpyVFRaaGNCMDRUa3VEQnQ1MkUza0QwZFNPa0dCUUN0IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvTmV4b3JhQWlcL3B1YmxpY1wvYWNhZGVtaWNcL3N0dWR5LWFzc2lzdGFudCIsInJvdXRlIjoiYWNhZGVtaWMuc3R1ZHktYXNzaXN0YW50In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwidXJsIjpbXSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsInBhc3N3b3JkX2hhc2hfd2ViIjoiZmI0MjQzODA5NmRkYzQ3NGVjOGY4OTg4YTNmYzRlMmE1ZWE4MzFjNmVjZDc3NzEyZjQwNDI0ZjlkNjE2MTM0NSJ9', 1796131024),
('kiRARRRWwcYsqdr3nZ5gu9Zj1uhT9SzhLqzVYUPY', NULL, '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818', 'eyJfdG9rZW4iOiJsUDQ1OWJLTzhmamJndlJsbWVRYkY5allkcHhJYklCTlRRMWlFMUU5IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvTmV4b3JhQWlcL3B1YmxpYyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1795959130),
('Kx6UQADuMhn2EUdwdKcxOkCpzP3dkBWwtRj2RFGg', NULL, '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.9818', 'eyJfdG9rZW4iOiI5N01oWExsV29HSDN3NFo5bGVZcGNqaVo3WXV1TUdxdlV6VEh2dWJ3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvTmV4b3JhQWlcL3B1YmxpYyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1795958817),
('V4nAUcbdzp7qV8abtwN8CX0danTGTEWk4zCkl34J', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJqczRJUnppbnB5dHB0aFJRbDhMckV4MEluc1B6WElBWHVyQ3E2a0R0IiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdFwvTmV4b3JhQWlcL3B1YmxpYyIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxLCJwYXNzd29yZF9oYXNoX3dlYiI6ImZiNDI0MzgwOTZkZGM0NzRlYzhmODk4OGEzZmM0ZTJhNWVhODMxYzZlY2Q3NzcxMmY0MDQyNGY5ZDYxNjEzNDUifQ==', 1795959172),
('W8sWyN13lMzeRA79OFQForM8SoavCtzBuSenkarv', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ3ZUdlMzdyM2xqSEVlOTVodG1Ra3hBNTRyOE40UE5OcUJOcGoxQ0lkIiwidXJsIjpbXSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0XC9OZXhvcmFBaVwvcHVibGljXC9pbnRlZ3JhdGlvbnMiLCJyb3V0ZSI6ImludGVncmF0aW9ucy5pbmRleCJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MSwicGFzc3dvcmRfaGFzaF93ZWIiOiJmYjQyNDM4MDk2ZGRjNDc0ZWM4Zjg5ODhhM2ZjNGUyYTVlYTgzMWM2ZWNkNzc3MTJmNDA0MjRmOWQ2MTYxMzQ1In0=', 1796019886);

-- --------------------------------------------------------

--
-- Table structure for table `study_tasks`
--

CREATE TABLE `study_tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `academic_course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `priority` varchar(20) NOT NULL DEFAULT 'medium',
  `status` varchar(20) NOT NULL DEFAULT 'todo',
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_name` varchar(255) NOT NULL DEFAULT 'free_starter',
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `billing_cycle` varchar(20) NOT NULL DEFAULT 'monthly',
  `starts_at` timestamp NOT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `grace_period_ends_at` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `ai_credits_monthly` int(10) UNSIGNED NOT NULL DEFAULT 1000,
  `ai_credits_used` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `user_id`, `plan_id`, `plan_name`, `status`, `billing_cycle`, `starts_at`, `ends_at`, `cancelled_at`, `grace_period_ends_at`, `payment_method`, `ai_credits_monthly`, `ai_credits_used`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'enterprise_all_in_one', 'active', 'monthly', '2026-11-19 00:37:13', NULL, NULL, NULL, NULL, 100000, 0, '2026-11-19 00:37:13', '2026-11-19 00:37:13'),
(2, 2, NULL, 'academic_pro', 'active', 'monthly', '2026-11-19 00:37:14', NULL, NULL, NULL, NULL, 5000, 125, '2026-11-19 00:37:14', '2026-11-23 23:44:31'),
(3, 3, NULL, 'business_pro', 'active', 'monthly', '2026-11-19 00:37:14', NULL, NULL, NULL, NULL, 15000, 640, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(4, 4, NULL, 'enterprise_all_in_one', 'active', 'monthly', '2026-11-19 00:37:14', NULL, NULL, NULL, NULL, 25000, 0, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(5, 5, NULL, 'free_starter', 'active', 'monthly', '2026-11-25 01:44:40', NULL, NULL, NULL, NULL, 1000, 0, '2026-11-25 01:44:40', '2026-11-25 01:44:40'),
(6, 6, NULL, 'free_starter', 'active', 'monthly', '2026-11-25 01:50:34', NULL, NULL, NULL, NULL, 1000, 0, '2026-11-25 01:50:34', '2026-11-25 01:50:34');

-- --------------------------------------------------------

--
-- Table structure for table `uploaded_documents`
--

CREATE TABLE `uploaded_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `academic_course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `original_filename` varchar(255) NOT NULL,
  `stored_path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NOT NULL,
  `file_size_bytes` bigint(20) UNSIGNED NOT NULL,
  `file_extension` varchar(10) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'uploaded',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `uploaded_documents`
--

INSERT INTO `uploaded_documents` (`id`, `user_id`, `academic_course_id`, `title`, `original_filename`, `stored_path`, `mime_type`, `file_size_bytes`, `file_extension`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, NULL, 'Operating Systems Overview', 'os_lecture.txt', 'documents/os_lecture.txt', 'text/plain', 500, 'txt', 'extracted', '2026-11-23 23:44:30', '2026-11-23 23:44:30', NULL),
(2, 1, NULL, 'sample', 'Omar_Faruk_Computer_Architecture_Presentation.pptx.pdf', 'documents/1/oxeOrzJG375yUmM6dv1aAnzyQKLFOW3Fe7tXyXJh.pdf', 'application/pdf', 1513869, 'pdf', 'failed', '2026-11-24 00:34:13', '2026-11-24 00:34:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usage_quotas`
--

CREATE TABLE `usage_quotas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `period` varchar(7) NOT NULL,
  `ai_requests_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ai_tokens_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `document_uploads_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `active_automations_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `account_mode` varchar(255) NOT NULL DEFAULT 'pending_onboarding',
  `active_mode` varchar(255) NOT NULL DEFAULT 'academic',
  `avatar_path` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `status`, `account_mode`, `active_mode`, `avatar_path`, `phone`, `google_id`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Nexora Super Admin', 'admin@nexora.ai', '2026-11-19 00:37:13', '$2y$12$Zf0ziDXhWLrsNJ3ckC8pmO/2ivRs9/pZdZIAoZvJeTkYkudk.G5F6', 'active', 'both', 'business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-19 00:37:13', '2026-12-01 07:07:00', NULL),
(2, 'Tanvir Hasan (Student)', 'student@nexora.ai', '2026-11-19 00:37:14', '$2y$12$r6bqfpBDpj.5vwugaQE/3O/OE3hqgyMgc7OfE4lFkg1EB9Nmho9Tq', 'active', 'academic', 'academic', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-19 00:37:14', '2026-11-19 00:37:14', NULL),
(3, 'Sarah Jenkins (Merchant)', 'business@nexora.ai', '2026-11-19 00:37:14', '$2y$12$EBQ7lpLJeO3g7cwYlrSQMuKZZQ48QYjSwBF21dE11l56xmJ8LElu.', 'active', 'business', 'business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-19 00:37:14', '2026-11-19 00:37:14', NULL),
(4, 'Rahim Chowdhury (Educator & Consultant)', 'dual@nexora.ai', '2026-11-19 00:37:14', '$2y$12$IKw6eECCBdRGHg4g7bCoXOO1lg1cufvUKWVZAGOB1zRiKcZ2u61SO', 'active', 'both', 'academic', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-19 00:37:14', '2026-11-19 00:37:14', NULL),
(5, 'maruf', 'maruf1200@gmail.com', NULL, '$2y$12$Ayg91h3OQYH7Lt0OQrseIOYihBttPEGzkRca/uuhRRWMjJ6231FGW', 'active', 'business', 'business', NULL, '01904606241', NULL, NULL, NULL, NULL, NULL, '2026-11-25 01:44:40', '2026-11-25 01:46:38', NULL),
(6, 'maruf shikder', 'maruf120@gmail.com', NULL, '$2y$12$oRxcMDBuazNpy9KeUyoCUOVAB4IrFizN8hHFW/DQAMZ4e9O5KMYYa', 'active', 'academic', 'academic', NULL, '01904606239', NULL, NULL, NULL, NULL, NULL, '2026-11-25 01:50:34', '2026-11-25 01:51:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `bio` text DEFAULT NULL,
  `institution` varchar(255) DEFAULT NULL,
  `academic_level` varchar(255) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `student_id` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `business_type` varchar(255) DEFAULT NULL,
  `preferred_language` varchar(255) NOT NULL DEFAULT 'en',
  `dark_mode` tinyint(1) NOT NULL DEFAULT 0,
  `ai_tone` varchar(255) NOT NULL DEFAULT 'professional',
  `study_goal` text DEFAULT NULL,
  `website_url` varchar(255) DEFAULT NULL,
  `notification_preferences` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`notification_preferences`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_profiles`
--

INSERT INTO `user_profiles` (`id`, `user_id`, `bio`, `institution`, `academic_level`, `department`, `student_id`, `company_name`, `business_type`, `preferred_language`, `dark_mode`, `ai_tone`, `study_goal`, `website_url`, `notification_preferences`, `created_at`, `updated_at`) VALUES
(1, 1, 'System Architect and Administrator for Nexora AI.', NULL, NULL, NULL, NULL, 'Nexora Global', NULL, 'en', 0, 'professional', NULL, NULL, NULL, '2026-11-19 00:37:13', '2026-11-19 00:37:13'),
(2, 2, 'Computer Science & Engineering Student at Dhaka University.', 'University of Dhaka', 'undergraduate', 'Computer Science & Engineering', 'DU-CSE-2024-042', NULL, NULL, 'bn', 0, 'friendly', 'Prepare for final exams and complete artificial intelligence assignments.', NULL, NULL, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(3, 3, 'Owner and operations lead at Lumina Fashion & Accessories.', NULL, NULL, NULL, NULL, 'Lumina Retail Ltd', 'ecommerce', 'en', 0, 'professional', NULL, 'https://luminafashion.store', NULL, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(4, 4, 'Lecturer and boutique educational publishing founder.', 'BRAC University', NULL, NULL, NULL, 'Nexora Learnings Ltd', NULL, 'en', 0, 'professional', NULL, NULL, NULL, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(5, 5, NULL, 'nub', NULL, NULL, NULL, 'abc', NULL, 'bn', 1, 'professional', NULL, NULL, NULL, '2026-11-25 01:44:40', '2026-11-25 01:46:39'),
(6, 6, NULL, 'nub', NULL, NULL, NULL, 'acb', NULL, 'en', 1, 'professional', NULL, NULL, NULL, '2026-11-25 01:50:34', '2026-11-25 01:51:18');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2026-11-19 00:37:13', '2026-11-19 00:37:13'),
(2, 2, 3, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(3, 3, 4, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(4, 4, 3, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(5, 4, 4, '2026-11-19 00:37:14', '2026-11-19 00:37:14'),
(6, 5, 4, '2026-11-25 01:46:38', '2026-11-25 01:46:38'),
(7, 6, 3, '2026-11-25 01:51:18', '2026-11-25 01:51:18');

-- --------------------------------------------------------

--
-- Table structure for table `webhook_events`
--

CREATE TABLE `webhook_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(255) NOT NULL,
  `event_id` varchar(255) DEFAULT NULL,
  `event_type` varchar(255) NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`payload`)),
  `signature` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `processed_at` timestamp NULL DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_courses`
--
ALTER TABLE `academic_courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `academic_courses_user_id_foreign` (`user_id`),
  ADD KEY `academic_courses_google_course_id_index` (`google_course_id`);

--
-- Indexes for table `ai_action_proposals`
--
ALTER TABLE `ai_action_proposals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_action_proposals_ai_conversation_id_foreign` (`ai_conversation_id`),
  ADD KEY `ai_action_proposals_user_id_status_index` (`user_id`,`status`);

--
-- Indexes for table `ai_conversations`
--
ALTER TABLE `ai_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_conversations_user_id_module_index` (`user_id`,`module`);

--
-- Indexes for table `ai_messages`
--
ALTER TABLE `ai_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_messages_ai_conversation_id_foreign` (`ai_conversation_id`);

--
-- Indexes for table `ai_study_materials`
--
ALTER TABLE `ai_study_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_study_materials_uploaded_document_id_foreign` (`uploaded_document_id`),
  ADD KEY `ai_study_materials_academic_course_id_foreign` (`academic_course_id`),
  ADD KEY `ai_study_materials_user_id_material_type_index` (`user_id`,`material_type`);

--
-- Indexes for table `ai_usage_logs`
--
ALTER TABLE `ai_usage_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_usage_logs_user_id_feature_index` (`user_id`,`feature`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assignments_academic_course_id_foreign` (`academic_course_id`),
  ADD KEY `assignments_google_assignment_id_index` (`google_assignment_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_user_id_action_index` (`user_id`,`action`),
  ADD KEY `audit_logs_auditable_type_auditable_id_index` (`auditable_type`,`auditable_id`);

--
-- Indexes for table `automations`
--
ALTER TABLE `automations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `automations_user_id_module_index` (`user_id`,`module`),
  ADD KEY `automations_is_active_next_run_at_index` (`is_active`,`next_run_at`);

--
-- Indexes for table `automation_logs`
--
ALTER TABLE `automation_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `automation_logs_user_id_foreign` (`user_id`),
  ADD KEY `automation_logs_automation_id_status_index` (`automation_id`,`status`);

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
-- Indexes for table `classroom_announcements`
--
ALTER TABLE `classroom_announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `classroom_announcements_academic_course_id_foreign` (`academic_course_id`),
  ADD KEY `classroom_announcements_google_announcement_id_index` (`google_announcement_id`);

--
-- Indexes for table `class_routines`
--
ALTER TABLE `class_routines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `class_routines_academic_course_id_foreign` (`academic_course_id`),
  ADD KEY `class_routines_user_id_day_of_week_index` (`user_id`,`day_of_week`);

--
-- Indexes for table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversations_customer_id_foreign` (`customer_id`),
  ADD KEY `conversations_user_id_status_index` (`user_id`,`status`);

--
-- Indexes for table `cq_questions`
--
ALTER TABLE `cq_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cq_questions_ai_study_material_id_foreign` (`ai_study_material_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customers_user_id_channel_index` (`user_id`,`channel`);

--
-- Indexes for table `document_extractions`
--
ALTER TABLE `document_extractions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `document_extractions_uploaded_document_id_unique` (`uploaded_document_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `integrations`
--
ALTER TABLE `integrations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `integrations_organization_id_foreign` (`organization_id`),
  ADD KEY `integrations_user_id_provider_index` (`user_id`,`provider`);

--
-- Indexes for table `integration_credentials`
--
ALTER TABLE `integration_credentials`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `integration_credentials_user_id_provider_unique` (`user_id`,`provider`),
  ADD KEY `integration_credentials_provider_index` (`provider`);

--
-- Indexes for table `integration_sync_logs`
--
ALTER TABLE `integration_sync_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `integration_sync_logs_integration_id_foreign` (`integration_id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_invoice_number_unique` (`invoice_number`),
  ADD KEY `invoices_user_id_foreign` (`user_id`),
  ADD KEY `invoices_subscription_id_foreign` (`subscription_id`);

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
-- Indexes for table `mcq_questions`
--
ALTER TABLE `mcq_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mcq_questions_ai_study_material_id_foreign` (`ai_study_material_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_conversation_id_foreign` (`conversation_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `oauth_accounts`
--
ALTER TABLE `oauth_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `oauth_accounts_user_id_provider_unique` (`user_id`,`provider`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`),
  ADD KEY `orders_approved_by_foreign` (`approved_by`),
  ADD KEY `orders_user_id_status_index` (`user_id`,`status`),
  ADD KEY `orders_user_id_source_platform_index` (`user_id`,`source_platform`);

--
-- Indexes for table `order_approvals`
--
ALTER TABLE `order_approvals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_approvals_order_id_foreign` (`order_id`),
  ADD KEY `order_approvals_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `order_status_histories`
--
ALTER TABLE `order_status_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_status_histories_order_id_foreign` (`order_id`),
  ADD KEY `order_status_histories_user_id_foreign` (`user_id`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `organizations_slug_unique` (`slug`),
  ADD KEY `organizations_owner_id_foreign` (`owner_id`);

--
-- Indexes for table `organization_invitations`
--
ALTER TABLE `organization_invitations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `organization_invitations_token_unique` (`token`),
  ADD KEY `organization_invitations_invited_by_foreign` (`invited_by`),
  ADD KEY `organization_invitations_organization_id_email_index` (`organization_id`,`email`);

--
-- Indexes for table `organization_members`
--
ALTER TABLE `organization_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `organization_members_organization_id_user_id_unique` (`organization_id`,`user_id`),
  ADD KEY `organization_members_user_id_foreign` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_transactions_idempotency_key_unique` (`idempotency_key`),
  ADD KEY `payment_transactions_user_id_foreign` (`user_id`),
  ADD KEY `payment_transactions_gateway_gateway_transaction_id_index` (`gateway`,`gateway_transaction_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_unique` (`name`),
  ADD KEY `permissions_module_index` (`module`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plans_slug_unique` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_user_id_is_active_index` (`user_id`,`is_active`);

--
-- Indexes for table `reminders`
--
ALTER TABLE `reminders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reminders_user_id_remind_at_index` (`user_id`,`remind_at`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permissions_role_id_permission_id_unique` (`role_id`,`permission_id`),
  ADD KEY `role_permissions_permission_id_foreign` (`permission_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `study_tasks`
--
ALTER TABLE `study_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `study_tasks_academic_course_id_foreign` (`academic_course_id`),
  ADD KEY `study_tasks_user_id_status_index` (`user_id`,`status`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscriptions_user_id_foreign` (`user_id`),
  ADD KEY `subscriptions_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `uploaded_documents`
--
ALTER TABLE `uploaded_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_documents_user_id_foreign` (`user_id`),
  ADD KEY `uploaded_documents_academic_course_id_foreign` (`academic_course_id`);

--
-- Indexes for table `usage_quotas`
--
ALTER TABLE `usage_quotas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usage_quotas_user_id_period_unique` (`user_id`,`period`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_status_index` (`status`),
  ADD KEY `users_account_mode_index` (`account_mode`),
  ADD KEY `users_active_mode_index` (`active_mode`),
  ADD KEY `users_google_id_index` (`google_id`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_profiles_user_id_unique` (`user_id`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_roles_user_id_role_id_unique` (`user_id`,`role_id`),
  ADD KEY `user_roles_role_id_foreign` (`role_id`);

--
-- Indexes for table `webhook_events`
--
ALTER TABLE `webhook_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `webhook_events_provider_event_id_index` (`provider`,`event_id`),
  ADD KEY `webhook_events_event_id_index` (`event_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_courses`
--
ALTER TABLE `academic_courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ai_conversations`
--
ALTER TABLE `ai_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ai_messages`
--
ALTER TABLE `ai_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ai_study_materials`
--
ALTER TABLE `ai_study_materials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ai_usage_logs`
--
ALTER TABLE `ai_usage_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `automations`
--
ALTER TABLE `automations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `automation_logs`
--
ALTER TABLE `automation_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `classroom_announcements`
--
ALTER TABLE `classroom_announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `class_routines`
--
ALTER TABLE `class_routines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cq_questions`
--
ALTER TABLE `cq_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `document_extractions`
--
ALTER TABLE `document_extractions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `integrations`
--
ALTER TABLE `integrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `integration_credentials`
--
ALTER TABLE `integration_credentials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `integration_sync_logs`
--
ALTER TABLE `integration_sync_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mcq_questions`
--
ALTER TABLE `mcq_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `oauth_accounts`
--
ALTER TABLE `oauth_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_approvals`
--
ALTER TABLE `order_approvals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_status_histories`
--
ALTER TABLE `order_status_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organization_members`
--
ALTER TABLE `organization_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reminders`
--
ALTER TABLE `reminders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `study_tasks`
--
ALTER TABLE `study_tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `uploaded_documents`
--
ALTER TABLE `uploaded_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `usage_quotas`
--
ALTER TABLE `usage_quotas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `webhook_events`
--
ALTER TABLE `webhook_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `academic_courses`
--
ALTER TABLE `academic_courses`
  ADD CONSTRAINT `academic_courses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ai_action_proposals`
--
ALTER TABLE `ai_action_proposals`
  ADD CONSTRAINT `ai_action_proposals_ai_conversation_id_foreign` FOREIGN KEY (`ai_conversation_id`) REFERENCES `ai_conversations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ai_action_proposals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ai_conversations`
--
ALTER TABLE `ai_conversations`
  ADD CONSTRAINT `ai_conversations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ai_messages`
--
ALTER TABLE `ai_messages`
  ADD CONSTRAINT `ai_messages_ai_conversation_id_foreign` FOREIGN KEY (`ai_conversation_id`) REFERENCES `ai_conversations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ai_study_materials`
--
ALTER TABLE `ai_study_materials`
  ADD CONSTRAINT `ai_study_materials_academic_course_id_foreign` FOREIGN KEY (`academic_course_id`) REFERENCES `academic_courses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ai_study_materials_uploaded_document_id_foreign` FOREIGN KEY (`uploaded_document_id`) REFERENCES `uploaded_documents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ai_study_materials_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ai_usage_logs`
--
ALTER TABLE `ai_usage_logs`
  ADD CONSTRAINT `ai_usage_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `assignments_academic_course_id_foreign` FOREIGN KEY (`academic_course_id`) REFERENCES `academic_courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `automations`
--
ALTER TABLE `automations`
  ADD CONSTRAINT `automations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `automation_logs`
--
ALTER TABLE `automation_logs`
  ADD CONSTRAINT `automation_logs_automation_id_foreign` FOREIGN KEY (`automation_id`) REFERENCES `automations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `automation_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `classroom_announcements`
--
ALTER TABLE `classroom_announcements`
  ADD CONSTRAINT `classroom_announcements_academic_course_id_foreign` FOREIGN KEY (`academic_course_id`) REFERENCES `academic_courses` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `class_routines`
--
ALTER TABLE `class_routines`
  ADD CONSTRAINT `class_routines_academic_course_id_foreign` FOREIGN KEY (`academic_course_id`) REFERENCES `academic_courses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `class_routines_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `conversations`
--
ALTER TABLE `conversations`
  ADD CONSTRAINT `conversations_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `conversations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cq_questions`
--
ALTER TABLE `cq_questions`
  ADD CONSTRAINT `cq_questions_ai_study_material_id_foreign` FOREIGN KEY (`ai_study_material_id`) REFERENCES `ai_study_materials` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `document_extractions`
--
ALTER TABLE `document_extractions`
  ADD CONSTRAINT `document_extractions_uploaded_document_id_foreign` FOREIGN KEY (`uploaded_document_id`) REFERENCES `uploaded_documents` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `integrations`
--
ALTER TABLE `integrations`
  ADD CONSTRAINT `integrations_organization_id_foreign` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `integrations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `integration_credentials`
--
ALTER TABLE `integration_credentials`
  ADD CONSTRAINT `integration_credentials_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `integration_sync_logs`
--
ALTER TABLE `integration_sync_logs`
  ADD CONSTRAINT `integration_sync_logs_integration_id_foreign` FOREIGN KEY (`integration_id`) REFERENCES `integrations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_subscription_id_foreign` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `invoices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mcq_questions`
--
ALTER TABLE `mcq_questions`
  ADD CONSTRAINT `mcq_questions_ai_study_material_id_foreign` FOREIGN KEY (`ai_study_material_id`) REFERENCES `ai_study_materials` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `oauth_accounts`
--
ALTER TABLE `oauth_accounts`
  ADD CONSTRAINT `oauth_accounts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_approvals`
--
ALTER TABLE `order_approvals`
  ADD CONSTRAINT `order_approvals_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_approvals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_status_histories`
--
ALTER TABLE `order_status_histories`
  ADD CONSTRAINT `order_status_histories_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_status_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `organizations`
--
ALTER TABLE `organizations`
  ADD CONSTRAINT `organizations_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `organization_invitations`
--
ALTER TABLE `organization_invitations`
  ADD CONSTRAINT `organization_invitations_invited_by_foreign` FOREIGN KEY (`invited_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `organization_invitations_organization_id_foreign` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `organization_members`
--
ALTER TABLE `organization_members`
  ADD CONSTRAINT `organization_members_organization_id_foreign` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `organization_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD CONSTRAINT `payment_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reminders`
--
ALTER TABLE `reminders`
  ADD CONSTRAINT `reminders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `study_tasks`
--
ALTER TABLE `study_tasks`
  ADD CONSTRAINT `study_tasks_academic_course_id_foreign` FOREIGN KEY (`academic_course_id`) REFERENCES `academic_courses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `study_tasks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `uploaded_documents`
--
ALTER TABLE `uploaded_documents`
  ADD CONSTRAINT `uploaded_documents_academic_course_id_foreign` FOREIGN KEY (`academic_course_id`) REFERENCES `academic_courses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `uploaded_documents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `usage_quotas`
--
ALTER TABLE `usage_quotas`
  ADD CONSTRAINT `usage_quotas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `user_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
