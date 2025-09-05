-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 05, 2025 at 02:27 AM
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
-- Database: `product`
--

-- --------------------------------------------------------

--
-- Table structure for table `brand`
--

CREATE TABLE `brand` (
  `brand_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brand`
--

INSERT INTO `brand` (`brand_id`, `name`) VALUES
(3, 'Intel'),
(4, 'NVIDIA');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `name`) VALUES
(4, 'Processor'),
(5, 'Graphics Card');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `unit_id` int(11) DEFAULT NULL,
  `product_name` varchar(50) NOT NULL,
  `model` varchar(100) NOT NULL,
  `specs` text NOT NULL,
  `img` varchar(1000) NOT NULL,
  `cost_price` decimal(10,2) NOT NULL,
  `selling_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `reorder_level` int(11) NOT NULL,
  `warranty_period` varchar(50) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `category_id`, `brand_id`, `unit_id`, `product_name`, `model`, `specs`, `img`, `cost_price`, `selling_price`, `quantity`, `reorder_level`, `warranty_period`, `is_active`, `created_by`, `created_at`, `updated_at`, `updated_by`) VALUES
(1, 4, 3, 1, 'Intel Core i3 Processor', 'i3-10100F', '4 Cores, 8 Threads, 3.6GHz', '', 5200.00, 6000.00, 0, 5, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(2, 4, 3, 1, 'Intel Core i5 Processor', 'i5-10400F', '6 Cores, 12 Threads, 2.9GHz', '', 9500.00, 10500.00, 0, 5, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(3, 4, 3, 1, 'Intel Core i7 Processor', 'i7-10700K', '8 Cores, 16 Threads, 3.8GHz', '', 16500.00, 17800.00, 0, 5, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(4, 4, 3, 1, 'Intel Core i9 Processor', 'i9-11900K', '8 Cores, 16 Threads, 3.5GHz', '', 24500.00, 26000.00, 0, 3, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(5, 4, 3, 1, 'Intel Core i9 Extreme', 'i9-13900K', '24 Cores, 32 Threads, 3.0GHz', '', 32500.00, 35000.00, 0, 2, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(6, 5, 4, 1, 'NVIDIA GeForce GTX 1650', 'GTX1650-OC', '4GB GDDR5, Dual Fan', '', 7800.00, 8800.00, 0, 4, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(7, 5, 4, 1, 'NVIDIA GeForce GTX 1660 Super', 'GTX1660S', '6GB GDDR6, Dual Fan', '', 11800.00, 13000.00, 0, 4, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(8, 5, 4, 1, 'NVIDIA GeForce RTX 2060', 'RTX2060', '6GB GDDR6, Ray Tracing', '', 17500.00, 19000.00, 0, 4, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(9, 5, 4, 1, 'NVIDIA GeForce RTX 3060', 'RTX3060', '12GB GDDR6, Ray Tracing', '', 25500.00, 27000.00, 0, 4, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(10, 5, 4, 1, 'NVIDIA GeForce RTX 3070', 'RTX3070', '8GB GDDR6, Ray Tracing', '', 35000.00, 38000.00, 0, 2, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(11, 5, 4, 1, 'NVIDIA GeForce RTX 3080', 'RTX3080', '10GB GDDR6X, Ray Tracing', '', 58000.00, 62000.00, 0, 2, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(12, 5, 4, 1, 'NVIDIA GeForce RTX 3090', 'RTX3090', '24GB GDDR6X, Ray Tracing', '', 95000.00, 100000.00, 0, 2, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(13, 4, 3, 1, 'DDR4 RAM 8GB', 'Corsair-Vengeance-8GB', 'DDR4 3200MHz', '', 1500.00, 1800.00, 0, 10, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(14, 4, 3, 1, 'DDR4 RAM 16GB', 'Corsair-Vengeance-16GB', 'DDR4 3200MHz', '', 2800.00, 3200.00, 0, 8, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(15, 4, 3, 1, 'DDR4 RAM 32GB', 'Corsair-Vengeance-32GB', 'DDR4 3600MHz', '', 5800.00, 6500.00, 0, 6, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(16, 4, 3, 1, 'SSD 256GB', 'Samsung-256GB-SSD', 'NVMe M.2, 3500MB/s', '', 2200.00, 2600.00, 0, 10, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(17, 4, 3, 1, 'SSD 512GB', 'Samsung-512GB-SSD', 'NVMe M.2, 3500MB/s', '', 3500.00, 4000.00, 0, 8, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(18, 4, 3, 1, 'SSD 1TB', 'Samsung-1TB-SSD', 'NVMe M.2, 3500MB/s', '', 5800.00, 6400.00, 0, 6, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(19, 4, 3, 1, 'HDD 1TB', 'Seagate-1TB', '7200RPM, 64MB Cache', '', 2200.00, 2600.00, 0, 10, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(20, 4, 3, 1, 'HDD 2TB', 'Seagate-2TB', '7200RPM, 128MB Cache', '', 3500.00, 4000.00, 0, 8, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(21, 4, 3, 1, 'Monitor 24 inch', 'Acer-24FHD', '1080p, 75Hz, IPS', '', 6500.00, 7200.00, 0, 4, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(22, 4, 3, 1, 'Monitor 27 inch', 'Acer-27FHD', '1080p, 144Hz, IPS', '', 9500.00, 10500.00, 0, 4, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(23, 4, 3, 1, 'Monitor 32 inch', 'LG-32QHD', '1440p, 144Hz, IPS', '', 14500.00, 15800.00, 0, 2, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(24, 4, 3, 1, 'Motherboard ATX', 'ASUS-B560', 'Supports 10th/11th Gen Intel, DDR4', '', 7500.00, 8200.00, 0, 5, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(25, 4, 3, 1, 'Motherboard Micro-ATX', 'MSI-B450M', 'Supports AMD Ryzen, DDR4', '', 5500.00, 6200.00, 0, 5, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(26, 4, 3, 1, 'Power Supply 500W', 'Corsair-500W', '80 Plus Bronze, Modular', '', 2800.00, 3200.00, 0, 8, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(27, 4, 3, 1, 'Power Supply 650W', 'Corsair-650W', '80 Plus Gold, Modular', '', 4500.00, 5000.00, 3, 6, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(28, 4, 3, 1, 'Power Supply 750W', 'Corsair-750W', '80 Plus Gold, Fully Modular', '', 5800.00, 6400.00, 0, 4, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(29, 4, 3, 1, 'PC Case Mid Tower', 'NZXT-H510', 'ATX, Tempered Glass', '', 3800.00, 4200.00, 0, 6, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(30, 4, 3, 1, 'PC Case Full Tower', 'NZXT-H710', 'E-ATX, Tempered Glass', '', 6500.00, 7200.00, 0, 4, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(31, 4, 3, 1, 'Mechanical Keyboard', 'Logitech-G413', 'Mechanical Red Switches, RGB', '', 2500.00, 2800.00, 0, 10, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(32, 4, 3, 1, 'Gaming Keyboard', 'Razer-Blackwidow', 'Mechanical Green Switches, RGB', '', 4800.00, 5200.00, 0, 8, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(33, 4, 3, 1, 'Gaming Mouse', 'Logitech-G502', 'Wired, 16000 DPI', '', 2800.00, 3200.00, 0, 10, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(34, 4, 3, 1, 'Wireless Mouse', 'Razer-Basilisk', 'Wireless, RGB, 26000 DPI', '', 4200.00, 4800.00, 0, 8, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(35, 4, 3, 1, 'Gaming Headset', 'HyperX-CloudII', '7.1 Surround, USB', '', 3500.00, 4000.00, 0, 6, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(36, 4, 3, 1, 'Wireless Headset', 'SteelSeries-Arctis7', 'Wireless, 7.1 Surround', '', 6500.00, 7200.00, 0, 4, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(37, 4, 3, 1, 'Acer Aspire 5 Laptop', 'A515-56', 'Intel i5, 8GB RAM, 512GB SSD, 15.6\"', '', 28500.00, 32000.00, 0, 3, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(38, 4, 3, 1, 'ASUS VivoBook Laptop', 'X415JA', 'Intel i3, 4GB RAM, 256GB SSD, 14\"', '', 22500.00, 25000.00, 0, 3, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(39, 4, 3, 1, 'Lenovo IdeaPad 3 Laptop', '15ADA6', 'AMD Ryzen 5, 8GB RAM, 512GB SSD, 15.6\"', '', 32500.00, 35000.00, 0, 3, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(40, 4, 3, 1, 'MSI Gaming Laptop', 'GF63-Thin', 'Intel i7, RTX 3050, 16GB RAM, 512GB SSD, 15.6\"', '', 48500.00, 52000.00, 0, 2, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(41, 4, 3, 1, 'Dell XPS 13 Laptop', 'XPS-13', 'Intel i7, 16GB RAM, 1TB SSD, 13.3\"', '', 78500.00, 82000.00, 0, 2, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(42, 4, 3, 1, 'Canon Printer', 'Canon-G3010', 'InkTank, Wireless, Print/Scan/Copy', '', 8500.00, 9200.00, 0, 5, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(43, 4, 3, 1, 'Epson Printer', 'Epson-L3150', 'InkTank, Wireless, Print/Scan/Copy', '', 9500.00, 10200.00, 0, 5, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(44, 4, 3, 1, 'TP-Link Router', 'Archer-C6', 'Gigabit, Dual Band', '', 2800.00, 3200.00, 0, 8, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(45, 4, 3, 1, 'ASUS Router', 'RT-AX55', 'WiFi 6, Dual Band', '', 5800.00, 6400.00, 0, 6, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(46, 4, 3, 1, 'Logitech Webcam', 'C920', '1080p, USB', '', 3500.00, 4000.00, 0, 8, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(47, 4, 3, 1, 'Razer Webcam', 'Kiyo', '1080p, Built-in Ring Light', '', 4800.00, 5200.00, 4, 6, '1 Year', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(48, 4, 3, 1, 'External HDD 1TB', 'Seagate-Exp-1TB', 'USB 3.0 Portable HDD', '', 2800.00, 3200.00, 0, 10, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(49, 4, 3, 1, 'External HDD 2TB', 'Seagate-Exp-2TB', 'USB 3.0 Portable HDD', '', 4500.00, 5000.00, 0, 8, '2 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(50, 4, 3, 1, 'External SSD 1TB', 'Samsung-T5-1TB', 'USB-C Portable SSD', '', 6500.00, 7200.00, 0, 6, '3 Years', 1, 29, '2025-09-03 14:24:19', NULL, NULL),
(51, 4, 3, 2, 'ASUS Laptop Set', 'X415EA-Set', 'Intel i5, 8GB RAM, 512GB SSD + Free Bag', '', 34500.00, 38000.00, 0, 3, '2 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(52, 4, 3, 2, 'Acer Laptop Set', 'Aspire5-Set', 'Intel i3, 4GB RAM, 256GB SSD + Free Mouse', '', 28500.00, 31000.00, 0, 3, '2 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(53, 4, 3, 2, 'Lenovo Laptop Set', 'IdeaPad3-Set', 'AMD Ryzen 5, 8GB RAM, 512GB SSD + Free Bag', '', 38500.00, 42000.00, 0, 3, '2 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(54, 4, 3, 2, 'MSI Gaming Laptop Set', 'GF63-Thin-Set', 'Intel i7, RTX 3050, 16GB RAM, 512GB SSD + Headset', '', 51500.00, 55000.00, 0, 2, '2 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(55, 5, 4, 2, 'RTX 3060 + 650W PSU Bundle', 'RTX3060-PSU', '12GB GDDR6 GPU + 80Plus Gold PSU', '', 29500.00, 33000.00, 0, 3, '3 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(56, 5, 4, 2, 'RTX 3070 + 750W PSU Bundle', 'RTX3070-PSU', '8GB GDDR6 GPU + 80Plus Gold PSU', '', 39000.00, 43000.00, 0, 2, '3 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(57, 4, 3, 2, 'Logitech Keyboard + Mouse Set', 'MK270', 'Wireless Combo', '', 2200.00, 2500.00, 0, 10, '1 Year', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(58, 4, 3, 2, 'Razer Keyboard + Mouse Set', 'Cynosa-Bundle', 'RGB Keyboard + Mouse', '', 4500.00, 5000.00, 0, 6, '1 Year', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(59, 4, 3, 2, 'Corsair RAM Set 16GB (2x8GB)', 'Vengeance-16GB-Kit', 'DDR4 3200MHz', '', 5200.00, 5800.00, 0, 6, '2 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(60, 4, 3, 2, 'Corsair RAM Set 32GB (2x16GB)', 'Vengeance-32GB-Kit', 'DDR4 3600MHz', '', 10500.00, 11500.00, 0, 4, '2 Years', 1, 29, '2025-09-03 14:27:54', NULL, NULL),
(61, 5, 3, NULL, 'Corsair RAM 2Set 32GB (2x16GB)', 'sd', 'asd', '', 2.00, 2.00, 0, 2, 'asd', 0, 9, '2025-09-04 15:26:57', '2025-09-04 15:40:12', 9),
(62, 5, 3, NULL, 'DSA', 'DSA', 'DSA', '', 2.00, 2.00, 0, 2, 'SDSADAS', 1, 9, '2025-09-05 00:17:45', '2025-09-05 00:17:58', 9);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('admin','cashier','warehouse_manager') NOT NULL,
  `warehouse_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `name`, `email`, `role`, `warehouse_id`) VALUES
(1, 'jessie', 'jessie@gmail.com', 'admin', NULL),
(2, 'james', 'james@gmail.com', 'admin', NULL),
(3, 'dd', 'dd', '', NULL),
(4, 'jj1', 'hh', '', NULL),
(5, 'jj', 'jj', '', NULL),
(6, 'jj', 'sdsa', 'admin', NULL),
(7, 'jjj', 'jjj', 'admin', NULL),
(8, 'qwe', 'qwe', 'admin', NULL),
(9, 'GG', 'GG', 'admin', NULL),
(10, 'asd', 'asd', 'admin', NULL),
(11, 'Sandy Jean A. Panong', 'sandy@gmail.com', 'admin', NULL),
(12, 'admin', 'admin3', 'admin', NULL),
(13, 'admin123', 'admin123@gmail.com', 'admin', NULL),
(14, 'dsa', 'sdsa@dsa', 'warehouse_manager', 2),
(15, 'sdas', 'sdsa@dsa', 'warehouse_manager', 1),
(16, 'dsa', 'sdsa@dsa', 'cashier', NULL),
(17, 'Jessie', 'JessieJamesParajes@gmail.com', 'admin', NULL),
(18, 'JJ', 'JessieJamesParajes@gmail.com', 'admin', NULL),
(19, 'Jessie James', 'jeca.parajes.coc@phinmaed.com', 'admin', NULL),
(21, 'gg', 'sdf@gds', 'warehouse_manager', 1),
(22, 'dsa', 'ad@dsad', 'cashier', NULL),
(23, '12345', 'sdf@gds', 'admin', NULL),
(24, 'warehouse1', 'jeca.parajes.coc@phinmaed.com', 'warehouse_manager', 4),
(25, 'warehouse2', 'jeca.parajes.coc@phinmaed.com', 'warehouse_manager', 5),
(26, 'karel', 'jeca.parajes.coc@gmail.com', 'warehouse_manager', 6),
(27, 'paul', 'jeca.parajes.coc@gmail.com', 'warehouse_manager', 7),
(28, 'cashier1', 'jessiejamesparajes@gmail.com', 'cashier', NULL),
(29, 'Jessie James C. Parajes', 'jessiejamesparajes@gmail.com', 'admin', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `unit_tbl`
--

CREATE TABLE `unit_tbl` (
  `unit_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `unit_tbl`
--

INSERT INTO `unit_tbl` (`unit_id`, `name`) VALUES
(1, 'Piece'),
(2, 'Set');

-- --------------------------------------------------------

--
-- Table structure for table `userlogin`
--

CREATE TABLE `userlogin` (
  `user_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `userlogin`
--

INSERT INTO `userlogin` (`user_id`, `staff_id`, `username`, `password_hash`, `is_active`) VALUES
(1, 1, 'admin', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 1),
(2, 2, 'admin2', '41e5653fc7aeb894026d6bb7b2db7f65902b454945fa8fd65a6327047b5277fb', 1),
(3, 3, 'jj', '123', 1),
(4, 4, 'jj1', '$2y$10$Y0akbVy/PQWsy25cmjU6K.zfS1QROML2jcEbsIuOZ6HXUXjr2znpG', 1),
(5, 5, 'jj', '$2y$10$hK7UAeo4.VbMqfD1kF7vQ.iLpBoVlGWToS00iThJOycHeZbWkd2q6', 1),
(6, 6, 'dsad', '$2y$10$WwcUn7OKNMFrd/rIOBDpVuZ41YJzFlXMIdB6mBOd9.Rndl5g8vENW', 1),
(7, 7, 'jjj', '$2y$10$OCJDqTSDkA4FCgB8qAjLuearExJrNuHxhN10wnNGQQDP3ew8kjguC', 1),
(8, 8, 'qwe', '$2y$10$I.KgJzTfLfgyRU/OpioQoeU/46/7jfAsVCEKO0jLpGoQBFJlEPy8y', 1),
(9, 9, 'GG', '$2y$10$0RG3kyWeWFsaY6tlNNcGPehDaB40Y/x5LxNxdprM8QXearD9rsCP.', 1),
(10, 10, 'asd', '$2y$10$LWVWpQIIA5YJA8raAhi/a.QBww1v4VBXCJ4ONQaa7ZSwu4TVFT0Qe', 1),
(11, 11, 'sandykwaaa', '$2y$10$jMuUCM8qG7weWXMLNsmnd.5jr6Szm4VXleBc7PK9za.Nbwsez7hBK', 1),
(12, 12, 'admin3', '$2y$10$3lE4L0WVario7s.2iUYYy.rt8chr8oKZZ6wtWxifPTc.fq7RyVj8m', 1),
(13, 13, 'admin123', '$2y$10$pA5YkaYxx889jUxEbUdvKuZe2IZXwI3U37dscmBIbkhkoA2iIr28m', 1),
(14, 14, 'dsa', '$2y$10$gVeQ3lopC0Z6khWVLPQdAOBS5rhNjuFurlWvga7q4XBjzzCt.Dev.', 1),
(15, 15, 'sdas', '$2y$10$kN1ZVsJ0mfdeXUCBh/BRL.FY1ofvta2//XcNg/pOcgh8/vflVGvse', 1),
(16, 16, 'dsad', '$2y$10$Aa9wigf3bg5KS6CDwiux9.mJyxH7XkLGP38s5WLUDmLwkAcMBIdPy', 1),
(17, 17, 'JJ', '$2y$10$8mwUfs8BDTNaQ1VyjxDxzOTRM2TyxFaJXAcsDaqE05dXA4ZhGqxhy', 1),
(18, 18, 'JJ', '$2y$10$1E3roriiXqWTVEd2nlezZOWSH5KzULDFkYoGafA9IcO1BECYyrtNG', 1),
(19, 19, 'James', '$2y$10$SjmEk4IsNMMoADXXVXU9je.rh0kBbCSlKPZVyLR.wwEiliHbQDUIi', 1),
(20, 21, 'fds', '$2y$10$CAchgV2lOZpq2wFYdaDx/eTw.i3hcvHbqY3Qvl49Yg64B62hztrrO', 0),
(21, 22, 'dsa', '$2y$10$Rnp4a/FL8QNwhDhVoPT9reUBrdmRS/Em93ec04cqdHKU8Oj0pvjOS', 0),
(22, 23, '12345', '$2y$10$L2O0qhuvuFLd18PlvW6IEeYHuCr.hrhVBnUrRT.7p2gUGyialNqxi', 0),
(23, 24, 'warehouse1', '$2y$10$UHJOVwcQgwgrv3eVBbbYNu2zX8VTzMuYc7HlGsVL/XfxaDpE3dHTq', 1),
(24, 25, 'warehouse2', '$2y$10$03PNwKZuxC4b7hUIu9sZF.11.xaqKlOCu2d314KUAvDUCkovral/O', 1),
(25, 26, 'karel', '$2y$10$7K.Ujk9O1ZsWw6/Kamt3ROHoMmGQGQEZ1MATuxZT1NlQB5yVTfTye', 1),
(26, 27, 'paul', '$2y$10$zkRC.U.ThaYQOnkC.5H7KOH1jZl/O5U/M0EVL/A5BRVmLDxef/wli', 1),
(27, 28, 'cashier1', '$2y$10$mcA0VdBgG1H5TDDpxOMZC.w5NU4tIxttsIwXhTHVDoDasRtjSiJX.', 1),
(28, 29, 'JessieJames', '$2y$10$mupf3V7miV81qJDZfOSJgukjYZUkjFKxkh6oxMeQICK9K9hEj2Bsy', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`brand_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`),
  ADD KEY `unit_id` (`unit_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `updated_by` (`updated_by`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD KEY `warehouse_id` (`warehouse_id`);

--
-- Indexes for table `unit_tbl`
--
ALTER TABLE `unit_tbl`
  ADD PRIMARY KEY (`unit_id`);

--
-- Indexes for table `userlogin`
--
ALTER TABLE `userlogin`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brand`
--
ALTER TABLE `brand`
  MODIFY `brand_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `unit_tbl`
--
ALTER TABLE `unit_tbl`
  MODIFY `unit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `userlogin`
--
ALTER TABLE `userlogin`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`brand_id`) REFERENCES `brand` (`brand_id`),
  ADD CONSTRAINT `product_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`),
  ADD CONSTRAINT `product_ibfk_4` FOREIGN KEY (`unit_id`) REFERENCES `unit_tbl` (`unit_id`),
  ADD CONSTRAINT `product_ibfk_7` FOREIGN KEY (`created_by`) REFERENCES `staff` (`staff_id`),
  ADD CONSTRAINT `product_ibfk_8` FOREIGN KEY (`updated_by`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `userlogin`
--
ALTER TABLE `userlogin`
  ADD CONSTRAINT `userlogin_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
