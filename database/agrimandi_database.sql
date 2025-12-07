-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 17, 2025 at 03:39 AM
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
-- Database: `agrimandi`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `mobile`, `address`, `password`, `created_at`) VALUES
(1, 'Admin User', 'admin@agri.com', '9999999999', 'Admin Panel', '$2y$10$Qu62AWN8rWeEFD4UE0iZfegFyXwjURPn66na0Jp5BfomwFPv0P82S', '2025-10-21 15:49:09');

-- --------------------------------------------------------

--
-- Table structure for table `bids`
--

CREATE TABLE `bids` (
  `bid_id` int(11) NOT NULL,
  `crop_id` int(11) NOT NULL,
  `exporter_id` int(11) NOT NULL,
  `bid_price` decimal(10,2) NOT NULL,
  `message` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `bid_time` datetime DEFAULT current_timestamp(),
  `status` enum('pending','accepted','rejected') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bids`
--

INSERT INTO `bids` (`bid_id`, `crop_id`, `exporter_id`, `bid_price`, `message`, `created_at`, `bid_time`, `status`) VALUES
(1, 2, 2, 55000.00, '', '2025-10-22 12:57:50', '2025-10-22 12:57:50', 'accepted'),
(2, 1, 2, 110000.00, '', '2025-10-22 13:11:55', '2025-10-22 13:11:55', 'accepted'),
(3, 4, 2, 550000.00, '', '2025-11-15 22:42:51', '2025-11-06 09:29:06', 'accepted');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `email`, `subject`, `message`, `submitted_at`) VALUES
(1, 'kanzariya dixika nandlal', 'dixika@2006.com', 'crop', 'my crop is unblock', '2025-10-22 08:30:35');

-- --------------------------------------------------------

--
-- Table structure for table `crops`
--

CREATE TABLE `crops` (
  `crop_id` int(11) NOT NULL,
  `farmer_id` int(11) DEFAULT NULL,
  `crop_name` varchar(100) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `expected_price` decimal(10,2) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `farmer_name` varchar(100) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `bidding_start` datetime DEFAULT NULL,
  `bidding_end` datetime DEFAULT NULL,
  `status` enum('active','blocked') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `crops`
--

INSERT INTO `crops` (`crop_id`, `farmer_id`, `crop_name`, `quantity`, `expected_price`, `image_path`, `farmer_name`, `location`, `created_at`, `bidding_start`, `bidding_end`, `status`) VALUES
(1, 1, 'kapas', 1000, 100000.00, 'uploads/1761060964_kapas.jpg', 'kanzariya dixika nandlal', 'kankavati', '2025-10-21 15:36:04', '2025-10-22 13:10:00', '2025-10-22 14:11:00', ''),
(2, 3, 'jira', 100, 50000.00, 'uploads/1761117470_jira.jpeg', 'kanzariya nandlal madhubhai', 'morbi', '2025-10-22 07:17:50', '2025-10-22 12:56:00', '2025-10-22 13:56:00', ''),
(3, 4, 'wheat', 500, 39999.00, 'uploads/1761117802_wheat.jpg', 'jadav ram', 'rajkot', '2025-10-22 07:23:22', NULL, NULL, 'active'),
(4, 1, 'magfali', 20000, 300000.00, 'uploads/1761120592_magfali.webp', 'kanzariya dixika nandlal', 'kankavati', '2025-10-22 08:09:52', '2025-11-15 22:41:00', '2025-11-15 22:43:00', ''),
(5, 1, 'tal', 56466, 44567.00, 'uploads/1763341245_screenshot-capture-2025-11-15T16-58-28.png', 'kanzariya dixika nandlal', 'kankavati', '2025-11-17 01:00:45', NULL, NULL, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `bid_id` int(11) NOT NULL,
  `exporter_id` int(11) NOT NULL,
  `farmer_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `upi_reference` varchar(100) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `delivery_status` enum('pending','delivered','confirmed') DEFAULT 'pending',
  `release_status` enum('pending','released','unreleased') DEFAULT 'unreleased'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `bid_id`, `exporter_id`, `farmer_id`, `amount`, `upi_reference`, `payment_date`, `delivery_status`, `release_status`) VALUES
(1, 2, 2, 1, 110000.00, '12132343243upi', '2025-10-22 08:16:31', 'delivered', 'unreleased'),
(2, 1, 2, 3, 55000.00, 'sqs', '2025-11-06 03:54:15', 'pending', 'unreleased');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `role` enum('farmer','exporter') DEFAULT NULL,
  `account_no` varchar(30) DEFAULT NULL,
  `confirm_account_no` varchar(30) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `ifsc_code` varchar(15) DEFAULT NULL,
  `pan_farmer` varchar(20) DEFAULT NULL,
  `pan_exporter` varchar(20) DEFAULT NULL,
  `gst_no` varchar(30) DEFAULT NULL,
  `kyc_file` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('active','blocked') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `mobile`, `role`, `account_no`, `confirm_account_no`, `bank_name`, `ifsc_code`, `pan_farmer`, `pan_exporter`, `gst_no`, `kyc_file`, `password`, `created_at`, `status`) VALUES
(1, 'kanzariya dixika nandlal', 'dixika@2006.com', '1234567890', 'farmer', '12345678901', '12345678901', 'sbi', 'SBIN0000456', 'AAAAA9999A', '', '', '', '$2y$10$1YSmjMnTidE0tpW0xDftPO6Uy6q1MRjSLYMYYB6ioATKZ4L0tBv6a', '2025-10-21 15:29:52', 'active'),
(2, 'kanzariya arav janakbhai', 'arav@2023.com', '9876543210', 'exporter', '', '', '', '', '', 'ABCDE1234F', '24ABCDE1234F1Z5', '../uploads/kyc/68f7aadaec95a_Screenshot 2025-10-17 221748.png', '$2y$10$oxh5GIlH9bV12mYZNq1FxerOrJGbJ8THXTvY9kc66PCSHpWEUFHte', '2025-10-21 15:46:35', 'active'),
(3, 'kanzariya nandlal madhubhai', 'nandlal@2025.com', '9876543210', 'farmer', '12345678901', '12345678901', 'sbi', 'SBIN0000456', 'AAAAA9999A', '', '', '', '$2y$10$poj0QNQcFvC.6MUAx1g0vuCCPFANI3U6BDkb3N7.NZL10MTwiCec2', '2025-10-22 07:14:51', 'active'),
(4, 'jadav ram', 'ram@2025.com', '3487654893', 'farmer', '12345678901', '12345678901', 'sbi', 'SBIN0000456', 'AAAAA9999A', '', '', '', '$2y$10$B3DklpVB0bFs50Guv8Fcq.c/w0iaJwWu9YGhBnqFxcBgLurFjIXUm', '2025-10-22 07:20:03', 'active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `bids`
--
ALTER TABLE `bids`
  ADD PRIMARY KEY (`bid_id`),
  ADD KEY `crop_id` (`crop_id`),
  ADD KEY `exporter_id` (`exporter_id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `crops`
--
ALTER TABLE `crops`
  ADD PRIMARY KEY (`crop_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `bid_id` (`bid_id`),
  ADD KEY `exporter_id` (`exporter_id`),
  ADD KEY `farmer_id` (`farmer_id`);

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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bids`
--
ALTER TABLE `bids`
  MODIFY `bid_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `crops`
--
ALTER TABLE `crops`
  MODIFY `crop_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
