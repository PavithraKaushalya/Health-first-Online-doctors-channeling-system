-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- දායකයා: 127.0.0.1
-- උත්පාදන වේලාව: ජනවාරි 29, 2026 දින 08:28 PM ට
-- සේවාදායකයේ අනුවාදය: 10.4.32-MariaDB
-- PHP අනුවාදය: 8.3.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- දත්තගබඩාව: `health-first-webapplication`
--

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin@healthfirst.com', '$2y$12$HqNu5WfgrRBYeuLkcQ4o8OUWeRzd8tLGthx0XIktFKhJJIbk2Hugi', NULL, '2025-12-14 08:41:06', '2026-01-29 13:32:59'),
(2, 'admmin dup', 'kavindurs8@gmail.com', '$2y$12$6UuUnSz0MEHwyodUjqJe9.jpy961NDoKQOQwov1tN4IufUvg6I9rS', NULL, '2026-01-29 13:43:24', '2026-01-29 13:43:24');

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `appointments`
--

CREATE TABLE `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `hospital_id` bigint(20) UNSIGNED NOT NULL,
  `appointment_day` varchar(255) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `patient_name` varchar(255) NOT NULL,
  `patient_phone` varchar(20) NOT NULL,
  `patient_email` varchar(255) NOT NULL,
  `patient_address` varchar(255) DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `channeling_fee` decimal(10,2) NOT NULL,
  `payment_status` varchar(255) NOT NULL DEFAULT 'pending',
  `stripe_session_id` varchar(255) DEFAULT NULL,
  `stripe_payment_intent` varchar(255) DEFAULT NULL,
  `appointment_status` varchar(255) NOT NULL DEFAULT 'confirmed',
  `rejection_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `doctor_id`, `hospital_id`, `appointment_day`, `appointment_date`, `appointment_time`, `patient_name`, `patient_phone`, `patient_email`, `patient_address`, `symptoms`, `channeling_fee`, `payment_status`, `stripe_session_id`, `stripe_payment_intent`, `appointment_status`, `rejection_reason`, `created_at`, `updated_at`) VALUES
(6, 1, 26, 1, 'Tuesday', '2025-11-30', '20:00:00', 'Kavindu Rasanjana', '+94772003045', 'kavindurs8@gmail.com', 'Matara', NULL, 5000.00, 'paid', 'cs_test_a1ou1fy2VMrkMlk7L7gzPpwiHgoZy0hhxdAGNVTBpvHL7WTyWLZb1ImvXI', 'pi_3SiG6GKTwmfZCutr0VMgtwdq', 'completed', NULL, '2025-12-25 09:34:53', '2025-12-25 13:06:35'),
(7, 1, 26, 1, 'Wednesday', '2025-11-30', '17:30:00', 'Kavindu Rasanjana', '+94772003045', 'kavindurs8@gmail.com', 'Matara', NULL, 5000.00, 'paid', 'cs_test_a1VCQVv9V1SFgL72jfMdNS8S1hBOTbGVXRIUXbseW3YSXTcqPp7uWwwtp1', 'pi_3SiHhbKTwmfZCutr0gcSm0py', 'completed', NULL, '2025-12-25 11:17:31', '2025-12-25 12:41:47'),
(8, 1, 26, 1, 'Tuesday', '2025-12-30', '09:30:00', 'Kavindu Rasanjana', '+94772003045', 'kavindurs8@gmail.com', 'Matara', NULL, 5000.00, 'paid', 'cs_test_a1mVGullcFcpStcvhPCFA23VgKDinfFXK6jnRi4h9DJ0XdjRINtcaIkrUe', 'pi_3SiKDSKTwmfZCutr0N3ECwBU', 'completed', NULL, '2025-12-25 13:58:29', '2025-12-25 15:09:04'),
(9, 5, 25, 1, 'Tuesday', '2026-02-03', '09:30:00', 'Kavindu Rasanjana', '0785006045', 'healthfirst437@gmail.com', 'Matara', NULL, 5000.00, 'paid', 'cs_test_a1FhQoROVXXoTAdFsh7uf2DcJQqY3E5nPCKRvux82f1Gr7lk8EGKyLq6Y6', 'pi_3SuzLCKTwmfZCutr0WtHgXyL', 'ready_to_channel', NULL, '2026-01-29 12:18:46', '2026-01-29 12:38:08'),
(10, 1, 25, 1, 'Friday', '2026-01-30', '10:00:00', 'Kavindu Rasanjana', '+94772003045', 'kavindurs8@gmail.com', 'Matara', NULL, 5000.00, 'paid', 'cs_test_a1Rfws63LxROcU1BzEgCHnvxmoLJKrYnHlbYRZLd2XH8fj4jrdzMoPuKWi', 'pi_3SuzXbKTwmfZCutr0JvKaljs', 'ready_to_channel', NULL, '2026-01-29 12:31:44', '2026-01-29 12:38:25');

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `doctors`
--

CREATE TABLE `doctors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `qualification` varchar(255) DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `license_number` varchar(255) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `available_days` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`available_days`)),
  `address` text DEFAULT NULL,
  `cv_path` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `rejection_reason` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `doctors`
--

INSERT INTO `doctors` (`id`, `name`, `email`, `email_verified_at`, `password`, `specialization`, `qualification`, `experience_years`, `license_number`, `phone_number`, `available_days`, `address`, `cv_path`, `profile_picture`, `status`, `rejection_reason`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kavindu Rasanjan', 'kavindurs8@gmail.com', NULL, '$2y$12$YkEgvE7pK8dr0DWfgbEWVO.QVesSFa5hketqsK/T6bfOBy1ZDXnRW', 'jhh', 'MBBS', NULL, 'kjk242', '575442452', '[{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 'Matara', NULL, 'doctors/20b5nJtceQug5YC4W03viXupYgUzcAHdbfL515nE.jpg', 'approved', NULL, NULL, '2025-12-14 07:00:41', '2025-12-25 09:13:35'),
(3, 'Kavindu Rasanjana', 'kavindurs88@gmail.com', NULL, '$2y$12$qUGTqL9E9K9AA2p49m4q9uONn0bAbL2JetC85TXjoT5G9ebvTrHku', 'dgfh', 'fhgfh', 5, '45', '0772003045', NULL, 'Matara', NULL, 'doctors/gPUaYb1RjmC5Wwor0YxPLEUBWsV3iiGOfJJ694Hd.jpg', 'approved', NULL, NULL, '2025-12-14 10:00:43', '2025-12-14 10:04:52'),
(5, 'Kavindu Rasanjana', 'admin@example.com', NULL, '$2y$12$xiDrcIShyfeVFCo4BMWkEuISHNRTjq01S.I3Dv0bjrT7LWWBAc/3u', 'Non', 'MBBS', 5, 'LIC45586', '+94778009060', NULL, 'Matara., Sri Lanka', NULL, 'doctors/FR6G60LUJzvZGnKTkHI6iBFo24vGtTQ4PAdM8tBr.jpg', 'pending', NULL, NULL, '2025-12-14 10:22:14', '2026-01-29 13:21:29'),
(25, 'Kavindu Rasanjan', 'kavindurs889@gmail.com', NULL, '$2y$12$ffaoSqXsYmZy5NY0TWpY3u7SFLH5J9gCw.zY1fUMw5k4cDqI8DfEO', 'jhh', 'mbbs', 5, 'kjk242kl', '575442452', '[{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 'matara', 'cvs/45EJTZhdmQiykaq87yatOxAmHATe4NgWxkZ0LXYp.pdf', 'doctors/tnwSf3oGFppTwLxlKCyJXs6Fy4ihOSbQKt3jGeRH.jpg', 'approved', NULL, NULL, '2025-12-14 07:00:41', '2026-01-29 12:36:44'),
(26, 'Pavithra Premarathne', 'kavindurs8859@gmail.com', NULL, '$2y$12$YFmwCZS5XmwoVhqq10BtS.lBCrRZ2FhzQSvvMiLSgkn4YPHDtVDpO', 'jhh', 'MBBS', NULL, 'kjk2542kl', '575442452', '[{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 'Matara', NULL, 'doctors/9yUlLzBbpYUTvlpdIfMi96G95i6El538gkhpbrsh.jpg', 'approved', NULL, NULL, '2025-12-14 07:00:41', '2025-12-25 13:49:28'),
(27, 'Kavindu Rasanjan', 'kavindurs84@gmail.com', NULL, '$2y$12$YkEgvE7pK8dr0DWfgbEWVO.QVesSFa5hketqsK/T6bfOBy1ZDXnRW', 'jhh', NULL, NULL, 'kjk25542kl', '575442452', '[{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', NULL, 'doctor-cvs/Bfe1hQmPARMt3HQZ6q31ZMbJyW9FKTTJ4GPtzxo4.docx', 'doctors/o8hdEOTq8F2DRH1vdB1DNSmmKfmQBDz2kb1XsSrs.jpg', 'approved', NULL, NULL, '2025-12-14 07:00:41', '2025-12-14 10:09:04');

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `doctor_hospital`
--

CREATE TABLE `doctor_hospital` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `hospital_id` bigint(20) UNSIGNED NOT NULL,
  `available_days` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`available_days`)),
  `channeling_fee` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `doctor_hospital`
--

INSERT INTO `doctor_hospital` (`id`, `doctor_id`, `hospital_id`, `available_days`, `channeling_fee`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '[{\"day\":\"Saturday\",\"start_time\":\"21:00\",\"end_time\":\"17:00\"},{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Sunday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 5000.00, '2025-12-14 09:58:03', '2025-12-25 09:13:36'),
(2, 3, 1, '[{\"day\":\"Monday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 5000.00, '2025-12-14 10:00:43', '2025-12-14 10:04:52'),
(5, 5, 1, '[{\"day\":\"Monday\",\"start_time\":\"21:00\",\"end_time\":\"17:00\"},{\"day\":\"Tuesday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Wednesday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Thursday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Friday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Saturday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Sunday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 5000.00, '2025-12-14 10:24:00', '2026-01-29 13:21:30'),
(9, 25, 1, '[{\"day\":\"Monday\",\"start_time\":\"21:00\",\"end_time\":\"17:00\"},{\"day\":\"Tuesday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Wednesday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Thursday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Friday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Saturday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Sunday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 5000.00, '2025-12-14 10:24:00', '2026-01-29 12:36:44'),
(10, 26, 1, '[{\"day\":\"Monday\",\"start_time\":\"21:00\",\"end_time\":\"17:00\"},{\"day\":\"Tuesday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"},{\"day\":\"Wednesday\",\"start_time\":\"09:00\",\"end_time\":\"17:00\"}]', 5000.00, '2025-12-14 10:24:00', '2025-12-25 13:49:28');

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `email_otps`
--

CREATE TABLE `email_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `hospitals`
--

CREATE TABLE `hospitals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(255) NOT NULL,
  `state` varchar(255) DEFAULT NULL,
  `postal_code` varchar(255) DEFAULT NULL,
  `registration_number` varchar(255) NOT NULL,
  `facilities` text DEFAULT NULL,
  `bed_capacity` int(11) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `hospitals`
--

INSERT INTO `hospitals` (`id`, `name`, `email`, `password`, `phone_number`, `address`, `city`, `state`, `postal_code`, `registration_number`, `facilities`, `bed_capacity`, `status`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Asiri Hospital', 'asiri.h@gmail.com', '$2y$12$GKzf8VeNiheRgzBFpxT3OO63ikIbbjq8Cqx3qehDFI7ekD3wAukn.', '0112003045', 'No 39/1, Anagarika Darmapala Mawatha, Matara', 'Matara', 'Nupe', '81280', 'HM4526055', 'ICU, Emergency, OPD', 300, 'active', 'hospitals/uEv27Ln2IUvTxWZLb6OoFr42qxX5PpsbMbdUw7ta.jpg', '2025-12-14 09:38:36', '2025-12-25 00:11:15'),
(2, 'Asiri Hospital', 'asiri.h2@gmail.com', '$2y$12$wuRaNsIuT4SgXM2g.ec46e0cSCt.4TD8ZbJeMJmNnRoZcc8fMuPQi', '0112006050', 'No 56/8, Nuwara', 'Nuwara', 'Nuwara', '8700', 'HM46465464', 'ICU, Xray', 200, 'active', 'hospitals/QPsbkwXkyHcl7Aa9dcnXKGvXIxk3IlHamtzHKs29.jpg', '2025-12-14 09:52:29', '2025-12-25 00:10:58');

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `job_batches`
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
-- වගුවක් සඳහා වගු සැකිල්ල `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_14_111507_add_profile_fields_to_users_table', 2),
(5, '2025_12_14_121210_create_doctors_table', 3),
(6, '2025_12_14_122416_make_doctor_profile_fields_nullable_in_doctors_table', 4),
(7, '2025_12_14_140910_create_admins_table', 5),
(8, '2025_12_14_145547_create_hospitals_table', 6),
(9, '2025_12_14_150101_add_image_to_hospitals_table', 7),
(10, '2025_12_14_160000_add_qualification_experience_availability_to_doctors_table', 8),
(11, '2025_12_14_170000_create_doctor_hospital_table', 9),
(12, '2025_12_14_171702_add_channeling_fee_to_doctor_hospital_table', 10),
(13, '2025_12_14_182056_create_appointments_table', 11),
(14, '2025_12_14_183448_add_columns_to_appointments_table', 12),
(15, '2025_12_25_000000_add_password_to_hospitals_table', 13),
(16, '2025_12_25_175850_add_rejection_reason_to_appointments_table', 14),
(17, '2025_12_25_185120_create_reviews_table', 15),
(18, '2026_01_29_174127_create_email_otps_table', 16);

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `appointment_id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hospital_id` bigint(20) UNSIGNED DEFAULT NULL,
  `review_type` enum('doctor','hospital','both') NOT NULL,
  `doctor_rating` tinyint(3) UNSIGNED DEFAULT NULL,
  `hospital_rating` tinyint(3) UNSIGNED DEFAULT NULL,
  `doctor_review` text DEFAULT NULL,
  `hospital_review` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `appointment_id`, `doctor_id`, `hospital_id`, `review_type`, `doctor_rating`, `hospital_rating`, `doctor_review`, `hospital_review`, `created_at`, `updated_at`) VALUES
(1, 1, 6, 26, 1, 'both', 4, 5, 'both rated', 'both rated', '2025-12-25 13:29:13', '2025-12-25 13:29:13'),
(3, 1, 7, 26, 1, 'doctor', 3, 5, 'doctor rated', NULL, '2025-12-25 15:10:33', '2025-12-25 15:10:33'),
(4, 1, 8, 26, 1, 'hospital', 5, 5, NULL, 'hospital rated', '2025-12-25 15:11:17', '2025-12-25 15:11:17');

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `sessions`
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
-- වගු සඳහා නික්ෂේප දත්ත `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('b564zyAZR5WakcEwlyoXKoNoI3BrYF8MkDoXI2fe', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWVmVUk4WHJqUk9qVUdxVEdUamhZeWxBMXZabk5RdFVRa25oVldkdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1769707962),
('m7Thyo6W2e4tTQsOdBgOBiermnnS7PGdEUrpkcm4', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiQ2w5M01TQVkyak13VW44bnRmRW5WY2RTT3hjcnZuNkZJbEdwVHFtOSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6MTU6ImFkbWluLmRhc2hib2FyZCI7fXM6NTI6ImxvZ2luX2FkbWluXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjM6InVybCI7YTowOnt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1769714765),
('P7LuxQZJdbtMCN4dp5gUEoQF7UO6MUDwQ9Uoh5mb', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidDE4Q2h5NzV6VGxtbmZhVUZ0dDR0Umdnc3dkV2tEUjVqejc0Ym85dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NTt9', 1769713948);

-- --------------------------------------------------------

--
-- වගුවක් සඳහා වගු සැකිල්ල `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `birthday` date DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- වගු සඳහා නික්ෂේප දත්ත `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `birthday`, `phone_number`, `address`, `profile_picture`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kavindu Rasanjana', 'kavindurs8@gmail.com', '2002-11-18', '+94772003045', 'Matara', 'profile-pictures/DFsN9AnZWAL3FUyEQXPNB3lP2DP2VKG7LChQ25ZX.png', '2025-12-14 08:53:04', '$2y$12$ffaoSqXsYmZy5NY0TWpY3u7SFLH5J9gCw.zY1fUMw5k4cDqI8DfEO', 'LG50XiydA2CeIeLDKIGR3U9Ty12b0XXmOD5PgU4JlJj8CT2ABHzD5mNl8lGB', '2025-12-14 04:50:24', '2026-01-29 12:04:08'),
(3, 'Kavindu Rasanjana', 'admin@example.com', NULL, NULL, NULL, NULL, NULL, '$2y$12$68wmJgyCKJUmXKX.Dw0.uOjcGvnPaFueb201FFYAWOUPeWrHyonoe', NULL, '2025-12-14 10:21:52', '2025-12-14 10:21:52'),
(5, 'Kavindu Rasanjana', 'healthfirst437@gmail.com', NULL, NULL, NULL, NULL, NULL, '$2y$12$293eV275YzmJeFJiJgb4s.SOc5M7g2tPSO0ct8eB9ls.Ze42vFqwy', NULL, '2026-01-29 12:15:32', '2026-01-29 12:15:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `appointments_user_id_foreign` (`user_id`),
  ADD KEY `appointments_doctor_id_foreign` (`doctor_id`),
  ADD KEY `appointments_hospital_id_foreign` (`hospital_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `doctors_email_unique` (`email`),
  ADD UNIQUE KEY `doctors_license_number_unique` (`license_number`);

--
-- Indexes for table `doctor_hospital`
--
ALTER TABLE `doctor_hospital`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `doctor_hospital_doctor_id_hospital_id_unique` (`doctor_id`,`hospital_id`),
  ADD KEY `doctor_hospital_hospital_id_foreign` (`hospital_id`);

--
-- Indexes for table `email_otps`
--
ALTER TABLE `email_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_otps_email_index` (`email`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `hospitals`
--
ALTER TABLE `hospitals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `hospitals_email_unique` (`email`),
  ADD UNIQUE KEY `hospitals_registration_number_unique` (`registration_number`);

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
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_appointment_id_foreign` (`appointment_id`),
  ADD KEY `reviews_doctor_id_foreign` (`doctor_id`),
  ADD KEY `reviews_hospital_id_foreign` (`hospital_id`);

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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `doctor_hospital`
--
ALTER TABLE `doctor_hospital`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `email_otps`
--
ALTER TABLE `email_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hospitals`
--
ALTER TABLE `hospitals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- නික්ෂේපනය කරන ලද වගු සඳහා සීමා බාධක
--

--
-- වගුව සඳහා සීමා බාධක `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_hospital_id_foreign` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- වගුව සඳහා සීමා බාධක `doctor_hospital`
--
ALTER TABLE `doctor_hospital`
  ADD CONSTRAINT `doctor_hospital_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `doctor_hospital_hospital_id_foreign` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`) ON DELETE CASCADE;

--
-- වගුව සඳහා සීමා බාධක `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_appointment_id_foreign` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_hospital_id_foreign` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
