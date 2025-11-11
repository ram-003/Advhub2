-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 12, 2025 at 05:17 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Advhub`
--

-- --------------------------------------------------------

--
-- Table structure for table `Appointments`
--

CREATE TABLE `Appointments` (
  `id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `lawyer_name` varchar(100) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Appointments`
--

INSERT INTO `Appointments` (`id`, `client_name`, `lawyer_name`, `appointment_date`, `appointment_time`, `created_at`) VALUES
(1, 'Purushoth', 'Bharath', '2025-07-15', '10:00 AM', '2025-07-14 05:31:13');

-- --------------------------------------------------------

--
-- Table structure for table `Labor`
--

CREATE TABLE `Labor` (
  `id` int(11) NOT NULL,
  `name` varchar(300) NOT NULL DEFAULT '""',
  `experience` varchar(300) NOT NULL DEFAULT '""',
  `image` varchar(300) NOT NULL DEFAULT '""',
  `category` varchar(300) NOT NULL DEFAULT '""'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Labor`
--

INSERT INTO `Labor` (`id`, `name`, `experience`, `image`, `category`) VALUES
(1, 'test', '12 years', 'images/686ca24c83cf9_man.png', 'lawyer');

-- --------------------------------------------------------

--
-- Table structure for table `lawyer`
--

CREATE TABLE `lawyer` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `image_name` varchar(255) DEFAULT NULL,
  `criminal` tinyint(1) DEFAULT 0,
  `civil` tinyint(1) DEFAULT 0,
  `writ` tinyint(1) DEFAULT 0,
  `others` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `LawyerEducationChamber`
--

CREATE TABLE `LawyerEducationChamber` (
  `id` int(11) NOT NULL,
  `university_name` varchar(255) DEFAULT NULL,
  `degree` varchar(100) DEFAULT NULL,
  `passing_year` varchar(10) DEFAULT NULL,
  `full_address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `zip_code` varchar(20) DEFAULT NULL,
  `case_type` varchar(50) DEFAULT NULL,
  `fees` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Lawyers`
--

CREATE TABLE `Lawyers` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `case_types` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Lawyers`
--

INSERT INTO `Lawyers` (`id`, `first_name`, `last_name`, `contact_number`, `email`, `image_url`, `case_types`, `created_at`) VALUES
(1, 'Jhon', 'Rao', '8976899453', 'jhon@gmail.com', NULL, '', '2025-07-26 08:54:48');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('User','Admin','Lawyer') NOT NULL DEFAULT 'User',
  `specialization` varchar(100) DEFAULT NULL,
  `license_number` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `profile_image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `role`, `specialization`, `license_number`, `created_at`, `profile_image_url`) VALUES
(1, 'Testuser', 'testuser@gmail.com', '$2y$10$VpDHO1wgLinHui4rmBMJpOWo511zjKAk822A2mDU9jQ2sNS9Loj92', 'Lawyer', 'criminal lawyer', '1122334455', '2025-07-02 04:41:44', NULL),
(2, 'Purushoth', 'purushoth@gmail.com', '$2y$10$zbW04JNY5ifofsiHHBVEbO5bNZV3gzCeV2N.ya/n9NbN6KPxYY9TS', 'User', NULL, NULL, '2025-07-02 09:16:44', NULL),
(3, 'Loki', 'loki@gmail.com', '$2y$10$dlUPFJVVBetVovCR2r96Hup/f.9ItR1yv4eFSmpPi2PwhOtY6NzgW', 'Admin', NULL, NULL, '2025-07-03 03:08:07', NULL),
(4, 'Ram', 'ram@gmail.com', '$2y$10$BBPEqq3BlJm5B4uwnjHqCO/f42urHet32TqhuMIJ0Q5OfCBzppbsC', 'Admin', NULL, NULL, '2025-07-03 03:14:20', NULL),
(5, 'Arulmani', 'arulmani@gmail.com', '$2y$10$MmfZ4FnLK50Awi6VDFiko.Bc9P5693secjOym0KAgsiIpfNzAxcHe', 'Lawyer', 'Civil Lawyer', '0987654321', '2025-07-08 09:11:24', NULL),
(7, 'ArulManik', 'arulmanik@gmail.com', '$2y$10$4piHBM165qfZz7mDZab1NuzsfCOPyf5t2ZweRBXB3ciZrIpdyAJBu', 'Lawyer', 'Divors Lawyer', '0987654321', '2025-07-08 09:26:38', 'uploads/img_686ce44e3cd421.65408447.png'),
(9, 'guru', 'guru@gmail.com', '$2y$10$x8H13xP4GlOPJN2zRFnWBOG32BjDh0wAyBP0y5Fos1gQ0W0ZDdERC', 'User', NULL, NULL, '2025-07-08 09:31:33', 'uploads/img_686ce57554ab44.58306482.jpg'),
(10, 'Ragav', 'ragav@gmail.com', '$2y$10$p00foSRuu.MbmkK2qX3A4O4OapUZruxwpKOacoC1QBYzrvHpm/1wy', 'Admin', NULL, NULL, '2025-07-09 08:46:44', 'uploads/img_686e2c748eae81.32904516.jpg'),
(11, 'vikram', 'vikram@gmail.com', '$2y$10$6HSTptXwvgOSs8BQ6D6W7.fW4SSyCSx6XABDJm829G3UhHJyZMqKe', 'User', NULL, NULL, '2025-07-14 03:57:35', NULL),
(12, 'vedha', 'vedha@gmail.com', '$2y$10$H5x9sWUCaTNoVoL6PjVQbe15aTAF8IinpaBxVhlWib69Ma1FJY9tC', 'Lawyer', NULL, NULL, '2025-07-14 06:16:13', NULL),
(13, 'vikramvedha', 'vikramvedha@gmail.com', '$2y$10$Q0kwcVFnWxiTlwc7gtNJSu9Twk1hR8VHtPfS6d684q68GLZcOa0/C', 'Admin', NULL, NULL, '2025-07-14 06:19:22', NULL),
(14, 'loki', 'loki23@gmail.com', '$2y$10$hkE9hvcKFFyh8Q1jzo.7xunXK81khDahOBCQuiCl0KeJVMW40t8oW', 'User', NULL, NULL, '2025-09-10 06:57:15', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Appointments`
--
ALTER TABLE `Appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Labor`
--
ALTER TABLE `Labor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lawyer`
--
ALTER TABLE `lawyer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `LawyerEducationChamber`
--
ALTER TABLE `LawyerEducationChamber`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Lawyers`
--
ALTER TABLE `Lawyers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Appointments`
--
ALTER TABLE `Appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `Labor`
--
ALTER TABLE `Labor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `lawyer`
--
ALTER TABLE `lawyer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `LawyerEducationChamber`
--
ALTER TABLE `LawyerEducationChamber`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Lawyers`
--
ALTER TABLE `Lawyers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
