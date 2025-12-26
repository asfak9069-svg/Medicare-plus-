-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 21, 2025 at 11:13 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `medicare_plus`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `status` enum('pending','confirmed','completed','cancelled') DEFAULT 'pending',
  `reason` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`appointment_id`, `patient_id`, `doctor_id`, `appointment_date`, `appointment_time`, `status`, `reason`, `notes`, `created_at`) VALUES
(1, 1, 9, '2025-10-22', '17:00:00', 'cancelled', 'asddsg', NULL, '2025-10-19 10:14:34'),
(2, 1, 11, '2025-10-23', '16:30:00', 'confirmed', 'sdfg', NULL, '2025-10-19 10:33:35'),
(3, 1, 11, '2025-10-22', '17:00:00', 'pending', 'ef', NULL, '2025-10-21 08:30:42');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doctor_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `specialization_id` int(11) DEFAULT NULL,
  `qualification` text NOT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `consultation_fee` decimal(10,2) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT 0.00,
  `total_reviews` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doctor_id`, `user_id`, `first_name`, `last_name`, `specialization_id`, `qualification`, `experience_years`, `consultation_fee`, `phone`, `bio`, `profile_picture`, `rating`, `total_reviews`) VALUES
(1, 3, 'Sarah', 'Johnson', 1, 'MBBS, MD (Cardiology), FACC', 12, 1650.00, '+1-555-0101', 'Dr. Sarah Johnson is a board-certified cardiologist with over 12 years of experience in treating heart conditions. She specializes in preventive cardiology and non-invasive cardiac imaging.', NULL, 0.00, 0),
(2, 4, 'Michael', 'Chen', 2, 'MBBS, MD (Pediatrics)', 8, 1320.00, '+1-555-0102', 'Dr. Michael Chen is a compassionate pediatrician dedicated to providing comprehensive healthcare for children from infancy through adolescence. He has special interest in childhood allergies and asthma.', NULL, 0.00, 0),
(3, 5, 'Emily', 'Rodriguez', 3, 'MBBS, MS (Orthopedics), FAAOS', 15, 1980.00, '+1-555-0103', 'Dr. Emily Rodriguez is an experienced orthopedic surgeon specializing in sports medicine and joint replacement. She has performed over 500 successful surgeries.', NULL, 0.00, 0),
(4, 6, 'James', 'Wilson', 4, 'MBBS, MD (Dermatology)', 10, 1430.00, '+1-555-0104', 'Dr. James Wilson is a board-certified dermatologist with expertise in cosmetic dermatology, skin cancer treatment, and advanced laser procedures.', NULL, 0.00, 0),
(5, 7, 'Priya', 'Patel', 5, 'MBBS, MD (Neurology), DM', 14, 1760.00, '+1-555-0105', 'Dr. Priya Patel is a renowned neurologist specializing in stroke management, epilepsy, and movement disorders. She has published numerous research papers in international journals.', NULL, 0.00, 0),
(6, 8, 'Robert', 'Martinez', 7, 'MBBS, MD (Internal Medicine)', 18, 1100.00, '+1-555-0106', 'Dr. Robert Martinez is a highly experienced general physician providing comprehensive primary care services. He focuses on preventive medicine and chronic disease management.', NULL, 0.00, 0),
(7, 9, 'Lisa', 'Thompson', 8, 'MBBS, MD (OB/GYN)', 11, 1540.00, '+1-555-0107', 'Dr. Lisa Thompson is a compassionate OB/GYN with extensive experience in women\'s health, prenatal care, and minimally invasive gynecologic surgery.', NULL, 0.00, 0),
(8, 10, 'David', 'Kim', 9, 'MBBS, MS (ENT)', 9, 1375.00, '+1-555-0108', 'Dr. David Kim is an ENT specialist with expertise in sinus disorders, hearing loss, and head and neck surgery. He uses the latest endoscopic techniques.', NULL, 0.00, 0),
(9, 11, 'Amanda', 'Foster', 10, 'MBBS, MD (Psychiatry)', 13, 1595.00, '+1-555-0109', 'Dr. Amanda Foster is a board-certified psychiatrist specializing in anxiety disorders, depression, and cognitive behavioral therapy. She provides both medication management and psychotherapy.', NULL, 0.00, 0),
(10, 12, 'Christopher', 'Lee', 6, 'MBBS, MD (Radiology), FRCR', 16, 1485.00, '+1-555-0110', 'Dr. Christopher Lee is an expert radiologist with specialization in advanced imaging techniques including MRI, CT, and interventional radiology.', NULL, 0.00, 0),
(11, 13, 'qw', 'er', 8, 'MBBS', 12, 2441.97, '2222222222', '222222222222222222', NULL, 0.00, 0);

-- --------------------------------------------------------

--
-- Table structure for table `doctor_availability`
--

CREATE TABLE `doctor_availability` (
  `availability_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `is_available` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medical_reports`
--

CREATE TABLE `medical_reports` (
  `report_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `report_type` varchar(50) DEFAULT NULL,
  `report_title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `upload_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_reports`
--

INSERT INTO `medical_reports` (`report_id`, `patient_id`, `doctor_id`, `appointment_id`, `report_type`, `report_title`, `description`, `file_path`, `upload_date`) VALUES
(1, 1, 11, 2, 'ECG', 'ECG', 'Normal', '../uploads/medical_reports/report_1_1760892340.png', '2025-10-19 16:45:40');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `message_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`message_id`, `sender_id`, `receiver_id`, `subject`, `message`, `is_read`, `sent_at`) VALUES
(1, 2, 11, 'asdfgh', 'sdfghj,', 1, '2025-10-19 17:00:45'),
(2, 11, 2, 'Re: asdfgh', 'meet me in next session', 1, '2025-10-19 17:07:31');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `emergency_contact` varchar(20) DEFAULT NULL,
  `medical_history` text DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `user_id`, `first_name`, `last_name`, `date_of_birth`, `gender`, `phone`, `address`, `blood_group`, `emergency_contact`, `medical_history`, `profile_picture`) VALUES
(1, 2, 'sd', 'sd', '2004-10-15', 'male', '025555412', 'qwefvc', 'AB+', NULL, NULL, NULL),
(2, 14, 'asfak', 'aha', '2004-10-31', 'male', '0748556933', '', 'O+', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `base_price` decimal(10,2) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_id`, `service_name`, `category`, `description`, `base_price`, `duration_minutes`, `is_active`) VALUES
(1, 'General Consultation', 'Cardiology', 'Basic cardiac health checkup', 5500.00, 30, 1),
(2, 'ECG Test', 'Cardiology', 'Electrocardiogram test', 3300.00, 15, 1),
(3, 'Child Health Checkup', 'Pediatrics', 'Complete health screening for children', 6600.00, 45, 1),
(4, 'X-Ray', 'Radiology', 'Digital X-ray imaging', 4400.00, 20, 1),
(5, 'Blood Test', 'Laboratory', 'Complete blood count and analysis', 3850.00, 10, 1),
(6, 'Ultrasound', 'Radiology', 'Ultrasound scanning', 8800.00, 30, 1),
(7, 'Physical Therapy', 'Orthopedics', 'Rehabilitation and physical therapy session', 7700.00, 60, 1);

-- --------------------------------------------------------

--
-- Table structure for table `specializations`
--

CREATE TABLE `specializations` (
  `specialization_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `specializations`
--

INSERT INTO `specializations` (`specialization_id`, `name`, `description`) VALUES
(1, 'Cardiology', 'Heart and cardiovascular system specialists'),
(2, 'Pediatrics', 'Medical care for infants, children, and adolescents'),
(3, 'Orthopedics', 'Musculoskeletal system specialists'),
(4, 'Dermatology', 'Skin, hair, and nail specialists'),
(5, 'Neurology', 'Brain and nervous system specialists'),
(6, 'Radiology', 'Medical imaging and diagnostic specialists'),
(7, 'General Medicine', 'Primary healthcare and general medical services'),
(8, 'Gynecology', 'Women\'s reproductive health specialists'),
(9, 'ENT', 'Ear, Nose, and Throat specialists'),
(10, 'Psychiatry', 'Mental health specialists');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','doctor','patient') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `role`, `created_at`, `updated_at`, `is_active`) VALUES
(1, 'admin', 'admin@medicareplus.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', '2025-10-19 09:29:53', '2025-10-19 09:29:53', 1),
(2, 'asfak', 'asfak123@gmail.com', '$2y$10$Ec4G8zsV5XTxsmMB06r6nO75kuo.QPSwxK8nVDSudrSHF7rs3Wbfq', 'patient', '2025-10-19 09:59:41', '2025-10-21 08:30:54', 1),
(3, 'dr.sarah', 'sarah.johnson@medicareplus.com', '$2y$10$omQlk9t8sv95hCJHMr/GEOwFsSoW.3C5XTnshyF71qlSAOMghiwiC', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:54:38', 1),
(4, 'dr.michael', 'michael.chen@medicareplus.com', '$2y$10$1rA0/oJm6LpXNJAEav7gP.u/bYDdpaQzPnbxm4h/0fax09vImm/z.', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:54:52', 1),
(5, 'dr.emily', 'emily.rodriguez@medicareplus.com', '$2y$10$0W79YRpvuAJ9kU8pqlLgeeHNmF2A7IvsX4nx74fHAiI1i02h6SLGC', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:55:13', 1),
(6, 'dr.james', 'james.wilson@medicareplus.com', '$2y$10$YGZhMjE5ZTQ5NjQ5N2Q5N.zPuJ8vXKx5KqF0YvH3L8ZoG9H2F3K6m', 'doctor', '2025-10-19 10:09:59', '2025-10-19 10:09:59', 1),
(7, 'dr.priya', 'priya.patel@medicareplus.com', '$2y$10$4WS3Tiw33LSJKWApoEBL9Obx2TCS8qbDvGi5noyaS7xppp33V5wJy', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:55:02', 1),
(8, 'dr.robert', 'robert.martinez@medicareplus.com', '$2y$10$XUov5bnqgBenefY2pvJKKOaGSumieEITvobwr5KLtq.d26MrJ7mlu', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:54:45', 1),
(9, 'dr.lisa', 'lisa.thompson@medicareplus.com', '$2y$10$iR9DztCt1xGtBg6rBzKfoetM9o7UP1sxMDzSxXAYUCIgE4gUJm4oS', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:54:16', 1),
(10, 'dr.david', 'david.kim@medicareplus.com', '$2y$10$eBTi4oz5obk15zgn5g6Xd.ptk2UcRFrM1DBFBiMUdxGVwAwYvLClK', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:54:06', 1),
(11, 'dr.amanda', 'amanda.foster@medicareplus.com', '$2y$10$9fCYScaMn3g.tbb4fcvTm.Rpk4AW5vYyQZaK/SxHAVfK7b0IAUEf2', 'doctor', '2025-10-19 10:09:59', '2025-10-19 17:01:32', 1),
(12, 'dr.christopher', 'christopher.lee@medicareplus.com', '$2y$10$mzExC00rzfZZ.KB9WN6LleaBVU7geO3DHzDU6DGK1FtvFa8h.FPTC', 'doctor', '2025-10-19 10:09:59', '2025-10-19 16:56:49', 1),
(13, 'qwer', 'qwer@gmail.com', '$2y$10$vSs55E1Gg16KSnJ.0Q.NtuCYf/4rtd5pBatRF/93HFKZPEN87Jfci', 'doctor', '2025-10-19 10:27:47', '2025-10-19 16:36:55', 1),
(14, 'asfakadmin', 'asfakadmin@medicare.com', '$2y$10$yKzPgB7aPkXkagrCR9744uRrxnfOkw3mICPQD7.FHJn5hx8.FXT/C', 'admin', '2025-10-19 16:50:48', '2025-10-21 08:29:16', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doctor_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `specialization_id` (`specialization_id`);

--
-- Indexes for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD PRIMARY KEY (`availability_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `medical_reports`
--
ALTER TABLE `medical_reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `appointment_id` (`appointment_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `appointment_id` (`appointment_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `specializations`
--
ALTER TABLE `specializations`
  ADD PRIMARY KEY (`specialization_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doctor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  MODIFY `availability_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medical_reports`
--
ALTER TABLE `medical_reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `specializations`
--
ALTER TABLE `specializations`
  MODIFY `specialization_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE;

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `doctors_ibfk_2` FOREIGN KEY (`specialization_id`) REFERENCES `specializations` (`specialization_id`);

--
-- Constraints for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD CONSTRAINT `doctor_availability_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE;

--
-- Constraints for table `medical_reports`
--
ALTER TABLE `medical_reports`
  ADD CONSTRAINT `medical_reports_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medical_reports_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`),
  ADD CONSTRAINT `medical_reports_ibfk_3` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`);

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
