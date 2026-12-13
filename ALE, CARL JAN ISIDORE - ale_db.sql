-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 07:08 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ale_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `data_customers`
--

CREATE TABLE `data_customers` (
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `city` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_customers`
--

INSERT INTO `data_customers` (`customer_id`, `first_name`, `last_name`, `email`, `phone`, `city`) VALUES
(1, 'Juan', 'Dela Cruz', 'juan.delacruz@email.com', '09123456789', 'Manila'),
(2, 'Maria', 'Santos', 'maria.santos@email.com', '09234567890', 'Cebu City'),
(3, 'Jose', 'Rizal', 'jose.rizal@email.com', '09345678901', 'Calcalog'),
(4, 'Ana', 'Reyes', 'ana.reyes@email.com', '09456789012', 'Davao City'),
(5, 'Pedro', 'Penduko', 'pedro.penduko@email.com', '09567890123', 'Quezon City'),
(6, 'Clara', 'Lim', 'clara.lim@email.com', '09678901234', 'Makati'),
(7, 'Antonio', 'Luna', 'antonio.luna@email.com', '09789012345', 'Iloilo City'),
(8, 'Gabriela', 'Silang', 'gabriela.silang@email.com', '09890123456', 'Vigan'),
(9, 'Emilio', 'Aguinaldo', 'emilio.aguinaldo@email.com', '09901234567', 'Kawit'),
(10, 'Andres', 'Bonifacio', 'andres.bonifacio@email.com', '09012345678', 'Manila'),
(11, 'Melchora', 'Aquino', 'melchora.aquino@email.com', '09112233445', 'Quezon City'),
(12, 'Tandang', 'Sora', 'tandang.sora@email.com', '09223344556', 'Caloocan'),
(13, 'Ramon', 'Magsaysay', 'ramon.magsaysay@email.com', '09334455667', 'Zambales'),
(14, 'Manuel', 'Quezon', 'manuel.quezon@email.com', '09445566778', 'Tayabas'),
(15, 'Sergio', 'Osmena', 'sergio.osmena@email.com', '09556677889', 'Cebu'),
(16, 'Elpidio', 'Quirino', 'elpidio.quirino@email.com', '09667788990', 'Vigan'),
(17, 'Carlos', 'Garcia', 'carlos.garcia@email.com', '09778899001', 'Bohol'),
(18, 'Diosdado', 'Macapagal', 'diosdado.macapagal@email.com', '09889900112', 'Pampanga'),
(19, 'Ferdinand', 'Marcos', 'ferdinand.marcos@email.com', '09990011223', 'Ilocos Norte'),
(20, 'Corazon', 'Aquino', 'corazon.aquino@email.com', '09101112233', 'Tarlac');

-- --------------------------------------------------------

--
-- Table structure for table `data_products`
--

CREATE TABLE `data_products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `price` decimal(10,0) NOT NULL,
  `stock_quantity` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_products`
--

INSERT INTO `data_products` (`product_id`, `product_name`, `category`, `price`, `stock_quantity`) VALUES
(1, 'Wireless Mouse', 'Accessories', 20, 150),
(2, 'Mechanical Keyboard', 'Accessories', 80, 80),
(3, 'USB-C Hub', 'Accessories', 35, 120),
(4, '27-inch Monitor', 'Displays', 229, 40),
(5, '24-inch Monitor', 'Displays', 149, 55),
(6, 'Laptop Stand', 'Accessories', 30, 95),
(7, 'Webcam 1080p', 'Peripherals', 50, 70),
(8, 'Noise-Cancelling Headset', 'Audio', 129, 60),
(9, 'Bluetooth Speaker', 'Audio', 60, 85),
(10, 'External SSD 1TB', 'Storage', 99, 100),
(11, 'External HDD 2TB', 'Storage', 74, 90),
(12, 'USB Flash Drive 64GB', 'Storage', 13, 300),
(13, 'Office Chair', 'Furniture', 189, 25),
(14, 'Standing Desk', 'Furniture', 349, 15),
(15, 'Desk Lamp', 'Furniture', 25, 110),
(16, 'Wi-Fi Router', 'Networking', 89, 65),
(17, 'Ethernet Cable 5m', 'Networking', 9, 250),
(18, 'Laptop Backpack', 'Accessories', 44, 75),
(19, 'Wireless Charger', 'Accessories', 22, 130),
(20, 'Portable Projector', 'Displays', 259, 20);

-- --------------------------------------------------------

--
-- Table structure for table `data_sales`
--

CREATE TABLE `data_sales` (
  `sales_id` int(11) NOT NULL,
  `customer_id` int(100) NOT NULL,
  `product_id` int(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `total_price` int(20) NOT NULL,
  `sale_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_sales`
--

INSERT INTO `data_sales` (`sales_id`, `customer_id`, `product_id`, `quantity`, `total_price`, `sale_date`) VALUES
(1, 1, 1, 2, 900, '2026-10-01'),
(2, 1, 3, 1, 1500, '2026-10-02'),
(3, 2, 4, 5, 225, '2026-10-03'),
(4, 3, 11, 1, 850, '2026-10-04'),
(5, 4, 2, 3, 660, '2026-10-05'),
(6, 5, 6, 2, 700, '2026-10-06'),
(7, 6, 12, 1, 1250, '2026-10-07'),
(8, 7, 1, 1, 450, '2026-10-08'),
(9, 8, 7, 2, 560, '2026-10-09'),
(10, 9, 23, 1, 499, '2026-10-10'),
(11, 10, 24, 2, 700, '2026-10-11'),
(12, 11, 25, 3, 840, '2026-10-12'),
(13, 12, 1, 1, 450, '2026-10-13'),
(14, 13, 3, 2, 3000, '2026-10-14'),
(15, 14, 5, 4, 720, '2026-10-15'),
(16, 15, 11, 1, 850, '2026-10-16'),
(17, 1, 2, 2, 440, '2026-10-17'),
(18, 2, 3, 1, 1500, '2026-10-18'),
(19, 3, 1, 3, 1350, '2026-10-19'),
(20, 4, 12, 1, 1250, '2026-10-20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `data_customers`
--
ALTER TABLE `data_customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `data_products`
--
ALTER TABLE `data_products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `data_sales`
--
ALTER TABLE `data_sales`
  ADD PRIMARY KEY (`sales_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `data_customers`
--
ALTER TABLE `data_customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `data_products`
--
ALTER TABLE `data_products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `data_sales`
--
ALTER TABLE `data_sales`
  MODIFY `sales_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
