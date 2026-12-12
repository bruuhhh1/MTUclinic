-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: sql203.infinityfree.com
-- Generation Time: Dec 07, 2026 at 07:19 AM
-- Server version: 11.8.10-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_43634068_clinic`
--

-- --------------------------------------------------------

--
-- Table structure for table `allergies`
--

CREATE TABLE `allergies` (
  `allergy_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `allergen` varchar(100) NOT NULL,
  `reaction` varchar(150) DEFAULT NULL,
  `severity` enum('Mild','Moderate','Severe') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `allergies`
--

INSERT INTO `allergies` (`allergy_id`, `student_id`, `allergen`, `reaction`, `severity`) VALUES
(1, 2, 'Penicillin', 'Skin rash', 'Moderate');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `scheduled_at` datetime NOT NULL,
  `reason` varchar(255) NOT NULL,
  `status` enum('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `log_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `table_name` varchar(50) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `logged_at` timestamp NULL DEFAULT current_timestamp(),
  `details` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`log_id`, `staff_id`, `action`, `table_name`, `record_id`, `logged_at`, `details`) VALUES
(1, 1, 'Login', 'session', NULL, '2026-12-07 11:36:52', NULL),
(2, 1, 'Create', 'students', 3, '2026-12-07 11:39:24', NULL),
(3, 1, 'Logout', 'session', NULL, '2026-12-07 11:53:55', NULL),
(4, 4, 'Login', 'session', NULL, '2026-12-07 11:54:23', NULL),
(5, 4, 'Reset password', 'clinic_staff', 1, '2026-12-07 11:54:48', NULL),
(6, 4, 'Reset password', 'clinic_staff', 2, '2026-12-07 11:55:08', NULL),
(7, 4, 'Reset password', 'clinic_staff', 3, '2026-12-07 11:55:24', NULL),
(8, 4, 'Reset password', 'clinic_staff', 4, '2026-12-07 11:55:43', NULL),
(9, 4, 'Logout', 'session', NULL, '2026-12-07 11:55:49', NULL),
(10, 1, 'Login', 'session', NULL, '2026-12-07 11:56:04', NULL),
(11, 1, 'Logout', 'session', NULL, '2026-12-07 11:56:09', NULL),
(12, 1, 'Login', 'session', NULL, '2026-12-07 12:09:48', NULL),
(13, 1, 'Logout', 'session', NULL, '2026-12-07 12:10:34', NULL),
(14, 1, 'Login', 'session', NULL, '2026-12-07 12:10:45', NULL),
(15, 4, 'Login', 'session', NULL, '2026-12-07 12:10:48', NULL),
(16, 1, 'Create', 'students', 4, '2026-12-07 12:13:35', NULL),
(17, 4, 'Logout', 'session', NULL, '2026-12-07 12:14:07', NULL),
(18, 1, 'Login', 'session', NULL, '2026-12-07 12:14:41', NULL),
(19, 1, 'Logout', 'session', NULL, '2026-12-07 12:17:23', NULL),
(20, 1, 'Login', 'session', NULL, '2026-12-07 12:19:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `clinic_staff`
--

CREATE TABLE `clinic_staff` (
  `staff_id` int(11) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `role` enum('Doctor','Nurse','Pharmacist','Lab Technician','Administrator') NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinic_staff`
--

INSERT INTO `clinic_staff` (`staff_id`, `full_name`, `role`, `phone_number`, `email`, `username`, `password_hash`) VALUES
(1, 'Dr. Amaka Obi', 'Doctor', '08011111111', 'amaka.obi@clinic.edu', 'dr.obi', '$2y$12$p9.aM.aOYv1Yq2fBlUWoPuLAaILLfBQQSfoGRyXzvcAgQd2/jJASe'),
(2, 'Nurse Joy Peters', 'Nurse', '08022222222', 'joy.peters@clinic.edu', 'n.joy', '$2y$12$diHn50HxnZIWfbWB9R9.OuXatHPgr2tf2G8RK5001rOk5LXJHT9Cy'),
(3, 'Dr. Musa Bello', 'Doctor', '08077777777', 'musa.bello@clinic.edu', 'dr.bello', '$2y$12$tqqX1AjgNbcMeijFJffl/OfV/ubFBrM4AyV2/jNQmi4nLDVGGjaPS'),
(4, 'System Admin', 'Administrator', '08088888888', 'admin@clinic.edu', 'admin', '$2y$12$4ExmKoozNR2Veumg/s4DDOWaL3R4jJl6dfiYJvCqllXi4wkJlj2Jm');

-- --------------------------------------------------------

--
-- Table structure for table `clinic_visits`
--

CREATE TABLE `clinic_visits` (
  `visit_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `visit_date` datetime NOT NULL DEFAULT current_timestamp(),
  `complaint` mediumtext NOT NULL,
  `symptoms` mediumtext DEFAULT NULL,
  `status` enum('Open','Completed') NOT NULL DEFAULT 'Completed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinic_visits`
--

INSERT INTO `clinic_visits` (`visit_id`, `student_id`, `staff_id`, `visit_date`, `complaint`, `symptoms`, `status`) VALUES
(1, 1, 1, '2026-11-10 09:30:00', 'Fever and headache', 'High temperature, body aches', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`) VALUES
(3, 'Accounting and Finance'),
(1, 'Computer Science and Mathematics'),
(2, 'Nursing Science');

-- --------------------------------------------------------

--
-- Table structure for table `diagnoses`
--

CREATE TABLE `diagnoses` (
  `diagnosis_id` int(11) NOT NULL,
  `visit_id` int(11) NOT NULL,
  `diagnosis` varchar(200) NOT NULL,
  `notes` mediumtext DEFAULT NULL,
  `icd_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diagnoses`
--

INSERT INTO `diagnoses` (`diagnosis_id`, `visit_id`, `diagnosis`, `notes`, `icd_code`) VALUES
(1, 1, 'Malaria', 'Confirmed by rapid test', 'B54');

-- --------------------------------------------------------

--
-- Table structure for table `medical_history`
--

CREATE TABLE `medical_history` (
  `history_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `history_type` enum('Illness','Surgery','Chronic Condition','Family History') NOT NULL,
  `description` mediumtext NOT NULL,
  `year_noted` year(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medical_history`
--

INSERT INTO `medical_history` (`history_id`, `student_id`, `history_type`, `description`, `year_noted`) VALUES
(1, 1, 'Illness', 'Malaria', '2021'),
(2, 2, 'Chronic Condition', 'Asthma', '2018');

-- --------------------------------------------------------

--
-- Table structure for table `medications`
--

CREATE TABLE `medications` (
  `medication_id` int(11) NOT NULL,
  `drug_name` varchar(120) NOT NULL,
  `form` varchar(40) DEFAULT NULL,
  `strength` varchar(40) DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medications`
--

INSERT INTO `medications` (`medication_id`, `drug_name`, `form`, `strength`, `stock_quantity`) VALUES
(1, 'Paracetamol', 'Tablet', '500mg', 200),
(2, 'Artemether-Lumefantrine', 'Tablet', '80/480mg', 80),
(3, 'Amoxicillin', 'Capsule', '500mg', 120),
(4, 'Salbutamol inhaler', 'Inhaler', '100mcg', 40);

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `prescription_id` int(11) NOT NULL,
  `visit_id` int(11) NOT NULL,
  `medication_id` int(11) NOT NULL,
  `dosage` varchar(60) NOT NULL,
  `frequency` varchar(60) NOT NULL,
  `duration` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`prescription_id`, `visit_id`, `medication_id`, `dosage`, `frequency`, `duration`) VALUES
(1, 1, 2, '4 tablets', 'Twice daily', '3 days'),
(2, 1, 1, '2 tablets', 'Three times daily', '3 days');

-- --------------------------------------------------------

--
-- Table structure for table `programmes`
--

CREATE TABLE `programmes` (
  `programme_id` int(11) NOT NULL,
  `programme_name` varchar(120) NOT NULL,
  `department_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `programmes`
--

INSERT INTO `programmes` (`programme_id`, `programme_name`, `department_id`) VALUES
(4, 'Accounting', 3),
(1, 'Computer Science', 1),
(2, 'Mathematics', 1),
(3, 'Nursing', 2);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int(11) NOT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `other_name` varchar(60) DEFAULT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `date_of_birth` date NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `level` varchar(10) NOT NULL,
  `home_address` mediumtext NOT NULL,
  `matriculation_number` varchar(30) NOT NULL,
  `card_number` varchar(30) NOT NULL,
  `department_id` int(11) NOT NULL,
  `programme_id` int(11) NOT NULL,
  `emergency_contact_name` varchar(120) NOT NULL,
  `emergency_contact_phone` varchar(20) NOT NULL,
  `emergency_contact_email` varchar(120) DEFAULT NULL,
  `registered_at` timestamp NULL DEFAULT current_timestamp(),
  `blood_group` varchar(5) DEFAULT NULL,
  `genotype` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `other_name`, `gender`, `date_of_birth`, `phone_number`, `level`, `home_address`, `matriculation_number`, `card_number`, `department_id`, `programme_id`, `emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_email`, `registered_at`, `blood_group`, `genotype`) VALUES
(1, 'Tekena', 'Brown', NULL, 'Male', '2003-05-14', '08033333333', '300', '12 Marine Road, Port Harcourt', 'CSC/2022/001', 'CARD-0001', 1, 1, 'Mrs. Grace Brown', '08044444444', 'grace.brown@example.com', '2026-12-07 11:17:00', 'O+', 'AA'),
(2, 'Ada', 'Okafor', 'Chiamaka', 'Female', '2004-02-21', '08055555555', '200', '5 Unity Street, Enugu', 'NUR/2023/014', 'CARD-0002', 2, 3, 'Mr. Paul Okafor', '08066666666', NULL, '2026-12-07 11:17:00', 'A+', 'AS'),
(3, 'OGUN', 'DAVID', 'BASH', 'Male', '2002-09-09', '07027040795', '400', 'MTU', '23010301125', '003', 1, 2, 'BASH', '07027047026', 'bashogun3@gmail.com', '2026-12-07 11:39:24', 'A+', 'AA'),
(4, 'Olamide', 'Odumosu', NULL, 'Female', '2007-06-12', '080123456', '300', 'example', '26030101134', '3450', 2, 3, 'mum', '09012345667', 'example@gmail.com', '2026-12-07 12:13:35', 'O-', 'AS');

-- --------------------------------------------------------

--
-- Table structure for table `treatments`
--

CREATE TABLE `treatments` (
  `treatment_id` int(11) NOT NULL,
  `visit_id` int(11) NOT NULL,
  `treatment_description` mediumtext NOT NULL,
  `follow_up_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `treatments`
--

INSERT INTO `treatments` (`treatment_id`, `visit_id`, `treatment_description`, `follow_up_date`) VALUES
(1, 1, 'Rest, fluids and antimalarial therapy', '2026-11-17');

-- --------------------------------------------------------

--
-- Table structure for table `vital_signs`
--

CREATE TABLE `vital_signs` (
  `vital_id` int(11) NOT NULL,
  `visit_id` int(11) NOT NULL,
  `temperature_c` decimal(4,1) DEFAULT NULL,
  `blood_pressure` varchar(10) DEFAULT NULL,
  `pulse_rate` int(11) DEFAULT NULL,
  `respiratory_rate` int(11) DEFAULT NULL,
  `weight_kg` decimal(5,1) DEFAULT NULL,
  `height_cm` decimal(5,1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vital_signs`
--

INSERT INTO `vital_signs` (`vital_id`, `visit_id`, `temperature_c`, `blood_pressure`, `pulse_rate`, `respiratory_rate`, `weight_kg`, `height_cm`) VALUES
(1, 1, 38.6, '120/80', 88, 18, 70.0, 175.0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allergies`
--
ALTER TABLE `allergies`
  ADD PRIMARY KEY (`allergy_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `clinic_staff`
--
ALTER TABLE `clinic_staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `clinic_visits`
--
ALTER TABLE `clinic_visits`
  ADD PRIMARY KEY (`visit_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_name` (`department_name`);

--
-- Indexes for table `diagnoses`
--
ALTER TABLE `diagnoses`
  ADD PRIMARY KEY (`diagnosis_id`),
  ADD KEY `visit_id` (`visit_id`);

--
-- Indexes for table `medical_history`
--
ALTER TABLE `medical_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `medications`
--
ALTER TABLE `medications`
  ADD PRIMARY KEY (`medication_id`),
  ADD UNIQUE KEY `drug_name` (`drug_name`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`prescription_id`),
  ADD KEY `visit_id` (`visit_id`),
  ADD KEY `medication_id` (`medication_id`);

--
-- Indexes for table `programmes`
--
ALTER TABLE `programmes`
  ADD PRIMARY KEY (`programme_id`),
  ADD UNIQUE KEY `programme_name` (`programme_name`,`department_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `matriculation_number` (`matriculation_number`),
  ADD UNIQUE KEY `card_number` (`card_number`),
  ADD KEY `department_id` (`department_id`),
  ADD KEY `programme_id` (`programme_id`);

--
-- Indexes for table `treatments`
--
ALTER TABLE `treatments`
  ADD PRIMARY KEY (`treatment_id`),
  ADD KEY `visit_id` (`visit_id`);

--
-- Indexes for table `vital_signs`
--
ALTER TABLE `vital_signs`
  ADD PRIMARY KEY (`vital_id`),
  ADD KEY `visit_id` (`visit_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `allergies`
--
ALTER TABLE `allergies`
  MODIFY `allergy_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `clinic_staff`
--
ALTER TABLE `clinic_staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `clinic_visits`
--
ALTER TABLE `clinic_visits`
  MODIFY `visit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `diagnoses`
--
ALTER TABLE `diagnoses`
  MODIFY `diagnosis_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `medical_history`
--
ALTER TABLE `medical_history`
  MODIFY `history_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `medications`
--
ALTER TABLE `medications`
  MODIFY `medication_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `prescription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `programmes`
--
ALTER TABLE `programmes`
  MODIFY `programme_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `treatments`
--
ALTER TABLE `treatments`
  MODIFY `treatment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `vital_signs`
--
ALTER TABLE `vital_signs`
  MODIFY `vital_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `allergies`
--
ALTER TABLE `allergies`
  ADD CONSTRAINT `allergies_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `clinic_staff` (`staff_id`);

--
-- Constraints for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `clinic_staff` (`staff_id`);

--
-- Constraints for table `clinic_visits`
--
ALTER TABLE `clinic_visits`
  ADD CONSTRAINT `clinic_visits_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `clinic_visits_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `clinic_staff` (`staff_id`);

--
-- Constraints for table `diagnoses`
--
ALTER TABLE `diagnoses`
  ADD CONSTRAINT `diagnoses_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `clinic_visits` (`visit_id`) ON DELETE CASCADE;

--
-- Constraints for table `medical_history`
--
ALTER TABLE `medical_history`
  ADD CONSTRAINT `medical_history_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `clinic_visits` (`visit_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `prescriptions_ibfk_2` FOREIGN KEY (`medication_id`) REFERENCES `medications` (`medication_id`);

--
-- Constraints for table `programmes`
--
ALTER TABLE `programmes`
  ADD CONSTRAINT `programmes_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`);

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `students_ibfk_2` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`programme_id`);

--
-- Constraints for table `treatments`
--
ALTER TABLE `treatments`
  ADD CONSTRAINT `treatments_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `clinic_visits` (`visit_id`) ON DELETE CASCADE;

--
-- Constraints for table `vital_signs`
--
ALTER TABLE `vital_signs`
  ADD CONSTRAINT `vital_signs_ibfk_1` FOREIGN KEY (`visit_id`) REFERENCES `clinic_visits` (`visit_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
