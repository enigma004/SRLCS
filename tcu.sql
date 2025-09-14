-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 14, 2025 at 04:21 PM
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
-- Database: `tcu`
--

-- --------------------------------------------------------

--
-- Table structure for table `student_grades`
--

CREATE TABLE `student_grades` (
  `id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `date_added` date NOT NULL,
  `grade_period` enum('MidTerm','Finals') NOT NULL,
  `course_section` varchar(100) NOT NULL,
  `schedule` varchar(100) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `instructor` varchar(100) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `student_name` varchar(255) NOT NULL,
  `attendance_records` text NOT NULL,
  `attendance_date` varchar(200) NOT NULL,
  `present_count` int(11) NOT NULL DEFAULT 0,
  `late_count` int(11) NOT NULL DEFAULT 0,
  `absent_count` int(11) NOT NULL DEFAULT 0,
  `total_attendance` int(11) NOT NULL DEFAULT 0,
  `attendance_status` varchar(20) NOT NULL,
  `quiz_scores` text DEFAULT NULL,
  `assignment_score` text DEFAULT NULL,
  `recitation_score` text DEFAULT NULL,
  `behavior_score` decimal(5,2) DEFAULT NULL,
  `major_exam_score` decimal(5,2) DEFAULT NULL,
  `total_grade` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_grades`
--

INSERT INTO `student_grades` (`id`, `subject`, `date_added`, `grade_period`, `course_section`, `schedule`, `academic_year`, `instructor`, `student_id`, `student_name`, `attendance_records`, `attendance_date`, `present_count`, `late_count`, `absent_count`, `total_attendance`, `attendance_status`, `quiz_scores`, `assignment_score`, `recitation_score`, `behavior_score`, `major_exam_score`, `total_grade`, `created_at`, `updated_at`) VALUES
(1, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00395', 'Mark Jonas Acquiat', '[\"A\",\" P\"]', '', 1, 0, 1, 2, '', '[\"90\",\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 88.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(2, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00401', 'Merry Mae Aljas', '[\"P\",\" A\"]', '', 1, 0, 1, 2, '', '[\"92\",\"92\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 88.40, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(3, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00418', 'Madel Amarante', '[\"A\",\" P\"]', '', 1, 0, 1, 2, '', '[\"90\",\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 88.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(4, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00449', 'Lei Benedict Arzadon', '[\"P\",\" A\"]', '', 1, 0, 1, 2, '', '[\"90\",\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 88.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(5, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00455', 'John Killua Baldonza', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 5.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(6, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00464', 'Russell Shane Benedito', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(7, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00474', 'Angelo Bracer', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(8, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00482', 'John Carlo Cabique', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(9, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00490', 'Maria Angelica Carlos', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(10, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00495', 'Bernadette Cruz', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(11, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00521', 'James Kendrick Decena', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(12, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00546', 'Jan Harold Dionela', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(13, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00569', 'Jericho Miguel Fernandez', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(14, 'DATA ANALYTICS', '2025-02-25', 'MidTerm', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00607', 'Terrence Jordan Loteyro', '[\"\",\" \"]', '', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:40:47'),
(15, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00395', 'Mark Jonas Acquiat', '[\"P\"]', '', 1, 0, 0, 1, 'OK', '[\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 90.50, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(16, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00401', 'Merry Mae Aljas', '[\"P\"]', '', 1, 0, 0, 1, 'OK', '[\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 90.50, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(17, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00418', 'Madel Amarante', '[\"P\"]', '', 1, 0, 0, 1, 'OK', '[\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 90.50, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(18, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00449', 'Lei Benedict Arzadon', '[\"P\"]', '', 1, 0, 0, 1, 'OK', '[\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 90.50, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(19, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00455', 'John Killua Baldonza', '[\"P\"]', '', 1, 0, 0, 1, 'OK', '[\"90\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 90.50, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(20, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00464', 'Russell Shane Benedito', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(21, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00474', 'Angelo Bracer', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(22, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00482', 'John Carlo Cabique', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(23, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00490', 'Maria Angelica Carlos', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(24, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00495', 'Bernadette Cruz', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(25, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00521', 'James Kendrick Decena', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(26, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00546', 'Jan Harold Dionela', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(27, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00569', 'Jericho Miguel Fernandez', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(28, 'DATA ANALYTICS', '2025-02-25', 'Finals', 'IS-B2021', 'tth', '2023-2024', 'TJ Tejano', '21-00607', 'Terrence Jordan Loteyro', '[\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-02-25 13:37:13', '2025-02-25 14:41:32'),
(113, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00395', 'Mark Jonas Acquiat', '[\"P\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 1, '', '[\"50\",\"90\"]', '[\"50\",\"60\",\"70\"]', '[\"100\"]', 100.00, 100.00, 85.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(114, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00401', 'Merry Mae Aljas', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(115, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00418', 'Madel Amarante', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(116, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00449', 'Lei Benedict Arzadon', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(117, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00455', 'John Killua Baldonza', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(118, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00464', 'Russell Shane Benedito', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(119, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00474', 'Angelo Bracer', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(120, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00482', 'John Carlo Cabique', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(121, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00490', 'Maria Angelica Carlos', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(122, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00495', 'Bernadette Cruz', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(123, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00521', 'James Kendrick Decena', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(124, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00546', 'Jan Harold Dionela', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(125, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00569', 'Jericho Miguel Fernandez', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(126, 'Capstone Project 2', '2025-09-14', 'MidTerm', 'IS-B2021', 'M, W, F', '2023-2024', 'Nina Bacolod', '21-00607', 'Terrence Jordan Loteyro', '[\"\",\"\",\"\"]', '[\"\",\"\",\"\"]', 0, 0, 0, 0, '', '[\"\",\"\"]', '[\"\",\"\",\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 11:58:48', '2025-09-14 13:47:12'),
(141, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00395', 'Mark Jonas Acquiat', '[\"P\",\"A\",\"A\",\"A\",\"A\"]', '', 1, 0, 4, 5, 'WARNING', '[\"89\"]', '[\"90\"]', '[\"90\"]', 90.00, 90.00, 86.30, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(142, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00401', 'Merry Mae Aljas', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(143, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00418', 'Madel Amarante', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(144, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00449', 'Lei Benedict Arzadon', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(145, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00455', 'John Killua Baldonza', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(146, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00464', 'Russell Shane Benedito', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(147, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00474', 'Angelo Bracer', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(148, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00482', 'John Carlo Cabique', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(149, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00490', 'Maria Angelica Carlos', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(150, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00495', 'Bernadette Cruz', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(151, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00521', 'James Kendrick Decena', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(152, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00546', 'Jan Harold Dionela', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(153, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00569', 'Jericho Miguel Fernandez', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10'),
(154, 'Capstone Project 2', '2025-09-14', 'Finals', 'IS-B2021', 'F', '2023-2024', 'Nina Bacolod', '21-00607', 'Terrence Jordan Loteyro', '[\"\",\"\",\"\",\"\",\"\"]', '', 0, 0, 0, 0, '', '[\"\"]', '[\"\"]', '[\"\"]', 0.00, 0.00, 0.00, '2025-09-14 12:07:43', '2025-09-14 12:10:10');

-- --------------------------------------------------------

--
-- Table structure for table `tblabsences`
--

CREATE TABLE `tblabsences` (
  `absenceid` bigint(20) NOT NULL,
  `subjid` varchar(255) NOT NULL,
  `abs_no` varchar(255) NOT NULL,
  `dt_absences` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblabsences`
--

INSERT INTO `tblabsences` (`absenceid`, `subjid`, `abs_no`, `dt_absences`) VALUES
(1, '17', '4', '2025-01-03 00:47:26'),
(2, '17', '4', '2025-01-07 13:17:48'),
(3, '17', '4', '2025-01-07 13:30:13'),
(4, '17', '4', '2025-01-07 13:30:34'),
(5, '17', '4', '2025-01-07 13:31:32'),
(6, '17', '4', '2025-01-07 13:47:40'),
(7, '17', '4', '2025-01-07 14:02:00'),
(8, '17', '4', '2025-01-07 14:02:29'),
(9, '19', '4', '2025-01-16 08:47:43');

-- --------------------------------------------------------

--
-- Table structure for table `tblcomponents`
--

CREATE TABLE `tblcomponents` (
  `componentsid` bigint(20) NOT NULL,
  `subject_idd` varchar(255) NOT NULL,
  `attendance` varchar(255) NOT NULL,
  `quizzes` varchar(255) NOT NULL,
  `assignment` varchar(255) NOT NULL,
  `recitation` varchar(255) NOT NULL,
  `behavior` varchar(255) NOT NULL,
  `major_exam` varchar(255) NOT NULL,
  `dt_components` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcomponents`
--

INSERT INTO `tblcomponents` (`componentsid`, `subject_idd`, `attendance`, `quizzes`, `assignment`, `recitation`, `behavior`, `major_exam`, `dt_components`) VALUES
(1, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(2, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(3, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(4, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(5, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(6, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(7, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(8, '17', '5', '20', '30', '10', '5', '30', '2025-02-06 04:40:34'),
(9, '19', '5', '20', '10', '10', '5', '50', '2025-02-06 10:05:53');

-- --------------------------------------------------------

--
-- Table structure for table `tblfinalgrade`
--

CREATE TABLE `tblfinalgrade` (
  `finalgradeid` bigint(20) NOT NULL,
  `sbjid` varchar(255) NOT NULL,
  `studid` varchar(255) NOT NULL,
  `finalgrade` varchar(255) NOT NULL,
  `equiv` varchar(255) NOT NULL,
  `dt_final` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblfinalgrade`
--

INSERT INTO `tblfinalgrade` (`finalgradeid`, `sbjid`, `studid`, `finalgrade`, `equiv`, `dt_final`) VALUES
(1, '17', '21-00395', '7.5', '5.00', '2025-01-14 17:24:35'),
(2, '17', '21-00401', '31.5', '5.00', '2025-01-14 17:24:35'),
(3, '17', '21-00418', '1.5', '5.00', '2025-01-14 17:24:35'),
(4, '17', '21-00482', '1.5', '5.00', '2025-01-05 23:57:31'),
(5, '17', '21-00490', '1.5', '5.00', '2025-01-05 23:57:31'),
(6, '17', '21-00495', '1.5', '5.00', '2025-01-05 23:57:31'),
(7, '17', '21-00546', '5.25', '5.00', '2025-01-14 17:24:35'),
(8, '17', '21-00607', '1.5', '5.00', '2025-01-05 23:57:31'),
(9, '17', '21-00449', '1.5', '5.00', '2025-01-05 23:57:31'),
(10, '17', '21-00464', '1.5', '5.00', '2025-01-05 23:57:31'),
(11, '17', '21-00455', '1.5', '5.00', '2025-01-05 23:57:31'),
(12, '17', '21-00474', '1.5', '5.00', '2025-01-05 23:57:31'),
(13, '17', '21-00521', '1.5', '5.00', '2025-01-05 23:57:31'),
(14, '17', '21-00569', '1.5', '5.00', '2025-01-05 23:57:31'),
(15, '17', '21-00669', '1.5', '5.00', '2025-01-05 23:57:31');

-- --------------------------------------------------------

--
-- Table structure for table `tblgradingsystem`
--

CREATE TABLE `tblgradingsystem` (
  `gradingid` bigint(20) NOT NULL,
  `subjectidd` varchar(255) NOT NULL,
  `midterm` varchar(255) NOT NULL,
  `finals` varchar(255) NOT NULL,
  `dt_grading` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblgradingsystem`
--

INSERT INTO `tblgradingsystem` (`gradingid`, `subjectidd`, `midterm`, `finals`, `dt_grading`) VALUES
(1, '17', '50', '50', '2025-01-07 14:08:06'),
(2, '19', '50', '50', '2025-01-16 08:47:43');

-- --------------------------------------------------------

--
-- Table structure for table `tbltransmu`
--

CREATE TABLE `tbltransmu` (
  `transmuid` bigint(20) NOT NULL,
  `id_subject` varchar(255) NOT NULL,
  `times` varchar(255) NOT NULL,
  `plus` varchar(255) NOT NULL,
  `dt_transmu` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbltransmu`
--

INSERT INTO `tbltransmu` (`transmuid`, `id_subject`, `times`, `plus`, `dt_transmu`) VALUES
(1, '17', '40', '60', '2025-01-03 00:47:26'),
(2, '17', '40', '60', '2025-01-07 13:17:48'),
(3, '17', '40', '60', '2025-01-07 13:30:13'),
(4, '17', '40', '60', '2025-01-07 13:30:34'),
(5, '17', '40', '60', '2025-01-07 13:31:32'),
(6, '17', '40', '60', '2025-01-07 13:47:40'),
(7, '17', '40', '60', '2025-01-07 14:02:00'),
(8, '17', '40', '60', '2025-01-07 14:02:29'),
(9, '19', '60', '40', '2025-01-16 08:47:43');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_announcement`
--

CREATE TABLE `tbl_announcement` (
  `announcement_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `content` varchar(1000) NOT NULL,
  `media` varchar(250) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `status` varchar(50) NOT NULL,
  `date_entry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_announcement`
--

INSERT INTO `tbl_announcement` (`announcement_id`, `title`, `content`, `media`, `date`, `status`, `date_entry`) VALUES
(2, 'Grade 12 Seminar', 'Sample Description', '1757845946_strosecatholic.jfif', NULL, 'Active', '2025-09-14 18:11:03');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_attendance`
--

CREATE TABLE `tbl_attendance` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `class_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `professor_id` varchar(50) NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('present','late','absent') NOT NULL DEFAULT 'absent',
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_class`
--

CREATE TABLE `tbl_class` (
  `id` int(11) NOT NULL,
  `course` varchar(25) NOT NULL,
  `year` varchar(25) NOT NULL,
  `section` varchar(25) NOT NULL,
  `sem` varchar(25) NOT NULL,
  `sy_id` int(11) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_class`
--

INSERT INTO `tbl_class` (`id`, `course`, `year`, `section`, `sem`, `sy_id`, `date_created`, `date_updated`) VALUES
(15, 'IS', '4', 'B2021', 'First Semester', 4, '2024-11-25 00:00:15', '2024-11-24 16:00:15'),
(19, 'IS', '2', 'F2025', 'First Semester', 4, '2024-12-07 17:24:25', '2024-12-07 09:24:25'),
(20, 'STEM', '1', 'a', 'Second Semester', 4, '2025-09-14 21:34:07', '2025-09-14 14:05:10');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_class_students`
--

CREATE TABLE `tbl_class_students` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `class_id` int(11) NOT NULL,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp(),
  `date_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_class_students`
--

INSERT INTO `tbl_class_students` (`id`, `student_id`, `class_id`, `date_created`, `date_updated`) VALUES
(19, '21-00395', 15, '2024-12-09 16:48:20', '2024-12-09 16:48:20'),
(20, '21-00401', 15, '2024-12-09 16:48:22', '2024-12-09 16:48:22'),
(21, '21-00418', 15, '2024-12-09 16:48:26', '2024-12-09 16:48:26'),
(22, '21-00482', 15, '2024-12-09 18:48:05', '2024-12-09 18:48:05'),
(23, '21-00490', 15, '2024-12-09 18:51:06', '2024-12-09 18:51:06'),
(24, '21-00495', 15, '2024-12-09 18:57:39', '2024-12-09 18:57:39'),
(25, '21-00546', 15, '2024-12-09 19:16:52', '2024-12-09 19:16:52'),
(26, '21-00607', 15, '2024-12-09 19:25:50', '2024-12-09 19:25:50'),
(27, '21-00449', 15, '2024-12-09 19:41:39', '2024-12-09 19:41:39'),
(28, '21-00464', 15, '2024-12-10 00:20:52', '2024-12-10 00:20:52'),
(29, '21-00455', 15, '2024-12-10 00:26:52', '2024-12-10 00:26:52'),
(30, '21-00474', 15, '2024-12-10 01:56:23', '2024-12-10 01:56:23'),
(31, '21-00521', 15, '2024-12-10 02:50:21', '2024-12-10 02:50:21'),
(33, '21-00569', 15, '2024-12-10 04:18:44', '2024-12-10 04:18:44'),
(34, '21-00669', 19, '2024-12-10 05:41:15', '2025-01-09 07:51:06');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_grade`
--

CREATE TABLE `tbl_grade` (
  `id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `advisory_id` int(11) NOT NULL,
  `grade_type` enum('midterm','finals') NOT NULL,
  `attendance` decimal(5,2) NOT NULL,
  `quizzes` decimal(5,2) NOT NULL,
  `assignments` decimal(5,2) NOT NULL,
  `recitation` decimal(5,2) NOT NULL,
  `behavior` decimal(5,2) NOT NULL,
  `major_exam` decimal(5,2) NOT NULL,
  `midterm_grade` decimal(5,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_grade`
--

INSERT INTO `tbl_grade` (`id`, `class_id`, `student_id`, `subject_id`, `advisory_id`, `grade_type`, `attendance`, `quizzes`, `assignments`, `recitation`, `behavior`, `major_exam`, `midterm_grade`, `created_at`) VALUES
(32, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 18:28:06'),
(33, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 18:28:06'),
(34, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 18:28:06'),
(35, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 18:48:35'),
(36, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 18:48:35'),
(37, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 18:48:35'),
(38, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 18:48:35'),
(39, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 18:51:32'),
(40, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 18:51:32'),
(41, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 18:51:32'),
(42, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 18:51:32'),
(43, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 18:51:32'),
(44, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 18:58:13'),
(45, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 18:58:13'),
(46, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 18:58:13'),
(47, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 18:58:13'),
(48, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 18:58:13'),
(49, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 18:58:13'),
(50, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 19:17:17'),
(51, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 19:17:17'),
(52, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 19:17:17'),
(53, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 19:17:17'),
(54, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 19:17:17'),
(55, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 19:17:17'),
(56, 15, '21-00546', 0, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-09 19:17:17'),
(57, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 19:27:39'),
(58, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 19:27:39'),
(59, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 19:27:39'),
(60, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 19:27:39'),
(61, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 19:27:39'),
(62, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 19:27:39'),
(63, 15, '21-00546', 0, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-09 19:27:39'),
(64, 15, '21-00607', 0, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 3.00, 29.00, 82.00, '2024-12-09 19:27:39'),
(65, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 19:28:09'),
(66, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 19:28:09'),
(67, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 19:28:09'),
(68, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 19:28:09'),
(69, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 19:28:09'),
(70, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 19:28:09'),
(71, 15, '21-00546', 0, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-09 19:28:09'),
(72, 15, '21-00607', 0, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 3.00, 29.00, 82.00, '2024-12-09 19:28:09'),
(73, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 19:28:22'),
(74, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 19:28:22'),
(75, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 19:28:22'),
(76, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 19:28:22'),
(77, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 19:28:22'),
(78, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 19:28:22'),
(79, 15, '21-00546', 0, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-09 19:28:22'),
(80, 15, '21-00607', 0, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 3.00, 29.00, 82.00, '2024-12-09 19:28:22'),
(81, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 19:42:19'),
(82, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 19:42:19'),
(83, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 19:42:19'),
(84, 15, '21-00449', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 28.00, 86.00, '2024-12-09 19:42:19'),
(85, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 19:42:19'),
(86, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 19:42:19'),
(87, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 19:42:19'),
(88, 15, '21-00546', 0, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-09 19:42:19'),
(89, 15, '21-00607', 0, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 3.00, 29.00, 82.00, '2024-12-09 19:42:19'),
(90, 15, '21-00395', 0, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-09 19:42:45'),
(91, 15, '21-00401', 0, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-09 19:42:45'),
(92, 15, '21-00418', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-09 19:42:45'),
(93, 15, '21-00449', 0, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 28.00, 86.00, '2024-12-09 19:42:45'),
(94, 15, '21-00482', 0, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-09 19:42:45'),
(95, 15, '21-00490', 0, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-09 19:42:45'),
(96, 15, '21-00495', 0, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-09 19:42:45'),
(97, 15, '21-00546', 0, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-09 19:42:45'),
(98, 15, '21-00607', 0, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 3.00, 29.00, 82.00, '2024-12-09 19:42:45'),
(99, 15, '21-00395', 17, 34, 'midterm', 15.00, 15.00, 25.00, 10.00, 5.00, 30.00, 100.00, '2024-12-10 00:23:32'),
(100, 15, '21-00401', 17, 34, 'midterm', 14.00, 13.00, 20.00, 7.00, 3.00, 25.00, 82.00, '2024-12-10 00:23:32'),
(101, 15, '21-00418', 17, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 27.00, 85.00, '2024-12-10 00:23:32'),
(102, 15, '21-00449', 17, 34, 'midterm', 13.00, 13.00, 20.00, 8.00, 4.00, 28.00, 86.00, '2024-12-10 00:23:32'),
(103, 15, '21-00464', 17, 34, 'midterm', 14.00, 13.00, 17.00, 10.00, 4.00, 27.00, 85.00, '2024-12-10 00:23:32'),
(104, 15, '21-00482', 17, 34, 'midterm', 15.00, 13.00, 20.00, 8.00, 4.00, 26.00, 86.00, '2024-12-10 00:23:32'),
(105, 15, '21-00490', 17, 34, 'midterm', 15.00, 15.00, 20.00, 8.00, 4.00, 28.00, 90.00, '2024-12-10 00:23:32'),
(106, 15, '21-00495', 17, 34, 'midterm', 15.00, 15.00, 15.00, 2.00, 3.00, 27.00, 77.00, '2024-12-10 00:23:32'),
(107, 15, '21-00546', 17, 34, 'midterm', 15.00, 14.00, 14.00, 4.00, 2.00, 30.00, 79.00, '2024-12-10 00:23:32'),
(108, 15, '21-00607', 17, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 3.00, 29.00, 82.00, '2024-12-10 00:23:32'),
(109, 15, '21-00455', 17, 34, 'midterm', 14.00, 14.00, 20.00, 7.00, 3.00, 29.00, 87.00, '2024-12-10 00:27:18'),
(110, 15, '21-00474', 17, 34, 'midterm', 10.00, 13.00, 20.00, 7.00, 4.00, 27.00, 81.00, '2024-12-10 01:56:52'),
(111, 15, '21-00521', 17, 34, 'midterm', 15.00, 15.00, 15.00, 5.00, 5.00, 30.00, 85.00, '2024-12-10 02:57:26');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_grades1`
--

CREATE TABLE `tbl_grades1` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `category` varchar(50) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `score` decimal(10,2) NOT NULL,
  `total_points` decimal(10,2) NOT NULL,
  `date_added` date NOT NULL,
  `grade_period` varchar(20) NOT NULL,
  `finalized_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_grades1`
--

INSERT INTO `tbl_grades1` (`id`, `student_id`, `category`, `title`, `score`, `total_points`, `date_added`, `grade_period`, `finalized_by`, `created_at`) VALUES
(29, '2', 'attendance', NULL, 100.00, 100.00, '2025-01-16', 'MIDTERM', 34, '2025-01-16 08:54:34'),
(30, '2', 'quiz', NULL, 100.00, 100.00, '2025-01-16', 'MIDTERM', 34, '2025-01-16 08:54:34'),
(31, '2', 'assignment', NULL, 100.00, 100.00, '2025-01-16', 'MIDTERM', 34, '2025-01-16 08:54:34'),
(32, '2', 'major_exam', NULL, 100.00, 100.00, '2025-01-16', 'MIDTERM', 34, '2025-01-16 08:54:34');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_notes`
--

CREATE TABLE `tbl_notes` (
  `id` int(11) NOT NULL,
  `prof_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `note` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `sender_type` enum('professor','student') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_notes`
--

INSERT INTO `tbl_notes` (`id`, `prof_id`, `student_id`, `note`, `created_at`, `updated_at`, `sender_type`) VALUES
(138, 2, NULL, 'asdasdsa', '2024-11-13 15:41:23', '2024-11-13 15:41:23', 'professor'),
(139, 2, NULL, 'asdasdsa', '2024-11-13 15:41:32', '2024-11-13 15:41:32', 'professor'),
(140, 33, NULL, 'THESIS DEFENDED!!!!!!!!!! <3', '2024-12-05 05:47:43', '2024-12-05 05:47:43', 'professor');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_professor`
--

CREATE TABLE `tbl_professor` (
  `id` int(11) NOT NULL,
  `prof_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_professor`
--

INSERT INTO `tbl_professor` (`id`, `prof_id`, `class_id`, `subject_id`, `date_created`, `date_updated`) VALUES
(78, 32, 15, 19, '2025-01-16 16:41:48', '2025-01-16 08:41:48'),
(79, 34, 15, 17, '2025-01-16 16:41:53', '2025-01-16 08:41:53'),
(80, 33, 15, 18, '2025-02-06 10:02:56', '2025-02-06 10:02:56'),
(81, 39, 15, 18, '2025-09-14 19:50:26', '2025-09-14 11:50:26'),
(82, 40, 20, 19, '2025-09-14 21:37:45', '2025-09-14 13:37:45');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_result`
--

CREATE TABLE `tbl_result` (
  `id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `midterm` decimal(5,2) DEFAULT NULL,
  `finals` decimal(5,2) DEFAULT NULL,
  `result` decimal(5,2) DEFAULT NULL,
  `PostingDate` datetime DEFAULT current_timestamp(),
  `date_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('Passed','Failed','INC','UD','OD') NOT NULL DEFAULT 'Passed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_result`
--

INSERT INTO `tbl_result` (`id`, `class_id`, `student_id`, `midterm`, `finals`, `result`, `PostingDate`, `date_updated`, `status`) VALUES
(488, 0, '413', 78.00, 75.00, 2.75, '2024-11-29 15:19:59', '2024-11-29 07:40:02', 'Passed'),
(489, 0, '414', 94.00, 93.00, 1.50, '2024-11-29 15:20:25', '2024-11-29 07:20:25', 'Passed'),
(490, 0, '415', 85.00, 83.00, 2.25, '2024-11-29 15:22:57', '2024-11-29 07:22:57', 'Passed'),
(492, 0, '416', 73.00, 74.00, 5.00, '2024-11-29 16:03:45', '2024-11-29 08:03:45', 'Failed'),
(493, 0, '417', 75.00, 83.00, 2.50, '2024-12-08 17:22:19', '2024-12-08 09:22:19', 'Passed'),
(494, 0, '418', 83.00, 82.00, 2.25, '2024-12-08 17:22:38', '2024-12-08 09:22:38', 'Passed');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_student`
--

CREATE TABLE `tbl_student` (
  `id` int(11) NOT NULL,
  `id_no` varchar(25) NOT NULL,
  `advisory_id` int(11) NOT NULL,
  `student_id` varchar(25) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `mname` varchar(50) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `class_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_student`
--

INSERT INTO `tbl_student` (`id`, `id_no`, `advisory_id`, `student_id`, `lname`, `fname`, `mname`, `date_created`, `date_updated`, `class_id`) VALUES
(417, '', 71, '21-00395', 'Acquiat', 'Mark Jonas', 'R', '2024-12-07 17:57:07', '2024-12-07 09:57:07', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_subjects`
--

CREATE TABLE `tbl_subjects` (
  `id` int(11) NOT NULL,
  `subject_code` varchar(25) NOT NULL,
  `subject_name` varchar(50) NOT NULL,
  `units` int(11) NOT NULL,
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_subjects`
--

INSERT INTO `tbl_subjects` (`id`, `subject_code`, `subject_name`, `units`, `date_created`, `date_updated`) VALUES
(15, 'ELEC 5A', 'Business Intelligence', 3, '2024-11-03 20:22:58', '2024-11-03 12:22:58'),
(16, 'HC1 103', 'TECHNOPRENUERSHIP/E-COMMERCE', 3, '2024-11-03 20:23:11', '2024-11-03 12:23:11'),
(17, 'CC 111', 'DATA ANALYTICS', 3, '2024-11-03 20:23:22', '2024-11-24 15:55:37'),
(18, 'ELEC 6', 'IS INNVATION AND TECHNOLOGIES', 3, '2024-11-03 20:23:35', '2024-11-03 12:23:35'),
(19, 'CAP 102', 'Capstone Project 2', 3, '2024-11-03 20:23:48', '2024-11-03 12:23:48'),
(20, 'CC 110', 'CONTENT MANAGEMENT SYSTEM', 3, '2024-11-03 20:23:58', '2024-11-03 12:23:58');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sy`
--

CREATE TABLE `tbl_sy` (
  `id` int(11) NOT NULL,
  `school_year` varchar(10) NOT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'No'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_sy`
--

INSERT INTO `tbl_sy` (`id`, `school_year`, `status`) VALUES
(4, '2023-2024', 'No'),
(5, '2025-2026', 'Yes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tasks`
--

CREATE TABLE `tbl_tasks` (
  `id` int(11) NOT NULL,
  `prof_id` int(11) NOT NULL,
  `task_title` varchar(255) NOT NULL,
  `task_description` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('Pending','Completed') DEFAULT 'Pending',
  `assigned_to` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `task_date` date NOT NULL,
  `task_time` time NOT NULL,
  `task` text NOT NULL,
  `deadline` date DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_tasks`
--

INSERT INTO `tbl_tasks` (`id`, `prof_id`, `task_title`, `task_description`, `due_date`, `status`, `assigned_to`, `created_at`, `task_date`, `task_time`, `task`, `deadline`, `subject_id`) VALUES
(31, 34, '', NULL, NULL, 'Completed', NULL, '2024-11-29 21:20:57', '2024-11-30', '23:19:00', 'MIDTERM', '2024-12-01', 17),
(32, 32, '', NULL, NULL, 'Completed', NULL, '2025-09-14 13:43:21', '2025-09-14', '11:59:00', 'Assignment 1', '2025-09-17', 19);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_users`
--

CREATE TABLE `tbl_users` (
  `id` int(11) NOT NULL,
  `id_no` varchar(25) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `mname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `contact` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('student','professor','admin') NOT NULL DEFAULT 'student',
  `image` varchar(100) NOT NULL DEFAULT 'noprofil.jpg',
  `date_created` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_users`
--

INSERT INTO `tbl_users` (`id`, `id_no`, `fname`, `mname`, `lname`, `contact`, `email`, `password`, `role`, `image`, `date_created`, `date_updated`) VALUES
(1, '000', 'Admin', 'A', 'Admin', '11111111111', 'admin@gmail.com', '202cb962ac59075b964b07152d234b70', 'admin', 'noprofil.jpg', '2024-04-14 12:31:08', '2025-09-14 13:27:01'),
(2, '21-00395', 'Mark Jonas', 'R', 'Acquiat', '09152862731', 'mark.rances321@gmail.com', '202cb962ac59075b964b07152d234b70', 'student', 'Mark Jonas - 2025.09.14 - 02.52.38pm.png', '2024-10-04 21:19:19', '2025-09-14 12:52:38'),
(3, '21-00401', 'Merry Mae', 'F', 'Aljas', '1', 'sponge.mimae@gmail.com', '25f9e794323b453885f5181f1b624d0b', 'student', 'noprofil.jpg', '2024-10-04 21:20:16', '2024-10-04 13:20:16'),
(6, '21-00418', 'Madel', '', 'Amarante', '1', 'amarantedamz@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 21:40:16', '2024-10-04 13:40:16'),
(7, '21-00449', 'Lei Benedict', 'M', 'Arzadon', '1', 'leibndctarzadon@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 21:40:59', '2024-10-04 13:40:59'),
(8, '21-00455', 'John Killua', '', 'Baldonza', '1', 'kiluabaldonaza24@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 21:41:37', '2024-10-04 13:41:37'),
(9, '21-00464', 'Russell Shane', 'A', 'Benedito', '1', 'beneditoruzzell22@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 21:43:40', '2024-10-04 13:43:40'),
(10, '21-00474', 'Angelo', 'L', 'Bracer', '1', 'angelobracero35@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 21:44:10', '2024-10-04 13:44:10'),
(12, '21-00482', 'John Carlo', 'G', 'Cabique', '1', 'johncarlocabique@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:09:41', '2024-10-04 14:09:41'),
(13, '21-03299', 'Kimberly Kate', 'B', 'Canero', '1', 'katekat.canero123@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:10:22', '2024-10-04 14:14:34'),
(14, '21-00490', 'Maria Angelica', 'C', 'Carlos', '1', 'mrnglccarlos@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:23:13', '2024-10-04 14:23:13'),
(15, '21-00495', 'Bernadette', 'C', 'Cruz', '1', 'bernadettecruz90@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:23:38', '2024-10-04 14:23:38'),
(16, '21-05875', 'Mark Evan', 'C', 'Daguay', '1', 'markevandaguay@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:24:12', '2024-10-04 14:24:12'),
(17, '21-00521', 'James Kendrick', 'R', 'Decena', '1', 'jameskendrick@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:25:06', '2024-10-04 14:25:06'),
(18, '21-05362', 'Kayla May', 'D', 'De Mariano', '1', 'kaylamaydemariano@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:26:28', '2024-10-04 14:26:28'),
(19, ' 21-00537', 'Marlyn', 'E', 'Dela Cruz', '1', 'marlyndelacruz903@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:27:38', '2024-10-04 14:27:38'),
(20, '21-00546', 'Jan Harold', 'M', 'Dionela', '1', 'dionelajanharoldm@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:28:40', '2024-10-04 14:28:40'),
(21, '21-02880', 'Fabian', 'F', 'Leynard Andre', '1', 'fabianleynard@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:29:14', '2024-10-04 14:29:14'),
(22, '21-00569', 'Jericho Miguel', 'B', 'Fernandez', '1', 'jerichomiguelf@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:35:24', '2024-10-04 14:35:24'),
(23, '21-03581', 'Ralph Julien', 'G', 'Gonzales', '1', 'yenyen09gonzales@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:35:54', '2024-10-04 14:35:54'),
(24, '21-05913', 'Ferdie Jr', '', 'Jorge', '1', 'britishferdie@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:37:31', '2024-10-04 14:37:31'),
(25, '21-00604', 'Jhun Wendell', 'D', 'Laporteza', '1', 'jhunwendelllaporteza@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:37:57', '2024-10-04 14:37:57'),
(26, '21-00607', 'Terrence Jordan', 'S', 'Loteyro', '1', 'bangterrence16@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:38:21', '2024-10-04 14:38:21'),
(27, '21-00621', 'Rizalyn Joy', '', 'Rizalyn Joy', '1', 'rjoy031701@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:42:54', '2024-10-04 14:42:54'),
(28, '21-00627', 'Kristopher', '', 'Oliamot', '1', 'kristopheroliamot53@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:43:15', '2024-10-04 14:43:15'),
(29, '21-00669', 'Alexandra', 'L', 'Ramos', '1', 'alexandralarosaramos@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:43:42', '2024-10-04 14:43:42'),
(30, '21-04456', 'Miggy', 'F', 'Reyes', '1', 'miggyreyes214@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:44:13', '2024-10-04 14:44:13'),
(31, '21-00693', 'Erwin', 'S', 'Serato', '1', 'erwinserato17@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-04 22:44:49', '2024-10-04 14:44:49'),
(32, '111', 'Mingz', 'L', 'Longalong', '1', 'asdadsa@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'professor', 'noprofil.jpg', '2024-10-04 23:20:02', '2025-09-14 13:40:53'),
(33, '222', 'Mark', '', 'Constantino', '1', 'ssda@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'professor', 'noprofil.jpg', '2024-10-04 23:21:13', '2024-10-04 15:21:13'),
(34, '333', 'TJ', 'M', 'Tejano', '1', 'asdsa@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'professor', 'noprofil.jpg', '2024-10-04 23:21:55', '2024-10-04 15:21:55'),
(35, '444', 'Wilbert', '', 'Sabado', '1', 'wilbersabado@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'professor', 'noprofil.jpg', '2024-10-04 23:22:43', '2024-10-04 15:22:43'),
(36, '555', 'Jinky', 'B', 'Tumasis', '1', 'ASDSAD@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'professor', 'noprofil.jpg', '2024-10-04 23:23:27', '2024-10-04 15:23:27'),
(37, '666', 'Arlene', '', 'Pineda', '1', 'asdasda@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'professor', 'noprofil.jpg', '2024-10-04 23:24:19', '2024-10-04 15:24:19'),
(38, '12333', 'asdada', 'asdasdasda', 'dsadsadasdad', '111', 'asdadadasd@gmail.com', 'f5bb0c8de146c67b44babbf4e6584cc0', 'student', 'noprofil.jpg', '2024-10-24 20:43:15', '2024-10-24 12:43:15'),
(39, '358-2024', 'Mingz', 'L', 'Seminiano', '09123456789', 'mingz@gmail.com', '1906a8f5aa5dd864b616931495452a71', 'professor', 'noprofil.jpg', '2025-09-14 19:35:35', '2025-09-14 11:49:58'),
(40, '21-0891', 'Russel', '', 'Verdillo', '09123456789', 'verdillo@gmail.com', '1906a8f5aa5dd864b616931495452a71', 'professor', 'noprofil.jpg', '2025-09-14 21:32:05', '2025-09-14 13:32:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `student_grades`
--
ALTER TABLE `student_grades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_period` (`student_id`,`subject`,`grade_period`,`academic_year`,`course_section`);

--
-- Indexes for table `tblabsences`
--
ALTER TABLE `tblabsences`
  ADD PRIMARY KEY (`absenceid`);

--
-- Indexes for table `tblcomponents`
--
ALTER TABLE `tblcomponents`
  ADD PRIMARY KEY (`componentsid`);

--
-- Indexes for table `tblfinalgrade`
--
ALTER TABLE `tblfinalgrade`
  ADD PRIMARY KEY (`finalgradeid`);

--
-- Indexes for table `tblgradingsystem`
--
ALTER TABLE `tblgradingsystem`
  ADD PRIMARY KEY (`gradingid`);

--
-- Indexes for table `tbltransmu`
--
ALTER TABLE `tbltransmu`
  ADD PRIMARY KEY (`transmuid`);

--
-- Indexes for table `tbl_announcement`
--
ALTER TABLE `tbl_announcement`
  ADD PRIMARY KEY (`announcement_id`);

--
-- Indexes for table `tbl_attendance`
--
ALTER TABLE `tbl_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_attendance` (`student_id`,`class_id`,`subject_id`,`attendance_date`);

--
-- Indexes for table `tbl_class`
--
ALTER TABLE `tbl_class`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_class_students`
--
ALTER TABLE `tbl_class_students`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `tbl_grade`
--
ALTER TABLE `tbl_grade`
  ADD PRIMARY KEY (`id`),
  ADD KEY `class_id` (`class_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `prof_id` (`advisory_id`);

--
-- Indexes for table `tbl_grades1`
--
ALTER TABLE `tbl_grades1`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_notes`
--
ALTER TABLE `tbl_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prof_id` (`prof_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `tbl_professor`
--
ALTER TABLE `tbl_professor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_professor_id` (`id`);

--
-- Indexes for table `tbl_result`
--
ALTER TABLE `tbl_result`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_student_id` (`student_id`);

--
-- Indexes for table `tbl_student`
--
ALTER TABLE `tbl_student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_subjects`
--
ALTER TABLE `tbl_subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_subject_code` (`subject_code`);

--
-- Indexes for table `tbl_sy`
--
ALTER TABLE `tbl_sy`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_tasks`
--
ALTER TABLE `tbl_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `prof_id` (`prof_id`),
  ADD KEY `assigned_to` (`assigned_to`),
  ADD KEY `fk_subject_id` (`subject_id`);

--
-- Indexes for table `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `id_no` (`id_no`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `student_grades`
--
ALTER TABLE `student_grades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=197;

--
-- AUTO_INCREMENT for table `tblabsences`
--
ALTER TABLE `tblabsences`
  MODIFY `absenceid` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tblcomponents`
--
ALTER TABLE `tblcomponents`
  MODIFY `componentsid` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tblfinalgrade`
--
ALTER TABLE `tblfinalgrade`
  MODIFY `finalgradeid` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tblgradingsystem`
--
ALTER TABLE `tblgradingsystem`
  MODIFY `gradingid` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbltransmu`
--
ALTER TABLE `tbltransmu`
  MODIFY `transmuid` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbl_announcement`
--
ALTER TABLE `tbl_announcement`
  MODIFY `announcement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_attendance`
--
ALTER TABLE `tbl_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_class`
--
ALTER TABLE `tbl_class`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tbl_class_students`
--
ALTER TABLE `tbl_class_students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `tbl_grade`
--
ALTER TABLE `tbl_grade`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `tbl_grades1`
--
ALTER TABLE `tbl_grades1`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `tbl_notes`
--
ALTER TABLE `tbl_notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT for table `tbl_professor`
--
ALTER TABLE `tbl_professor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `tbl_result`
--
ALTER TABLE `tbl_result`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=495;

--
-- AUTO_INCREMENT for table `tbl_student`
--
ALTER TABLE `tbl_student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=418;

--
-- AUTO_INCREMENT for table `tbl_subjects`
--
ALTER TABLE `tbl_subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tbl_sy`
--
ALTER TABLE `tbl_sy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_tasks`
--
ALTER TABLE `tbl_tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `tbl_users`
--
ALTER TABLE `tbl_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_class_students`
--
ALTER TABLE `tbl_class_students`
  ADD CONSTRAINT `tbl_class_students_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `tbl_users` (`id_no`) ON DELETE CASCADE,
  ADD CONSTRAINT `tbl_class_students_ibfk_2` FOREIGN KEY (`class_id`) REFERENCES `tbl_class` (`id`);

--
-- Constraints for table `tbl_grade`
--
ALTER TABLE `tbl_grade`
  ADD CONSTRAINT `tbl_grade_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `tbl_class` (`id`),
  ADD CONSTRAINT `tbl_grade_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `tbl_users` (`id_no`),
  ADD CONSTRAINT `tbl_grade_ibfk_3` FOREIGN KEY (`advisory_id`) REFERENCES `tbl_users` (`id`);

--
-- Constraints for table `tbl_notes`
--
ALTER TABLE `tbl_notes`
  ADD CONSTRAINT `tbl_notes_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `tbl_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_tasks`
--
ALTER TABLE `tbl_tasks`
  ADD CONSTRAINT `fk_subject_id` FOREIGN KEY (`subject_id`) REFERENCES `tbl_subjects` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
