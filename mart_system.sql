-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 09, 2025 at 07:48 AM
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
-- Database: `mart_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Food & Beverages', 'Food items and drinks', '2025-09-06 15:11:49', '2025-09-06 15:11:49'),
(2, 'Electronics', 'Electronic devices and accessories', '2025-09-06 15:11:49', '2025-09-06 15:11:49'),
(3, 'Clothing', 'Apparel and fashion items', '2025-09-06 15:11:49', '2025-09-06 15:11:49'),
(4, 'Health & Beauty', 'Health and beauty products', '2025-09-06 15:11:49', '2025-09-06 15:11:49'),
(5, 'Home & Garden', 'Home and garden supplies', '2025-09-06 15:11:49', '2025-09-06 15:11:49');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_number` varchar(20) NOT NULL,
  `cashier_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `tax_amount` decimal(10,2) DEFAULT 0.00,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','other') DEFAULT 'cash',
  `order_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `cashier_id`, `subtotal`, `tax_amount`, `total_amount`, `payment_method`, `order_date`) VALUES
(1, 'ORD-20250907-3408', 1, 44.99, 4.50, 49.49, 'cash', '2025-09-07 08:16:33'),
(2, 'ORD-20250907-5206', 1, 149.96, 15.00, 164.96, 'cash', '2025-09-07 08:37:56'),
(3, 'ORD-20250907-9074', 1, 59.98, 6.00, 65.98, 'cash', '2025-09-07 08:42:18'),
(4, 'ORD-20250907-9728', 1, 29.99, 3.00, 32.99, 'cash', '2025-09-07 08:42:59'),
(5, 'ORD-20250908-3124', 1, 79.98, 8.00, 87.98, 'cash', '2025-09-08 12:07:46'),
(6, 'ORD-20250908-5362', 1, 39.99, 4.00, 43.99, 'cash', '2025-09-08 12:11:37'),
(7, 'ORD-20250908-3949', 1, 39.99, 4.00, 43.99, 'cash', '2025-09-08 12:15:52'),
(8, 'ORD-20250908-1604', 1, 39.99, 4.00, 43.99, 'cash', '2025-09-08 12:21:15'),
(9, 'ORD-20250908-3571', 1, 119.97, 12.00, 131.97, 'cash', '2025-09-08 12:35:22');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`, `total_price`) VALUES
(1, 1, 1, 2, 2.50, 5.00),
(2, 1, 5, 1, 39.99, 39.99),
(3, 2, 5, 3, 39.99, 119.97),
(4, 2, 3, 1, 29.99, 29.99),
(5, 3, 3, 2, 29.99, 59.98),
(6, 4, 3, 1, 29.99, 29.99),
(7, 5, 5, 2, 39.99, 79.98),
(8, 6, 5, 1, 39.99, 39.99),
(9, 7, 5, 1, 39.99, 39.99),
(10, 8, 5, 1, 39.99, 39.99),
(11, 9, 5, 3, 39.99, 119.97);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `barcode` varchar(100) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `min_stock_level` int(11) DEFAULT 5,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `barcode`, `category_id`, `price`, `cost`, `stock_quantity`, `min_stock_level`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Coca Cola 500ml', '1234567890123', 1, 2.50, 1.50, 98, 10, NULL, '2025-09-06 15:11:49', '2025-09-07 08:16:33'),
(2, 'Samsung Galaxy Earbuds', '2345678901234', 2, 129.99, 80.00, 25, 5, NULL, '2025-09-06 15:11:49', '2025-09-06 15:11:49'),
(3, 'Nike T-Shirt', '3456789012345', 3, 29.99, 15.00, 46, 10, NULL, '2025-09-06 15:11:49', '2025-09-07 08:42:59'),
(4, 'Shampoo 250ml', '4567890123456', 4, 8.99, 5.00, 75, 15, NULL, '2025-09-06 15:11:49', '2025-09-06 15:11:49'),
(5, 'Garden Hose 10m', '5678901234567', 5, 39.99, 25.00, 10, 5, NULL, '2025-09-06 15:11:49', '2025-09-08 12:35:54');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_value`) VALUES
(1, 'tax_rate', '0.10');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT '',
  `password` varchar(255) NOT NULL,
  `role` enum('admin','cashier') DEFAULT 'cashier',
  `full_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `full_name`, `created_at`, `updated_at`, `is_active`) VALUES
(1, 'admin', 'admin@mart.com', '$2y$10$rszWI1sJ03gOs/fpjB8gVO8pKEeLuKQJgNtpz.CgFCCzmUANKHGuC', 'admin', 'System Administrator', '2025-09-06 15:11:49', '2025-09-06 15:33:14', 1),
(2, 'faraz', 'faraz@gmail.com', '$2y$10$O8KkVQKN2A.wTQjc0FXMmOfqAXBWlz/kLMf49MdKTpNhzVtOdshDK', 'cashier', 'Faraz', '2025-09-07 08:45:22', '2025-09-07 08:45:22', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `idx_orders_date` (`order_date`),
  ADD KEY `idx_orders_cashier` (`cashier_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order_items_order` (`order_id`),
  ADD KEY `idx_order_items_product` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `barcode` (`barcode`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `idx_products_barcode` (`barcode`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`cashier_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
