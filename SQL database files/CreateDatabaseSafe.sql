-- Create database only if it doesn't exist
CREATE DATABASE IF NOT EXISTS `sql_employees`;
USE `sql_employees`;

-- Set character encoding
SET NAMES utf8mb4;
SET character_set_client = utf8mb4;

-- Table: personal_info
CREATE TABLE IF NOT EXISTS `personal_info` (
  `employee_id` INT AUTO_INCREMENT,
  `first_name` VARCHAR(50) NOT NULL,
  `last_name` VARCHAR(50) NOT NULL,
  `address` VARCHAR(75) NOT NULL,
  `age` INT NOT NULL,
  `gender` CHAR(1) NOT NULL,
  `employee_type` CHAR(1) NOT NULL,
  PRIMARY KEY (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `personal_info` VALUES 
  (1001, 'Max', 'Culley', '123 Best Street, B35T AV3', 20, 'M', 1),
  (1002, 'George', 'Gao', '55 Random Road, R4ND ROD', 20, 'M', 0),
  (1003, 'Dani', 'Gilbride', '8 Long Road, L0N6 R0D', 21, 'F', 0);

-- Table: employee_info
CREATE TABLE IF NOT EXISTS `employee_info` (
  `employee_id` INT AUTO_INCREMENT,
  `base_salary` VARCHAR(6) NOT NULL,
  `employee_salary` VARCHAR(6) NOT NULL,
  PRIMARY KEY (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `employee_info` VALUES 
  (1001, 250000, 250000),
  (1002, 200000, 200000),
  (1003, 200000, 220000);

-- Table: employee_passwords
CREATE TABLE IF NOT EXISTS `employee_passwords` (
  `employee_id` INT AUTO_INCREMENT,
  `password` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `employee_passwords` VALUES 
  (1001, 'Max'),
  (1002, 'George'),
  (1003, 'Dani');

-- Table: employee_holidays
CREATE TABLE IF NOT EXISTS `employee_holidays` (
  `holiday_id` INT AUTO_INCREMENT,
  `employee_id` INT NOT NULL,
  `start_date` DATE NOT NULL,
  `end_date` DATE NOT NULL,
  `status` VARCHAR(8),
  PRIMARY KEY (`holiday_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `employee_holidays` VALUES
  (1, 1001, '2020-12-12', '2020-12-19', 'Pending'),
  (2, 1001, '2020-06-22', '2020-06-28', 'Pending'),
  (3, 1002, '2021-01-26', '2021-02-01', 'Pending'),
  (4, 1002, '2020-08-01', '2021-08-12', 'Pending'),
  (5, 1003, '2020-12-25', '2021-01-02', 'Pending'),
  (6, 1003, '2020-07-27', '2021-07-31', 'Pending');

-- Table: employee_meetings
CREATE TABLE IF NOT EXISTS `employee_meetings` (
  `meeting_id` INT AUTO_INCREMENT,
  `employee_id` INT NOT NULL,
  `date` DATE NOT NULL,
  `start_time` CHAR(5) NOT NULL,
  `end_time` CHAR(5) NOT NULL,
  `status` VARCHAR(8),
  PRIMARY KEY (`meeting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `employee_meetings` VALUES
  (1, 1001, '2021-01-12', '12:45', '13:45', 'Pending'),
  (2, 1001, '2021-02-04', '08:15', '10:30', 'Pending'),
  (3, 1002, '2021-01-26', '11:00', '12:45', 'Pending'),
  (4, 1002, '2021-04-01', '09:30', '10:00', 'Pending'),
  (5, 1003, '2021-07-22', '15:45', '17:00', 'Pending'),
  (6, 1003, '2021-03-31', '14:15', '15:00', 'Pending');

-- Table: employee_overtime
CREATE TABLE IF NOT EXISTS `employee_overtime` (
  `overtime_id` INT AUTO_INCREMENT,
  `employee_id` INT NOT NULL,
  `date` DATE NOT NULL,
  `morning_hours` INT NOT NULL,
  `evening_hours` INT NOT NULL,
  `status` VARCHAR(8),
  PRIMARY KEY (`overtime_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `employee_overtime` VALUES
  (1, 1001, '2021-01-12', 0, 2, 'Pending'),
  (2, 1001, '2021-02-04', 1, 0, 'Pending'),
  (3, 1002, '2021-01-26', 2, 2, 'Pending'),
  (4, 1002, '2021-04-01', 3, 0, 'Pending'),
  (5, 1003, '2021-07-22', 0, 4, 'Pending'),
  (6, 1003, '2021-03-31', 1, 1, 'Pending');
