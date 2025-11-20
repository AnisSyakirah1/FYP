-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 20, 2025 at 10:19 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `uptm_econsult`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `booking_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `lecturer_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `time_start` time NOT NULL,
  `time_end` time NOT NULL,
  `subject_code` varchar(50) DEFAULT NULL,
  `consult_mode` enum('Online','Face-to-Face') DEFAULT 'Face-to-Face',
  `remark` text DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected','Rescheduled','Cancelled') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `booking_view`
-- (See below for the actual view)
--
CREATE TABLE `booking_view` (
`booking_id` int(11)
,`booking_date` date
,`time_start` time
,`time_end` time
,`subject_code` varchar(50)
,`consult_mode` enum('Online','Face-to-Face')
,`remark` text
,`status` enum('Pending','Approved','Rejected','Rescheduled','Cancelled')
,`created_at` timestamp
,`updated_at` timestamp
,`student_id` int(11)
,`student_name` varchar(100)
,`student_email` varchar(100)
,`lecturer_id` int(11)
,`lecturer_name` varchar(100)
,`lecturer_email` varchar(100)
);

-- --------------------------------------------------------

--
-- Table structure for table `consultation_booking`
--

CREATE TABLE `consultation_booking` (
  `booking_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `lecturer_name` varchar(100) NOT NULL,
  `booking_date` date NOT NULL,
  `time_start` varchar(20) NOT NULL,
  `time_end` varchar(20) NOT NULL,
  `subject_code` varchar(50) NOT NULL,
  `remark` text DEFAULT NULL,
  `mode` enum('Online','Face-to-Face') NOT NULL,
  `status` enum('Pending','Booked','Rejected','Rescheduled','Cancelled','Approved','Accepted') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultation_booking`
--

INSERT INTO `consultation_booking` (`booking_id`, `student_id`, `student_name`, `lecturer_name`, `booking_date`, `time_start`, `time_end`, `subject_code`, `remark`, `mode`, `status`, `created_at`, `updated_at`) VALUES
(27, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-10-31', '15:00', '16:00', 'FYP4025', 'test', 'Online', 'Booked', '2025-10-30 04:51:45', '2025-10-30 05:02:56'),
(28, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-11-03', '9:00', '10:00', 'FYP4025', 'test', 'Face-to-Face', 'Booked', '2025-10-30 05:12:42', '2025-11-02 04:43:51'),
(29, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-10-31', '12:00', '13:00', 'FYP4025', 'fyp', 'Face-to-Face', 'Rejected', '2025-10-30 05:12:55', '2025-10-30 05:13:11'),
(30, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-11-06', '12:00', '13:00', 'FYP4025', 'test', 'Face-to-Face', 'Booked', '2025-10-30 06:43:17', '2025-11-05 03:25:29'),
(31, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-11-12', '8:00', '9:00', 'FYP4025', '.', 'Online', 'Booked', '2025-11-01 08:51:12', '2025-11-01 08:51:43'),
(32, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-11-12', '10:00', '11:00', 'FYP4025', 'fyp', 'Face-to-Face', 'Rejected', '2025-11-01 08:58:45', '2025-11-01 08:59:07'),
(33, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2026-06-01', '8:00', '9:00', 'FYP4025', 'test', 'Online', 'Rejected', '2025-11-01 09:15:49', '2025-11-01 09:33:08'),
(34, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2026-06-01', '9:00', '10:00', 'FYP4025', 'test', 'Online', 'Booked', '2025-11-01 09:34:43', '2025-11-01 09:35:14'),
(35, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2026-06-02', '12:00', '13:00', 'FYP4025', 'testt', 'Face-to-Face', 'Booked', '2025-11-01 09:36:40', '2025-11-01 09:36:58'),
(36, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-11-12', '11:00', '12:00', 'FYP4025', 'show progress', 'Face-to-Face', 'Booked', '2025-11-11 00:53:29', '2025-11-11 00:54:42'),
(37, 1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'ANIS', '2025-11-12', '13:00', '14:00', 'FYP4025', 'test', 'Face-to-Face', 'Booked', '2025-11-11 06:24:19', '2025-11-11 06:24:36');

-- --------------------------------------------------------

--
-- Stand-in structure for view `lecturer`
-- (See below for the actual view)
--
CREATE TABLE `lecturer` (
`id` int(11)
,`lecturer_name` varchar(100)
,`email` varchar(100)
,`department` varchar(100)
);

-- --------------------------------------------------------

--
-- Table structure for table `lecturer_slot_status`
--

CREATE TABLE `lecturer_slot_status` (
  `id` int(11) NOT NULL,
  `lecturer_name` varchar(100) NOT NULL,
  `booking_date` date NOT NULL,
  `time_start` time NOT NULL,
  `time_end` time NOT NULL,
  `status` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lecturer_slot_status`
--

INSERT INTO `lecturer_slot_status` (`id`, `lecturer_name`, `booking_date`, `time_start`, `time_end`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ANIS', '2025-11-05', '08:00:00', '09:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(2, 'ANIS', '2025-11-05', '09:00:00', '10:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(3, 'ANIS', '2025-11-05', '10:00:00', '11:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(4, 'ANIS', '2025-11-05', '11:00:00', '12:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(5, 'ANIS', '2025-11-05', '12:00:00', '13:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(6, 'ANIS', '2025-11-05', '13:00:00', '14:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(7, 'ANIS', '2025-11-05', '14:00:00', '15:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(8, 'ANIS', '2025-11-05', '15:00:00', '16:00:00', 'Class', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(9, 'ANIS', '2025-11-05', '16:00:00', '17:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(10, 'ANIS', '2025-11-05', '17:00:00', '18:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(11, 'ANIS', '2025-11-05', '18:00:00', '19:00:00', 'Available', '2025-11-01 13:19:27', '2025-11-01 13:19:27'),
(22, 'ANIS', '2025-11-04', '08:00:00', '09:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(23, 'ANIS', '2025-11-04', '09:00:00', '10:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(24, 'ANIS', '2025-11-04', '10:00:00', '11:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(25, 'ANIS', '2025-11-04', '11:00:00', '12:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(26, 'ANIS', '2025-11-04', '12:00:00', '13:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(27, 'ANIS', '2025-11-04', '13:00:00', '14:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(28, 'ANIS', '2025-11-04', '14:00:00', '15:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(29, 'ANIS', '2025-11-04', '15:00:00', '16:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(30, 'ANIS', '2025-11-04', '16:00:00', '17:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(31, 'ANIS', '2025-11-04', '17:00:00', '18:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(32, 'ANIS', '2025-11-04', '18:00:00', '19:00:00', 'Unavailable', '2025-11-05 03:24:50', '2025-11-05 03:24:50'),
(33, 'ANIS', '2025-11-11', '08:00:00', '09:00:00', 'Available', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(34, 'ANIS', '2025-11-11', '09:00:00', '10:00:00', 'Available', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(35, 'ANIS', '2025-11-11', '10:00:00', '11:00:00', 'Class', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(36, 'ANIS', '2025-11-11', '11:00:00', '12:00:00', 'Class', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(37, 'ANIS', '2025-11-11', '12:00:00', '13:00:00', 'Class', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(38, 'ANIS', '2025-11-11', '13:00:00', '14:00:00', 'Available', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(39, 'ANIS', '2025-11-11', '14:00:00', '15:00:00', 'Available', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(40, 'ANIS', '2025-11-11', '15:00:00', '16:00:00', 'Available', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(41, 'ANIS', '2025-11-11', '16:00:00', '17:00:00', 'Class', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(42, 'ANIS', '2025-11-11', '17:00:00', '18:00:00', 'Class', '2025-11-11 00:50:00', '2025-11-11 00:50:00'),
(43, 'ANIS', '2025-11-11', '18:00:00', '19:00:00', 'Available', '2025-11-11 00:50:00', '2025-11-11 00:50:00');

-- --------------------------------------------------------

--
-- Table structure for table `lecturer_timetable`
--

CREATE TABLE `lecturer_timetable` (
  `id` int(11) NOT NULL,
  `lecturer_id` int(11) NOT NULL,
  `day` enum('Monday','Tuesday','Wednesday','Thursday','Friday') NOT NULL,
  `time_start` time NOT NULL,
  `time_end` time NOT NULL,
  `subject_code` varchar(50) DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `status` enum('Class','Meeting','Mentor','Available','Research') DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lecturer_timetable`
--

INSERT INTO `lecturer_timetable` (`id`, `lecturer_id`, `day`, `time_start`, `time_end`, `subject_code`, `location`, `status`, `created_at`) VALUES
(1, 11, 'Monday', '14:00:00', '16:00:00', 'SWC3233_01', 'CSR 1', 'Class', '2025-10-11 11:54:36'),
(2, 11, 'Monday', '17:00:00', '19:00:00', 'SWC4423_SWC3524_01', 'LAB 12', 'Class', '2025-10-11 11:54:36'),
(3, 11, 'Tuesday', '08:00:00', '18:00:00', 'RESEARCH', '-', 'Research', '2025-10-11 11:54:36'),
(4, 11, 'Wednesday', '10:00:00', '12:00:00', 'SWC4423_SWC3524_03', 'CR4.17', 'Class', '2025-10-11 11:54:36'),
(5, 11, 'Wednesday', '14:00:00', '16:00:00', 'SWC4423_SWC3524_02', 'LR6.03', 'Class', '2025-10-11 11:54:36'),
(6, 11, 'Friday', '09:00:00', '11:00:00', 'SWC4423_SWC3524_02', 'LAB 12', 'Class', '2025-10-11 11:54:36'),
(7, 11, 'Friday', '12:00:00', '13:00:00', 'MENTOR_MENTEE', '-', 'Mentor', '2025-10-11 11:54:36'),
(8, 12, 'Monday', '10:00:00', '12:00:00', 'FYP4105_01', 'CR5.21', 'Class', '2025-10-11 11:54:36'),
(9, 12, 'Monday', '14:00:00', '18:00:00', 'RESEARCH', '-', 'Research', '2025-10-11 11:54:36'),
(10, 12, 'Tuesday', '09:00:00', '10:00:00', 'FYP4094_02', 'CR4.18', 'Class', '2025-10-11 11:54:36'),
(11, 12, 'Tuesday', '10:00:00', '12:00:00', 'FYP3024_02', 'CR5.14', 'Class', '2025-10-11 11:54:36'),
(12, 12, 'Wednesday', '09:00:00', '11:00:00', 'NWC3213_02', 'CR5.20', 'Class', '2025-10-11 11:54:36'),
(13, 12, 'Wednesday', '12:00:00', '14:00:00', 'FYP3024_01', 'CR4.22', 'Class', '2025-10-11 11:54:36'),
(14, 12, 'Thursday', '09:00:00', '11:00:00', 'FYP4025_01', 'CR4.05', 'Class', '2025-10-11 11:54:36'),
(15, 12, 'Friday', '09:00:00', '10:00:00', 'NWC3213_02', 'LAB 13.02', 'Class', '2025-10-11 11:54:36'),
(16, 12, 'Friday', '12:00:00', '13:00:00', 'MENTOR_MENTEE', '-', 'Mentor', '2025-10-11 11:54:36');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notif_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `related_booking_id` int(11) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notif_id`, `user_id`, `related_booking_id`, `title`, `message`, `is_read`, `created_at`) VALUES
(8, 1, 33, 'Booking Update', 'Your booking on 2026-06-01 (8:00 - 9:00) was rejected.', 1, '2025-11-01 09:33:08'),
(9, 4, 34, 'New Booking Request', 'Student ANIS SYAKIRAH BINTI ABDUL SAMAD requested a consultation on 2026-06-01 (9:00 - 10:00) for subject FYP4025 (Mode: Online).', 1, '2025-11-01 09:34:43'),
(10, 1, 34, 'Booking Update', 'Your booking on 2026-06-01 (9:00 - 10:00) has been accepted. Join link: https://meet.google.com/906-3b5-795', 1, '2025-11-01 09:35:14'),
(11, 4, 35, 'New Booking Request', 'Student ANIS SYAKIRAH BINTI ABDUL SAMAD requested a consultation on 2026-06-02 (12:00 - 13:00) for subject FYP4025 (Mode: Face-to-Face).', 1, '2025-11-01 09:36:40'),
(12, 1, 35, 'Booking Update', 'Your booking on 2026-06-02 (12:00 - 13:00) has been accepted. Location: Lecturer office', 1, '2025-11-01 09:36:58'),
(13, 1, 28, 'Booking Update', 'Your booking has been rescheduled to 2025-11-02 (13:00).', 1, '2025-11-02 04:33:15'),
(14, 1, 28, 'Booking Update', 'Your booking has been rescheduled to 2025-11-03 (08:00).', 1, '2025-11-02 04:33:59'),
(15, 1, 28, 'Booking Update', 'Your booking has been rescheduled to 2025-11-03 (9:00 - 10:00).', 1, '2025-11-02 04:43:51'),
(16, 1, 30, 'Booking Update', 'Your booking has been rescheduled to 2025-11-06 (12:00 - 13:00).', 1, '2025-11-05 03:25:29'),
(17, 4, 36, 'New Booking Request', 'Student ANIS SYAKIRAH BINTI ABDUL SAMAD requested a consultation on 2025-11-12 (12:00 - 13:00) for subject FYP4025 (Mode: Face-to-Face).', 1, '2025-11-11 00:53:29'),
(18, 1, 36, 'Booking Update', 'Your booking on 2025-11-12 (12:00 - 13:00) has been accepted. Venue: Level 3, FCOM Office', 1, '2025-11-11 00:54:26'),
(19, 1, 36, 'Booking Update', 'Your booking has been rescheduled to 2025-11-12 (11:00 - 12:00).', 1, '2025-11-11 00:54:42'),
(20, 4, 37, 'New Booking Request', 'Student ANIS SYAKIRAH BINTI ABDUL SAMAD requested a consultation on 2025-11-12 (13:00 - 14:00) for subject FYP4025 (Mode: Face-to-Face).', 1, '2025-11-11 06:24:19'),
(21, 1, 37, 'Booking Update', 'Your booking on 2025-11-12 (13:00 - 14:00) has been accepted. Venue: Level 3, FCOM Office', 1, '2025-11-11 06:24:36');

-- --------------------------------------------------------

--
-- Table structure for table `profile_lect`
--

CREATE TABLE `profile_lect` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `office` varchar(255) DEFAULT NULL,
  `faculty` varchar(100) DEFAULT NULL,
  `phone_no` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profile_lect`
--

INSERT INTO `profile_lect` (`profile_id`, `user_id`, `office`, `faculty`, `phone_no`, `email`, `updated_at`) VALUES
(1, 11, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Cheras, Kuala Lumpur.', 'FCOM', '03 9206 9700', 'n_najwa@uptm.edu.my', NULL),
(2, 12, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Cheras, Kuala Lumpur.', 'FCOM', '03 9206 9700', 'noraliza@uptm.edu.my', NULL),
(3, 13, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'eliza@uptm.edu.my', NULL),
(4, 14, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'mohd_akmal@uptm.edu.my', NULL),
(5, 15, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'hafiza@uptm.edy.my', NULL),
(6, 16, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'rukhiyah@uptm.edu.my', NULL),
(7, 17, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'siti_fajar@uptm.edu.my', NULL),
(8, 18, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'muhammad@uptm.edu.my', NULL),
(9, 19, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'farah_aziz@uptm.edu.my', NULL),
(10, 20, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'norhasiah@uptm.edu.my', NULL),
(11, 21, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'robaya@uptm.edu.my', NULL),
(12, 22, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'wanasiah@uptm.edu.my', NULL),
(13, 23, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'wnasnida@uptm.edu.my', NULL),
(14, 24, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'zurinan@uptm.edu.my', NULL),
(15, 25, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'mariani@uptm.edu.my', NULL),
(16, 26, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'aslimariah@uptm.edu.my', NULL),
(17, 27, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'shimasabri@uptm.edu.my', NULL),
(18, 28, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'harlinawati@uptm.edu.my', NULL),
(19, 29, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nizamadhaa@uptm.edu.my', NULL),
(20, 30, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'norazura@uptm.edu.my', NULL),
(21, 31, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nuri@uptm.edu.my', NULL),
(22, 32, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'raznida@uptm.edu.my', NULL),
(23, 33, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'aminmustapa16@gmail.com', NULL),
(24, 34, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'sh_nadia@uptm.edu.my', NULL),
(25, 35, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'norfazlina@uptm.edu.my', NULL),
(26, 36, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nadiah_y@uptm.edu.my', NULL),
(27, 37, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'jihadah@uptm.edu.my', NULL),
(28, 38, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'khairatul_a@uptm.edu.my', NULL),
(29, 39, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nzakiah@uptm.edu.my', NULL),
(30, 40, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nurafini@uptm.edu.my', NULL),
(31, 41, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nadiyya@uptm.edu.my', NULL),
(32, 42, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'airuddin@uptm.edu.my', NULL),
(33, 43, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'noor_afiq@uptm.edu.my', NULL),
(34, 44, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'amir@uptm.edu.my', NULL),
(35, 45, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nasrah@uptm.edu.my', NULL),
(36, 46, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'fatanah@uptm.edu.my', NULL),
(37, 47, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'hafizz@uptm.edu.my', NULL),
(38, 48, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'fitry@uptm.edu.my', NULL),
(39, 49, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'suhaida@uptm.edu.my', NULL),
(40, 50, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'afra@uptm.edu.my', NULL),
(41, 51, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nursyahidahmokhtar@uptm.edu.my', NULL),
(42, 52, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'suriana@uptm.edu.my', NULL),
(43, 53, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'amielda@uptm.edu.my', NULL),
(44, 54, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'noor_farah@uptm.edu.my', NULL),
(45, 55, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'hazrina@uptm.edu.my', NULL),
(46, 56, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'nursyazreen@uptm.edu.my', NULL),
(47, 57, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'syahirah_ak@uptm.edu.my', NULL),
(48, 4, 'Level 3, Universiti Poly-Tech Malaysia, Jalan 6/91, Taman Shamelin Perkasa, 56100 Kuala Lumpur', 'FCOM', '03 9206 9700', 'anisssamadd67@gmail.com', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `profile_stud`
--

CREATE TABLE `profile_stud` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `course_name` varchar(150) DEFAULT NULL,
  `semester` varchar(20) DEFAULT NULL,
  `phone_no` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profile_stud`
--

INSERT INTO `profile_stud` (`profile_id`, `user_id`, `course_name`, `semester`, `phone_no`, `email`, `updated_at`) VALUES
(1, 1, 'Bachelor of Information Technology', 'Semester 8', '01116849352', 'KL2304013427@student.uptm.edu.my', '2025-10-30 03:20:37'),
(48, 58, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2304013020@student.uptm.edu.my', NULL),
(49, 59, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2304013009@student.uptm.edu.my', NULL),
(50, 60, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2304013599@student.uptm.edu.my', NULL),
(51, 61, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015358@student.uptm.edu.my', NULL),
(52, 62, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015247@student.uptm.edu.my', NULL),
(53, 63, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015245@student.uptm.edu.my', NULL),
(54, 64, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015243@student.uptm.edu.my', NULL),
(55, 65, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015239@student.uptm.edu.my', NULL),
(56, 66, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015233@student.uptm.edu.my', NULL),
(57, 67, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015235@student.uptm.edu.my', NULL),
(58, 68, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015241@student.uptm.edu.my', NULL),
(59, 69, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015237@student.uptm.edu.my', NULL),
(60, 70, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015232@student.uptm.edu.my', NULL),
(61, 71, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015238@student.uptm.edu.my', NULL),
(62, 72, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015251@student.uptm.edu.my', NULL),
(63, 73, 'Bachelor of Information Technology', 'Semester 8', '-', 'KL2311015250@student.uptm.edu.my', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','lecturer','admin') NOT NULL DEFAULT 'student',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'ANIS SYAKIRAH BINTI ABDUL SAMAD', 'KL2304013427@student.uptm.edu.my', 'stud3427', 'student', '2025-10-11 03:54:35'),
(4, 'ANIS', 'anissamadd67@gmail.com', 'lect004', 'lecturer', '2025-10-30 04:19:26'),
(11, 'NOORNAJWA BINTI MD AMIN', 'n_najwa@uptm.edu.my', 'lect001', 'lecturer', '2025-10-11 11:54:35'),
(12, 'NORALIZA BINTI AZIZAN', 'noraliza@uptm.edu.my', 'lect002', 'lecturer', '2025-10-11 11:54:35'),
(13, 'ELIZA SURAIYA BINTI TAHIR', 'eliza@uptm.edu.my', 'lect005', 'lecturer', '2025-11-07 05:58:02'),
(14, 'MOHD AKMAL BIN MOHD AZMER', 'mohd_akmal@uptm.edu.my', 'lect006', 'lecturer', '2025-11-07 05:58:02'),
(15, 'NOR HAFIZA ABD SAMAD', 'hafiza@uptm.edy.my', 'lect007', 'lecturer', '2025-11-07 05:58:02'),
(16, 'RUKHIYAH BINTI ADNAN', 'rukhiyah@uptm.edu.my', 'lect008', 'lecturer', '2025-11-07 05:58:02'),
(17, 'SITI FAJAR BINTI JALAL', 'siti_fajar@uptm.edu.my', 'lect009', 'lecturer', '2025-11-07 05:58:02'),
(18, 'MUHAMMAD BIN AMRAN', 'muhammad@uptm.edu.my', 'lect010', 'lecturer', '2025-11-07 05:58:02'),
(19, 'FARAH FARZANA BINTI ABDUL AZIZ', 'farah_aziz@uptm.edu.my', 'lect011', 'lecturer', '2025-11-07 05:58:02'),
(20, 'NORHASIAH BINTI MOHD AKHIR', 'norhasiah@uptm.edu.my', 'lect012', 'lecturer', '2025-11-07 05:58:02'),
(21, 'SITI ROBAYA BINTI JANTAN', 'robaya@uptm.edu.my', 'lect013', 'lecturer', '2025-11-07 05:58:02'),
(22, 'WAN ASIAH WAN MUHAMMAD TAHIR', 'wanasiah@uptm.edu.my', 'lect014', 'lecturer', '2025-11-07 05:58:02'),
(23, 'WAN NOR ASNIDA BT. WAN JUSOH', 'wnasnida@uptm.edu.my', 'lect015', 'lecturer', '2025-11-07 05:58:02'),
(24, 'ZURINA BINTI JUSOH', 'zurinan@uptm.edu.my', 'lect016', 'lecturer', '2025-11-07 05:58:02'),
(25, 'DR. MARIANI BINTI MOHD DAHLAN', 'mariani@uptm.edu.my', 'lect017', 'lecturer', '2025-11-07 05:58:02'),
(26, 'ASLIMARIAH AHMAD', 'aslimariah@uptm.edu.my', 'lect018', 'lecturer', '2025-11-07 05:58:02'),
(27, 'DR. NOOR MAIZATULSHIMA BINTI MUHAMMAD SABRI', 'shimasabri@uptm.edu.my', 'lect019', 'lecturer', '2025-11-07 05:58:02'),
(28, 'HARLINAWATI BINTI ABDUL KADIR', 'harlinawati@uptm.edu.my', 'lect020', 'lecturer', '2025-11-07 05:58:02'),
(29, 'MOHAMAD NIZAM ADHAA BIN KAMARUDIN', 'nizamadhaa@uptm.edu.my', 'lect021', 'lecturer', '2025-11-07 05:58:02'),
(30, 'NOR AZURA BINTI SALLEH @ OMAR', 'norazura@uptm.edu.my', 'lect022', 'lecturer', '2025-11-07 05:58:02'),
(31, 'NURI SURINA BINTI ABDUL HALIM', 'nuri@uptm.edu.my', 'lect023', 'lecturer', '2025-11-07 05:58:02'),
(32, 'RAZNIDA BINTI ISA', 'raznida@uptm.edu.my', 'lect024', 'lecturer', '2025-11-07 05:58:02'),
(33, 'MUHAMMAD AMIN BIN MUSTAPA', 'aminmustapa16@gmail.com', 'lect025', 'lecturer', '2025-11-07 05:58:02'),
(34, 'SHARIFAH NADIA BINTI SYED KHASTUDIN', 'sh_nadia@uptm.edu.my', 'lect026', 'lecturer', '2025-11-07 05:58:02'),
(35, 'NORFAZLINA BINTI JOHAR', 'norfazlina@uptm.edu.my', 'lect027', 'lecturer', '2025-11-07 05:58:02'),
(36, 'DR. NADIAH BINTI YUSOF', 'nadiah_y@uptm.edu.my', 'lect026', 'lecturer', '2025-11-08 01:40:09'),
(37, 'JIHADAH BINTI AHMAD', 'jihadah@uptm.edu.my', 'lect027', 'lecturer', '2025-11-08 01:40:09'),
(38, 'KHAIRATUL ALYANI BINTI BADARI', 'khairatul_a@uptm.edu.my', 'lect028', 'lecturer', '2025-11-08 01:40:09'),
(39, 'NOR ZAKIAH LAMIN', 'nzakiah@uptm.edu.my', 'lect029', 'lecturer', '2025-11-08 01:40:09'),
(40, 'NUR AFINI NATRAH BINTI MOHD ASHRIL', 'nurafini@uptm.edu.my', 'lect030', 'lecturer', '2025-11-08 01:40:09'),
(41, 'NURULL QURRAISYA NADIYYA BINTI MD KHAIR', 'nadiyya@uptm.edu.my', 'lect031', 'lecturer', '2025-11-08 01:40:09'),
(42, 'TS. DR. AIRUDDIN BIN AHMAD', 'airuddin@uptm.edu.my', 'lect032', 'lecturer', '2025-11-08 01:40:09'),
(43, 'MOHD NOOR AFIQ BIN RAMLEE', 'noor_afiq@uptm.edu.my', 'lect033', 'lecturer', '2025-11-08 01:40:09'),
(44, 'AMIR AARIEFF BIN AMIR HUSSIN', 'amir@uptm.edu.my', 'lect034', 'lecturer', '2025-11-08 01:40:09'),
(45, 'DR. NASRAH BINTI HASSAN BASRI', 'nasrah@uptm.edu.my', 'lect035', 'lecturer', '2025-11-08 01:40:09'),
(46, 'FATANAH SYAZANA ZURAINE BINTI AHMAD', 'fatanah@uptm.edu.my', 'lect036', 'lecturer', '2025-11-08 01:40:09'),
(47, 'HAFIZZ AL-AMIRRUL BIN MOHD ZANIAL', 'hafizz@uptm.edu.my', 'lect037', 'lecturer', '2025-11-08 01:40:09'),
(48, 'MOHD FITRY BIN YAHYA', 'fitry@uptm.edu.my', 'lect038', 'lecturer', '2025-11-08 01:40:09'),
(49, 'NOORSUHAIDA BINTI KAMARUDIN', 'suhaida@uptm.edu.my', 'lect039', 'lecturer', '2025-11-08 01:40:09'),
(50, 'NUR AFRA BINTI TAIDIN', 'afra@uptm.edu.my', 'lect040', 'lecturer', '2025-11-08 01:40:09'),
(51, 'DR. NURSYAHIDA BINTI MOKHTAR', 'nursyahidahmokhtar@uptm.edu.my', 'lect041', 'lecturer', '2025-11-08 01:40:09'),
(52, 'SURIANA BINTI ISHAK', 'suriana@uptm.edu.my', 'lect042', 'lecturer', '2025-11-08 01:40:09'),
(53, 'EMI AMIELDA BT AHMAD MOKHTAR', 'amielda@uptm.edu.my', 'lect043', 'lecturer', '2025-11-08 01:40:09'),
(54, 'NOOR FARAH WAHIDA ABDUL RASHID', 'noor_farah@uptm.edu.my', 'lect044', 'lecturer', '2025-11-08 01:40:09'),
(55, 'HAZRINA BINTI TAJUDIN', 'hazrina@uptm.edu.my', 'lect045', 'lecturer', '2025-11-08 01:40:09'),
(56, 'NIK NUR SYAZREEN BINTI NIK ROHAIMI', 'nursyazreen@uptm.edu.my', 'lect046', 'lecturer', '2025-11-08 01:40:09'),
(57, 'SYAHIRAH BINTI ABDUL KADIR', 'syahirah_ak@uptm.edu.my', 'lect047', 'lecturer', '2025-11-08 01:40:09'),
(58, 'MOHD AZHADZ AIDIL BIN DANNY', 'KL2304013020@student.uptm.edu.my', 'stud3020', 'student', '2025-11-08 02:43:22'),
(59, 'MUHAMMAD FIKRI BIN MOHD SABRI', 'KL2304013009@student.uptm.edu.my', 'stud3009', 'student', '2025-11-08 02:43:22'),
(60, 'MOHAMAD KHAIRIZ BIN ZAIDIN', 'KL2304013599@student.uptm.edu.my', 'stud3599', 'student', '2025-11-08 02:43:22'),
(61, 'MUHAMMAD ALIF FAHIMI BIN MOHD WADI', 'KL2311015358@student.uptm.edu.my', 'stud5358', 'student', '2025-11-08 02:43:22'),
(62, 'AFIQ BIN MOHD SHAROM', 'KL2311015247@student.uptm.edu.my', 'stud5247', 'student', '2025-11-08 02:43:22'),
(63, 'MUHAMMAD DANIEL LUQMAN BIN TAJUDDIN', 'KL2311015245@student.uptm.edu.my', 'stud5245', 'student', '2025-11-08 02:43:22'),
(64, 'NUR AIN BATRISYIA BINTI MANSOR', 'KL2311015243@student.uptm.edu.my', 'stud5243', 'student', '2025-11-08 02:43:22'),
(65, 'ABDUL HANNAN BIN MOHD SANI', 'KL2311015239@student.uptm.edu.my', 'stud5239', 'student', '2025-11-08 02:43:22'),
(66, 'MUHAMMAD AIMAN HAKIM BIN MUHAMMAD REDZA', 'KL2311015233@student.uptm.edu.my', 'stud5233', 'student', '2025-11-08 02:43:22'),
(67, 'NUR ARINA BINTI ABDUL RASHID', 'KL2311015235@student.uptm.edu.my', 'stud5235', 'student', '2025-11-08 02:43:22'),
(68, 'MOHAMAD AMIRUL ASRI BIN AZMI', 'KL2311015241@student.uptm.edu.my', 'stud5241', 'student', '2025-11-08 02:43:22'),
(69, 'MUHAMMAD NUQMAN HAKIMI BIN MOHAMAD YASIR', 'KL2311015237@student.uptm.edu.my', 'stud5237', 'student', '2025-11-08 02:43:22'),
(70, 'NUR ATHIRAH BINTI NOOR ZAINAL', 'KL2311015232@student.uptm.edu.my', 'stud5232', 'student', '2025-11-08 02:43:22'),
(71, 'NUR BATISHA EDRINA BINTI MOHAMAD NIZAM', 'KL2311015238@student.uptm.edu.my', 'stud5238', 'student', '2025-11-08 02:43:22'),
(72, 'MOHAMAD IRFAN BIN MOHAMED AZWAN', 'KL2311015251@student.uptm.edu.my', 'stud5251', 'student', '2025-11-08 02:43:22'),
(73, 'MUHAMMAD HAKIM BIN SUHAIMI', 'KL2311015250@student.uptm.edu.my', 'stud5250', 'student', '2025-11-08 02:43:22');

-- --------------------------------------------------------

--
-- Structure for view `booking_view`
--
DROP TABLE IF EXISTS `booking_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `booking_view`  AS SELECT `b`.`booking_id` AS `booking_id`, `b`.`booking_date` AS `booking_date`, `b`.`time_start` AS `time_start`, `b`.`time_end` AS `time_end`, `b`.`subject_code` AS `subject_code`, `b`.`consult_mode` AS `consult_mode`, `b`.`remark` AS `remark`, `b`.`status` AS `status`, `b`.`created_at` AS `created_at`, `b`.`updated_at` AS `updated_at`, `s`.`user_id` AS `student_id`, `s`.`name` AS `student_name`, `s`.`email` AS `student_email`, `l`.`user_id` AS `lecturer_id`, `l`.`name` AS `lecturer_name`, `l`.`email` AS `lecturer_email` FROM ((`booking` `b` join `users` `s` on(`b`.`student_id` = `s`.`user_id`)) join `users` `l` on(`b`.`lecturer_id` = `l`.`user_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `lecturer`
--
DROP TABLE IF EXISTS `lecturer`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `lecturer`  AS SELECT `u`.`user_id` AS `id`, `u`.`name` AS `lecturer_name`, `u`.`email` AS `email`, coalesce(`l`.`faculty`,'FCOM') AS `department` FROM (`users` `u` left join `profile_lect` `l` on(`u`.`user_id` = `l`.`user_id`)) WHERE `u`.`role` = 'lecturer' ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `idx_booking_lect_date` (`lecturer_id`,`booking_date`,`status`),
  ADD KEY `idx_booking_student` (`student_id`);

--
-- Indexes for table `consultation_booking`
--
ALTER TABLE `consultation_booking`
  ADD PRIMARY KEY (`booking_id`);

--
-- Indexes for table `lecturer_slot_status`
--
ALTER TABLE `lecturer_slot_status`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_slot` (`lecturer_name`,`booking_date`,`time_start`,`time_end`),
  ADD KEY `idx_lect_date` (`lecturer_name`,`booking_date`);

--
-- Indexes for table `lecturer_timetable`
--
ALTER TABLE `lecturer_timetable`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_lect_day` (`lecturer_id`,`day`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notif_id`),
  ADD KEY `idx_notif_user` (`user_id`,`is_read`),
  ADD KEY `notifications_ibfk_2` (`related_booking_id`);

--
-- Indexes for table `profile_lect`
--
ALTER TABLE `profile_lect`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `profile_stud`
--
ALTER TABLE `profile_stud`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consultation_booking`
--
ALTER TABLE `consultation_booking`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `lecturer_slot_status`
--
ALTER TABLE `lecturer_slot_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `lecturer_timetable`
--
ALTER TABLE `lecturer_timetable`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notif_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `profile_lect`
--
ALTER TABLE `profile_lect`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `profile_stud`
--
ALTER TABLE `profile_stud`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`lecturer_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `lecturer_timetable`
--
ALTER TABLE `lecturer_timetable`
  ADD CONSTRAINT `lecturer_timetable_ibfk_1` FOREIGN KEY (`lecturer_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`related_booking_id`) REFERENCES `consultation_booking` (`booking_id`) ON DELETE SET NULL;

--
-- Constraints for table `profile_lect`
--
ALTER TABLE `profile_lect`
  ADD CONSTRAINT `profile_lect_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `profile_stud`
--
ALTER TABLE `profile_stud`
  ADD CONSTRAINT `profile_stud_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
