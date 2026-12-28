-- WorkPal (EASMS) Portfolio Demo Database
-- Sanitized fictional accounts with consistent attendance & payroll data
-- TiDB Cloud / MySQL 8 / MariaDB 10.4+ compatible

CREATE DATABASE IF NOT EXISTS `intpt_easms` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `intpt_easms`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `attendance_logs`;
DROP TABLE IF EXISTS `payroll`;
DROP TABLE IF EXISTS `employees`;
DROP TABLE IF EXISTS `admin_accounts`;

CREATE TABLE `admin_accounts` (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `admin_accounts` (`admin_id`, `username`, `password`, `name`) VALUES
(1, 'admin', 'admin', 'System Administrator'),
(2, 'hr_admin', 'hr123', 'Elena Cruz');

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `position` varchar(50) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `employees` (`employee_id`, `first_name`, `last_name`, `birthdate`, `contact_number`, `address`, `position`, `username`, `password`) VALUES
(1, 'Alex', 'Rivera', '1999-04-15', '09171000001', 'Makati City, Metro Manila', 'Back-End Developer', 'alex', 'demo123'),
(2, 'Maya', 'Santos', '2000-08-12', '09171000002', 'Taguig City, Metro Manila', 'UI/UX Designer', 'maya', 'demo123'),
(3, 'Liam', 'Mendoza', '1998-11-03', '09171000003', 'Pasig City, Metro Manila', 'QA Engineer', 'liam', 'demo123'),
(4, 'Sofia', 'Torres', '2001-02-20', '09171000004', 'Quezon City, Metro Manila', 'Front-End Developer', 'sofia', 'demo123'),
(5, 'Noah', 'Villanueva', '1997-06-28', '09171000005', 'Mandaluyong City, Metro Manila', 'Systems Analyst', 'noah', 'demo123');

CREATE TABLE `attendance_logs` (
  `attendance_id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` int(11) DEFAULT NULL,
  `date_in` date DEFAULT NULL,
  `date_out` date DEFAULT NULL,
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `hours_worked` decimal(5,2) DEFAULT NULL,
  `hours_overtime` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`attendance_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `attendance_logs_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `attendance_logs` (`attendance_id`, `employee_id`, `date_in`, `date_out`, `time_in`, `time_out`, `hours_worked`, `hours_overtime`) VALUES
-- Employee 1: Alex Rivera (40.00 reg, 4.00 OT)
(1,  1, '2026-12-22', '2026-12-22', '08:00:00', '17:00:00', 8.00, 1.00),
(2,  1, '2026-12-23', '2026-12-23', '08:00:00', '16:30:00', 8.00, 0.50),
(3,  1, '2026-12-24', '2026-12-24', '08:00:00', '16:00:00', 8.00, 0.00),
(4,  1, '2026-12-25', '2026-12-25', '09:00:00', '18:30:00', 8.00, 1.50),
(5,  1, '2026-12-26', '2026-12-26', '08:00:00', '17:00:00', 8.00, 1.00),
-- Employee 2: Maya Santos (40.00 reg, 2.00 OT)
(6,  2, '2026-12-22', '2026-12-22', '09:00:00', '17:00:00', 8.00, 0.00),
(7,  2, '2026-12-23', '2026-12-23', '09:00:00', '18:00:00', 8.00, 1.00),
(8,  2, '2026-12-24', '2026-12-24', '09:00:00', '17:00:00', 8.00, 0.00),
(9,  2, '2026-12-25', '2026-12-25', '09:00:00', '18:00:00', 8.00, 1.00),
(10, 2, '2026-12-26', '2026-12-26', '09:00:00', '17:00:00', 8.00, 0.00),
-- Employee 3: Liam Mendoza (40.00 reg, 3.00 OT)
(11, 3, '2026-12-22', '2026-12-22', '08:30:00', '17:30:00', 8.00, 1.00),
(12, 3, '2026-12-23', '2026-12-23', '08:30:00', '16:30:00', 8.00, 0.00),
(13, 3, '2026-12-24', '2026-12-24', '08:30:00', '17:30:00', 8.00, 1.00),
(14, 3, '2026-12-25', '2026-12-25', '08:30:00', '16:30:00', 8.00, 0.00),
(15, 3, '2026-12-26', '2026-12-26', '08:30:00', '17:30:00', 8.00, 1.00),
-- Employee 4: Sofia Torres (40.00 reg, 5.00 OT)
(16, 4, '2026-12-22', '2026-12-22', '08:00:00', '17:00:00', 8.00, 1.00),
(17, 4, '2026-12-23', '2026-12-23', '08:00:00', '17:00:00', 8.00, 1.00),
(18, 4, '2026-12-24', '2026-12-24', '08:00:00', '17:00:00', 8.00, 1.00),
(19, 4, '2026-12-25', '2026-12-25', '08:00:00', '17:00:00', 8.00, 1.00),
(20, 4, '2026-12-26', '2026-12-26', '08:00:00', '17:00:00', 8.00, 1.00),
-- Employee 5: Noah Villanueva (40.00 reg, 4.00 OT)
(21, 5, '2026-12-22', '2026-12-22', '08:00:00', '17:00:00', 8.00, 1.00),
(22, 5, '2026-12-23', '2026-12-23', '08:00:00', '17:00:00', 8.00, 1.00),
(23, 5, '2026-12-24', '2026-12-24', '08:00:00', '16:00:00', 8.00, 0.00),
(24, 5, '2026-12-25', '2026-12-25', '08:00:00', '17:00:00', 8.00, 1.00),
(25, 5, '2026-12-26', '2026-12-26', '08:00:00', '17:00:00', 8.00, 1.00);

CREATE TABLE `payroll` (
  `payroll_id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` int(11) DEFAULT NULL,
  `total_hours` decimal(6,2) DEFAULT NULL,
  `total_overtime_hours` decimal(6,2) DEFAULT NULL,
  `basic_salary` decimal(10,2) DEFAULT NULL,
  `basic_pay_per_hour` decimal(8,2) DEFAULT NULL,
  `overtime_pay_per_hour` decimal(8,2) DEFAULT NULL,
  `gross_salary` decimal(10,2) DEFAULT NULL,
  `pagibig` decimal(8,2) DEFAULT NULL,
  `philhealth` decimal(8,2) DEFAULT NULL,
  `SSS` decimal(8,2) DEFAULT NULL,
  `tax` decimal(8,2) DEFAULT NULL,
  `total_deduction` decimal(10,2) DEFAULT NULL,
  `bonus` decimal(8,2) DEFAULT NULL,
  `net_salary` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`payroll_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `payroll` (`payroll_id`, `employee_id`, `total_hours`, `total_overtime_hours`, `basic_salary`, `basic_pay_per_hour`, `overtime_pay_per_hour`, `gross_salary`, `pagibig`, `philhealth`, `SSS`, `tax`, `total_deduction`, `bonus`, `net_salary`) VALUES
(1, 1, 40.00, 4.00, 40000.00, 250.00, 312.50, 11250.00, 200.00, 1600.00, 1350.00, 902.36,  4052.36, 1500.00,  8697.64),
(2, 2, 40.00, 2.00, 36000.00, 225.00, 281.25,  9562.50, 200.00, 1440.00, 1350.00, 639.73,  3629.73, 1000.00,  6932.77),
(3, 3, 40.00, 3.00, 32000.00, 200.00, 250.00,  8750.00, 200.00, 1280.00, 1350.00, 458.02,  3288.02,  500.00,  5961.98),
(4, 4, 40.00, 5.00, 45000.00, 281.25, 351.56, 13007.80, 200.00, 1800.00, 1350.00, 1216.49, 4566.49, 1200.00,  9641.31),
(5, 5, 40.00, 4.00, 52000.00, 325.00, 406.25, 14625.00, 200.00, 2080.00, 1350.00, 1577.36, 5207.36, 2000.00, 11417.64);

SET FOREIGN_KEY_CHECKS = 1;
