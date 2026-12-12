-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 05, 2026 at 01:43 AM
-- Server version: 9.7.4
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `university_clinic_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `allergies`
--

DROP TABLE IF EXISTS `allergies`;
CREATE TABLE IF NOT EXISTS `allergies` (
  `allergy_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `allergen` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reaction` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `severity` enum('Mild','Moderate','Severe') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`allergy_id`),
  KEY `student_id` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `allergies`
--

INSERT INTO `allergies` (`allergy_id`, `student_id`, `allergen`, `reaction`, `severity`) VALUES
(1, 2, 'Penicillin', 'Skin rash', 'Moderate');

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
CREATE TABLE IF NOT EXISTS `audit_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `logged_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `staff_id` (`staff_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clinic_staff`
--

DROP TABLE IF EXISTS `clinic_staff`;
CREATE TABLE IF NOT EXISTS `clinic_staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('Doctor','Nurse','Pharmacist','Lab Technician','Administrator') COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinic_staff`
--

INSERT INTO `clinic_staff` (`staff_id`, `full_name`, `role`, `phone_number`, `email`, `username`, `password_hash`) VALUES
(1, 'Dr. Amaka Obi', 'Doctor', '08011111111', 'amaka.obi@clinic.edu', 'dr.obi', NULL),
(2, 'Nurse Joy Peters', 'Nurse', '08022222222', 'joy.peters@clinic.edu', 'n.joy', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `clinic_visits`
--

DROP TABLE IF EXISTS `clinic_visits`;
CREATE TABLE IF NOT EXISTS `clinic_visits` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `staff_id` int NOT NULL,
  `visit_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `complaint` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `symptoms` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`visit_id`),
  KEY `student_id` (`student_id`),
  KEY `staff_id` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clinic_visits`
--

INSERT INTO `clinic_visits` (`visit_id`, `student_id`, `staff_id`, `visit_date`, `complaint`, `symptoms`) VALUES
(1, 1, 1, '2026-11-10 09:30:00', 'Fever and headache', 'High temperature, body aches');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
CREATE TABLE IF NOT EXISTS `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

DROP TABLE IF EXISTS `diagnoses`;
CREATE TABLE IF NOT EXISTS `diagnoses` (
  `diagnosis_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `diagnosis` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`diagnosis_id`),
  KEY `visit_id` (`visit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `diagnoses`
--

INSERT INTO `diagnoses` (`diagnosis_id`, `visit_id`, `diagnosis`, `notes`) VALUES
(1, 1, 'Malaria', 'Confirmed by rapid test');

-- --------------------------------------------------------

--
-- Table structure for table `medical_history`
--

DROP TABLE IF EXISTS `medical_history`;
CREATE TABLE IF NOT EXISTS `medical_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `history_type` enum('Illness','Surgery','Chronic Condition','Family History') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `year_noted` year DEFAULT NULL,
  PRIMARY KEY (`history_id`),
  KEY `student_id` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

DROP TABLE IF EXISTS `medications`;
CREATE TABLE IF NOT EXISTS `medications` (
  `medication_id` int NOT NULL AUTO_INCREMENT,
  `drug_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `form` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `strength` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_quantity` int DEFAULT '0',
  PRIMARY KEY (`medication_id`),
  UNIQUE KEY `drug_name` (`drug_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medications`
--

INSERT INTO `medications` (`medication_id`, `drug_name`, `form`, `strength`, `stock_quantity`) VALUES
(1, 'Paracetamol', 'Tablet', '500mg', 200),
(2, 'Artemether-Lumefantrine', 'Tablet', '80/480mg', 80);

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
CREATE TABLE IF NOT EXISTS `prescriptions` (
  `prescription_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `medication_id` int NOT NULL,
  `dosage` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `frequency` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`prescription_id`),
  KEY `visit_id` (`visit_id`),
  KEY `medication_id` (`medication_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

DROP TABLE IF EXISTS `programmes`;
CREATE TABLE IF NOT EXISTS `programmes` (
  `programme_id` int NOT NULL AUTO_INCREMENT,
  `programme_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`programme_id`),
  UNIQUE KEY `programme_name` (`programme_name`,`department_id`),
  KEY `department_id` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `other_name` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('Male','Female') COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `home_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `matriculation_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department_id` int NOT NULL,
  `programme_id` int NOT NULL,
  `emergency_contact_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `emergency_contact_phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `emergency_contact_email` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `registered_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `matriculation_number` (`matriculation_number`),
  UNIQUE KEY `card_number` (`card_number`),
  KEY `department_id` (`department_id`),
  KEY `programme_id` (`programme_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `other_name`, `gender`, `date_of_birth`, `phone_number`, `level`, `home_address`, `matriculation_number`, `card_number`, `department_id`, `programme_id`, `emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_email`, `registered_at`) VALUES
(1, 'Tekena', 'Brown', NULL, 'Male', '2003-05-14', '08033333333', '300', '12 Marine Road, Port Harcourt', 'CSC/2022/001', 'CARD-0001', 1, 1, 'Mrs. Grace Brown', '08044444444', 'grace.brown@example.com', '2026-12-05 00:32:57'),
(2, 'Ada', 'Okafor', 'Chiamaka', 'Female', '2004-02-21', '08055555555', '200', '5 Unity Street, Enugu', 'NUR/2023/014', 'CARD-0002', 2, 3, 'Mr. Paul Okafor', '08066666666', NULL, '2026-12-05 00:32:57');

-- --------------------------------------------------------

--
-- Table structure for table `treatments`
--

DROP TABLE IF EXISTS `treatments`;
CREATE TABLE IF NOT EXISTS `treatments` (
  `treatment_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `treatment_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `follow_up_date` date DEFAULT NULL,
  PRIMARY KEY (`treatment_id`),
  KEY `visit_id` (`visit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `treatments`
--

INSERT INTO `treatments` (`treatment_id`, `visit_id`, `treatment_description`, `follow_up_date`) VALUES
(1, 1, 'Rest, fluids and antimalarial therapy', '2026-11-17');

-- --------------------------------------------------------

--
-- Table structure for table `vital_signs`
--

DROP TABLE IF EXISTS `vital_signs`;
CREATE TABLE IF NOT EXISTS `vital_signs` (
  `vital_id` int NOT NULL AUTO_INCREMENT,
  `visit_id` int NOT NULL,
  `temperature_c` decimal(4,1) DEFAULT NULL,
  `blood_pressure` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pulse_rate` int DEFAULT NULL,
  `respiratory_rate` int DEFAULT NULL,
  `weight_kg` decimal(5,1) DEFAULT NULL,
  `height_cm` decimal(5,1) DEFAULT NULL,
  PRIMARY KEY (`vital_id`),
  KEY `visit_id` (`visit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vital_signs`
--

INSERT INTO `vital_signs` (`vital_id`, `visit_id`, `temperature_c`, `blood_pressure`, `pulse_rate`, `respiratory_rate`, `weight_kg`, `height_cm`) VALUES
(1, 1, 38.6, '120/80', 88, 18, 70.0, 175.0);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_student_profile`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_student_profile`;
CREATE TABLE IF NOT EXISTS `v_student_profile` (
`student_id` int
,`matriculation_number` varchar(30)
,`card_number` varchar(30)
,`full_name` varchar(182)
,`gender` enum('Male','Female')
,`date_of_birth` date
,`phone_number` varchar(20)
,`level` varchar(10)
,`home_address` text
,`department_name` varchar(120)
,`programme_name` varchar(120)
,`emergency_contact_name` varchar(120)
,`emergency_contact_phone` varchar(20)
,`emergency_contact_email` varchar(120)
);

-- --------------------------------------------------------

--
-- Structure for view `v_student_profile`
--
DROP TABLE IF EXISTS `v_student_profile`;

DROP VIEW IF EXISTS `v_student_profile`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_student_profile`  AS SELECT `s`.`student_id` AS `student_id`, `s`.`matriculation_number` AS `matriculation_number`, `s`.`card_number` AS `card_number`, concat(`s`.`first_name`,' ',ifnull(concat(`s`.`other_name`,' '),''),`s`.`last_name`) AS `full_name`, `s`.`gender` AS `gender`, `s`.`date_of_birth` AS `date_of_birth`, `s`.`phone_number` AS `phone_number`, `s`.`level` AS `level`, `s`.`home_address` AS `home_address`, `d`.`department_name` AS `department_name`, `p`.`programme_name` AS `programme_name`, `s`.`emergency_contact_name` AS `emergency_contact_name`, `s`.`emergency_contact_phone` AS `emergency_contact_phone`, `s`.`emergency_contact_email` AS `emergency_contact_email` FROM ((`students` `s` join `departments` `d` on((`s`.`department_id` = `d`.`department_id`))) join `programmes` `p` on((`s`.`programme_id` = `p`.`programme_id`))) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `allergies`
--
ALTER TABLE `allergies`
  ADD CONSTRAINT `allergies_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE;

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
