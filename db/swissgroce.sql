-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 23, 2020 at 10:22 AM
-- Server version: 10.4.8-MariaDB
-- PHP Version: 7.2.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `swissgroce`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` int(11) NOT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `role_id`, `avatar`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Shakhawat Vaia', 'admin@swissgroce.com', '$2y$10$tuyWBV7iTTwCA1UTU7x9heX7jIo9ncz0DFLBI/Ejy1iLxW2e2WHzK', 1, 'avatar5e5b929a67826.jpeg', 1, '2020-03-22 10:14:02', '2020-03-01 04:47:10'),
(2, 'Arifuzzaman', 'arifuzzaman@gmail.com', '$2y$10$TFVEFfcRIPt2d58UifI.Q.tPGgzP3L1N6r1V6iYL4mqLk0Kc8ROTW', 2, 'banner_image_5e56537be26c9.jpeg', 1, '2020-02-26 05:16:11', '2020-03-01 00:16:07');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `brand_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand_native_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brand_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `brand_name`, `brand_native_name`, `brand_logo`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Limmex', 'Limmex', '5e0da30737af7.png', 1, '2020-01-02 02:00:07', '2020-01-02 02:00:07'),
(2, 'Automation', 'Limmex Automation', '5e0da43ba47bd.png', 1, '2020-01-02 02:02:06', '2020-01-02 02:05:15'),
(3, 'Constructions', 'Limmex Construction', '5e0da3b606904.png', 1, '2020-01-02 02:03:02', '2020-01-02 02:21:09'),
(5, 'Teer', 'Teer', '5e11c047bb9b8.png', 1, '2020-01-05 04:54:00', '2020-01-05 04:54:00'),
(6, 'Boshundara', 'dddd', '5e11c06b5596e.png', 1, '2020-01-05 04:54:35', '2020-01-05 04:54:35'),
(7, 'Dog Foods', 'kuttar khanas', '5e11c08202f8f.png', 0, '2020-01-05 04:54:58', '2020-01-12 05:29:30'),
(8, 'All Time', 'All Time', '5e11c09170ec2.png', 1, '2020-01-05 04:55:13', '2020-01-05 04:55:13'),
(9, 'Fresh', 'Fresh', '5e27ec26443e3.png', 1, '2020-01-22 00:31:02', '2020-01-22 00:31:02'),
(10, 'Pran', 'pran', '5e27ec3a334a7.png', 1, '2020-01-22 00:31:22', '2020-01-22 00:31:22');

-- --------------------------------------------------------

--
-- Table structure for table `campaigns`
--

CREATE TABLE `campaigns` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `end_date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campaigns`
--

INSERT INTO `campaigns` (`id`, `title`, `image`, `meta_image`, `start_date`, `end_date`, `status`, `created_at`, `updated_at`) VALUES
(1, '30% discount on Deol products', 'banner_image_5e32d9e48ab11.webp', 'meta_image5e32d9e618442.webp', NULL, NULL, 1, '2020-01-30 00:44:11', '2020-01-30 07:29:39'),
(6, '10% discount on dim baji', 'banner_image_5e67346592597.jpeg', 'meta_image5e6734670a4a5.jpeg', NULL, NULL, 1, '2020-03-10 00:32:07', '2020-03-10 00:32:07'),
(7, 'Eid Damaka Discount up to 30%', 'banner_image_5e675d2c6049b.webp', 'meta_image5e675d2d136e8.webp', NULL, NULL, 1, '2020-03-10 03:26:05', '2020-03-10 03:26:05');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_native_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `home_view` tinyint(4) NOT NULL DEFAULT 1,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `category_native_name`, `icon`, `home_view`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Baby Cares', 'Polapainer Care', '5e66252d93036.png', 1, 1, '2019-12-31 03:35:39', '2020-03-09 05:14:55'),
(3, 'Fish', 'Mas', '5e66261dc776e.png', 1, 1, '2019-12-31 03:40:36', '2020-03-09 05:18:53'),
(4, 'Pets Care', 'Kuttar Khaddo', '5e0b3d6bf3294.png', 1, 1, '2019-12-31 06:22:04', '2020-03-09 05:25:01'),
(5, 'Food Items', 'Khabar Samogri', '5e0b42b562923.png', 1, 1, '2019-12-31 06:44:37', '2019-12-31 06:44:37'),
(6, 'Fruits & Vegitable', 'Fol & Shobzi', '5e243bb4a16d6.png', 1, 1, '2020-01-19 05:21:28', '2020-01-19 05:21:28'),
(7, 'chicken & Meat', 'Murgi & Mangsho', '5e662750f2ea7.png', 1, 1, '2020-03-09 05:24:01', '2020-03-09 05:24:01'),
(8, 'Masala', 'Moshla', '5e66282e6a383.png', 1, 1, '2020-03-09 05:27:42', '2020-03-09 05:27:42');

-- --------------------------------------------------------

--
-- Table structure for table `currency`
--

CREATE TABLE `currency` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 = inactive , 1= 0 active',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currency`
--

INSERT INTO `currency` (`id`, `country`, `currency`, `code`, `symbol`, `currency_status`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Albania', 'Leke', 'ALL', 'Lek', 0, 1, NULL, NULL),
(2, 'America', 'Dollars', 'USD', '$', 0, 1, NULL, NULL),
(3, 'Afghanistan', 'Afghanis', 'AFN', '؋', 0, 1, NULL, NULL),
(4, 'Argentina', 'Pesos', 'ARS', '$', 0, 1, NULL, NULL),
(5, 'Aruba', 'Guilders', 'AWG', 'ƒ', 0, 1, NULL, NULL),
(6, 'Australia', 'Dollars', 'AUD', '$', 0, 1, NULL, NULL),
(7, 'Azerbaijan', 'New Manats', 'AZN', 'ман', 0, 1, NULL, NULL),
(8, 'Bahamas', 'Dollars', 'BSD', '$', 0, 1, NULL, NULL),
(9, 'Barbados', 'Dollars', 'BBD', '$', 0, 1, NULL, NULL),
(10, 'Belarus', 'Rubles', 'BYR', 'p.', 0, 1, NULL, NULL),
(11, 'Belgium', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(12, 'Beliz', 'Dollars', 'BZD', 'BZ$', 0, 1, NULL, NULL),
(13, 'Bermuda', 'Dollars', 'BMD', '$', 0, 1, NULL, NULL),
(14, 'Bolivia', 'Bolivianos', 'BOB', '$b', 0, 1, NULL, NULL),
(15, 'Bosnia and Herzegovina', 'Convertible Marka', 'BAM', 'KM', 0, 1, NULL, NULL),
(16, 'Botswana', 'Pula', 'BWP', 'P', 0, 1, NULL, NULL),
(17, 'Bulgaria', 'Leva', 'BGN', 'лв', 0, 1, NULL, NULL),
(18, 'Brazil', 'Reais', 'BRL', 'R$', 0, 1, NULL, NULL),
(19, 'Britain (United Kingdom)', 'Pounds', 'GBP', '£', 0, 1, NULL, NULL),
(20, 'Brunei Darussalam', 'Dollars', 'BND', '$', 0, 1, NULL, NULL),
(21, 'Cambodia', 'Riels', 'KHR', '៛', 0, 1, NULL, NULL),
(22, 'Canada', 'Dollars', 'CAD', '$', 0, 1, NULL, NULL),
(23, 'Cayman Islands', 'Dollars', 'KYD', '$', 0, 1, NULL, NULL),
(24, 'Chile', 'Pesos', 'CLP', '$', 0, 1, NULL, NULL),
(25, 'China', 'Yuan Renminbi', 'CNY', '¥', 0, 1, NULL, NULL),
(26, 'Colombia', 'Pesos', 'COP', '$', 0, 1, NULL, NULL),
(27, 'Costa Rica', 'Colón', 'CRC', '₡', 0, 1, NULL, NULL),
(28, 'Croatia', 'Kuna', 'HRK', 'kn', 0, 1, NULL, NULL),
(29, 'Cuba', 'Pesos', 'CUP', '₱', 0, 1, NULL, NULL),
(30, 'Cyprus', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(31, 'Czech Republic', 'Koruny', 'CZK', 'Kč', 0, 1, NULL, NULL),
(32, 'Denmark', 'Kroner', 'DKK', 'kr', 0, 1, NULL, NULL),
(33, 'Dominican Republic', 'Pesos', 'DOP ', 'RD$', 0, 1, NULL, NULL),
(34, 'East Caribbean', 'Dollars', 'XCD', '$', 0, 1, NULL, NULL),
(35, 'Egypt', 'Pounds', 'EGP', '£', 0, 1, NULL, NULL),
(36, 'El Salvador', 'Colones', 'SVC', '$', 0, 1, NULL, NULL),
(37, 'England (United Kingdom)', 'Pounds', 'GBP', '£', 0, 1, NULL, NULL),
(38, 'Euro', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(39, 'Falkland Islands', 'Pounds', 'FKP', '£', 0, 1, NULL, NULL),
(40, 'Fiji', 'Dollars', 'FJD', '$', 0, 1, NULL, NULL),
(41, 'France', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(42, 'Ghana', 'Cedis', 'GHC', '¢', 0, 1, NULL, NULL),
(43, 'Gibraltar', 'Pounds', 'GIP', '£', 0, 1, NULL, NULL),
(44, 'Greece', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(45, 'Guatemala', 'Quetzales', 'GTQ', 'Q', 0, 1, NULL, NULL),
(46, 'Guernsey', 'Pounds', 'GGP', '£', 0, 1, NULL, NULL),
(47, 'Guyana', 'Dollars', 'GYD', '$', 0, 1, NULL, NULL),
(48, 'Holland (Netherlands)', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(49, 'Honduras', 'Lempiras', 'HNL', 'L', 0, 1, NULL, NULL),
(50, 'Hong Kong', 'Dollars', 'HKD', '$', 0, 1, NULL, NULL),
(51, 'Hungary', 'Forint', 'HUF', 'Ft', 0, 1, NULL, NULL),
(52, 'Iceland', 'Kronur', 'ISK', 'kr', 0, 1, NULL, NULL),
(53, 'India', 'Rupees', 'INR', 'Rp', 0, 1, NULL, NULL),
(54, 'Indonesia', 'Rupiahs', 'IDR', 'Rp', 0, 1, NULL, NULL),
(55, 'Iran', 'Rials', 'IRR', '﷼', 0, 1, NULL, NULL),
(56, 'Ireland', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(57, 'Isle of Man', 'Pounds', 'IMP', '£', 0, 1, NULL, NULL),
(58, 'Israel', 'New Shekels', 'ILS', '₪', 0, 1, NULL, NULL),
(59, 'Italy', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(60, 'Jamaica', 'Dollars', 'JMD', 'J$', 0, 1, NULL, NULL),
(61, 'Japan', 'Yen', 'JPY', '¥', 0, 1, NULL, NULL),
(62, 'Jersey', 'Pounds', 'JEP', '£', 0, 1, NULL, NULL),
(63, 'Kazakhstan', 'Tenge', 'KZT', 'лв', 0, 1, NULL, NULL),
(64, 'Korea (North)', 'Won', 'KPW', '₩', 0, 1, NULL, NULL),
(65, 'Korea (South)', 'Won', 'KRW', '₩', 0, 1, NULL, NULL),
(66, 'Kyrgyzstan', 'Soms', 'KGS', 'лв', 0, 1, NULL, NULL),
(67, 'Laos', 'Kips', 'LAK', '₭', 0, 1, NULL, NULL),
(68, 'Latvia', 'Lati', 'LVL', 'Ls', 0, 1, NULL, NULL),
(69, 'Lebanon', 'Pounds', 'LBP', '£', 0, 1, NULL, NULL),
(70, 'Liberia', 'Dollars', 'LRD', '$', 0, 1, NULL, NULL),
(71, 'Liechtenstein', 'Switzerland Francs', 'CHF', 'CHF', 0, 1, NULL, NULL),
(72, 'Lithuania', 'Litai', 'LTL', 'Lt', 0, 1, NULL, NULL),
(73, 'Luxembourg', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(74, 'Macedonia', 'Denars', 'MKD', 'ден', 0, 1, NULL, NULL),
(75, 'Malaysia', 'Ringgits', 'MYR', 'RM', 0, 1, NULL, NULL),
(76, 'Malta', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(77, 'Mauritius', 'Rupees', 'MUR', '₨', 0, 1, NULL, NULL),
(78, 'Mexico', 'Pesos', 'MXN', '$', 0, 1, NULL, NULL),
(79, 'Mongolia', 'Tugriks', 'MNT', '₮', 0, 1, NULL, NULL),
(80, 'Mozambique', 'Meticais', 'MZN', 'MT', 0, 1, NULL, NULL),
(81, 'Namibia', 'Dollars', 'NAD', '$', 0, 1, NULL, NULL),
(82, 'Nepal', 'Rupees', 'NPR', '₨', 0, 1, NULL, NULL),
(83, 'Netherlands Antilles', 'Guilders', 'ANG', 'ƒ', 0, 1, NULL, NULL),
(84, 'Netherlands', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(85, 'New Zealand', 'Dollars', 'NZD', '$', 0, 1, NULL, NULL),
(86, 'Nicaragua', 'Cordobas', 'NIO', 'C$', 0, 1, NULL, NULL),
(87, 'Nigeria', 'Nairas', 'NGN', '₦', 0, 1, NULL, NULL),
(88, 'North Korea', 'Won', 'KPW', '₩', 0, 1, NULL, NULL),
(89, 'Norway', 'Krone', 'NOK', 'kr', 0, 1, NULL, NULL),
(90, 'Oman', 'Rials', 'OMR', '﷼', 0, 1, NULL, NULL),
(91, 'Pakistan', 'Rupees', 'PKR', '₨', 0, 1, NULL, NULL),
(92, 'Panama', 'Balboa', 'PAB', 'B/.', 0, 1, NULL, NULL),
(93, 'Paraguay', 'Guarani', 'PYG', 'Gs', 0, 1, NULL, NULL),
(94, 'Peru', 'Nuevos Soles', 'PEN', 'S/.', 0, 1, NULL, NULL),
(95, 'Philippines', 'Pesos', 'PHP', 'Php', 0, 1, NULL, NULL),
(96, 'Poland', 'Zlotych', 'PLN', 'zł', 0, 1, NULL, NULL),
(97, 'Qatar', 'Rials', 'QAR', '﷼', 0, 1, NULL, NULL),
(98, 'Romania', 'New Lei', 'RON', 'lei', 0, 1, NULL, NULL),
(99, 'Russia', 'Rubles', 'RUB', 'руб', 0, 1, NULL, NULL),
(100, 'Saint Helena', 'Pounds', 'SHP', '£', 0, 1, NULL, NULL),
(101, 'Saudi Arabia', 'Riyals', 'SAR', '﷼', 0, 1, NULL, NULL),
(102, 'Serbia', 'Dinars', 'RSD', 'Дин.', 0, 1, NULL, NULL),
(103, 'Seychelles', 'Rupees', 'SCR', '₨', 0, 1, NULL, NULL),
(104, 'Singapore', 'Dollars', 'SGD', '$', 0, 1, NULL, NULL),
(105, 'Slovenia', 'Euro', 'EUR', '€', 0, 1, NULL, NULL),
(106, 'Solomon Islands', 'Dollars', 'SBD', '$', 0, 1, NULL, NULL),
(107, 'Somalia', 'Shillings', 'SOS', 'S', 0, 1, NULL, NULL),
(108, 'South Africa', 'Rand', 'ZAR', 'R', 0, 1, NULL, NULL),
(109, 'South Korea', 'Won', 'KRW', '₩', 0, 1, NULL, NULL),
(110, 'Spain', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-02-09 00:13:59'),
(111, 'Sri Lanka', 'Rupees', 'LKR', '₨', 0, 1, NULL, '2020-02-03 02:18:58'),
(112, 'Sweden', 'Kronor', 'SEK', 'kr', 0, 1, NULL, NULL),
(113, 'Switzerland', 'Francs', 'CHF', 'CHF', 0, 1, NULL, '2020-02-03 04:35:58'),
(114, 'Suriname', 'Dollars', 'SRD', '$', 0, 1, NULL, NULL),
(115, 'Syria', 'Pounds', 'SYP', '£', 0, 1, NULL, NULL),
(116, 'Taiwan', 'New Dollars', 'TWD', 'NT$', 0, 1, NULL, NULL),
(117, 'Thailand', 'Baht', 'THB', '฿', 0, 1, NULL, NULL),
(118, 'Trinidad and Tobago', 'Dollars', 'TTD', 'TT$', 0, 1, NULL, NULL),
(119, 'Turkey', 'Lira', 'TRY', 'TL', 0, 1, NULL, NULL),
(120, 'Turkey', 'Liras', 'TRL', '£', 0, 1, NULL, NULL),
(121, 'Tuvalu', 'Dollars', 'TVD', '$', 0, 1, NULL, NULL),
(122, 'Ukraine', 'Hryvnia', 'UAH', '₴', 0, 1, NULL, NULL),
(123, 'United Kingdom', 'Pounds', 'GBP', '£', 0, 1, NULL, NULL),
(124, 'United States of America', 'Dollars', 'USD', '$', 1, 1, NULL, '2020-03-05 03:43:06'),
(125, 'Uruguay', 'Pesos', 'UYU', '$U', 0, 1, NULL, '2020-02-03 01:20:55'),
(126, 'Uzbekistan', 'Sums', 'UZS', 'лв', 0, 1, NULL, NULL),
(127, 'Vatican City', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-02-03 23:44:40'),
(128, 'Venezuela', 'Bolivares Fuertes', 'VEF', 'Bs', 0, 1, NULL, '2020-02-03 02:18:46'),
(129, 'Vietnam', 'Dong', 'VND', '₫', 0, 1, NULL, '2020-02-09 00:14:06'),
(130, 'Yemen', 'Rials', 'YER', '﷼', 0, 1, NULL, NULL),
(131, 'Zimbabwe', 'Zimbabwe Dollars', 'ZWD', 'Z$', 0, 1, NULL, '2020-02-03 01:20:40'),
(133, 'Bangladesh', 'bangladeshi taka', 'BDT', '৳', 0, 1, '2020-02-03 00:38:33', '2020-03-05 03:43:06');

-- --------------------------------------------------------

--
-- Table structure for table `current_currencies`
--

CREATE TABLE `current_currencies` (
  `id` int(10) UNSIGNED NOT NULL,
  `currency_id` int(11) NOT NULL,
  `currency_sign` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emails`
--

CREATE TABLE `emails` (
  `id` int(10) UNSIGNED NOT NULL,
  `driver` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `host` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `port` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `encryption` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `from_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `google_analytics`
--

CREATE TABLE `google_analytics` (
  `id` int(10) UNSIGNED NOT NULL,
  `app_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `google_analytics`
--

INSERT INTO `google_analytics` (`id`, `app_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'your_google_analytics_id', 1, NULL, '2020-03-01 00:39:30');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `president` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `parent_id`, `name`, `icon`, `menu_url`, `president`, `status`, `created_at`, `updated_at`) VALUES
(1, 0, 'Administration', 'fa-sitemap', NULL, 1, 0, NULL, NULL),
(2, 0, 'Product', 'fa-diamond', NULL, 2, 0, NULL, NULL),
(3, 0, 'Offers', 'fa-fire', NULL, 3, 0, NULL, NULL),
(4, 0, 'Order', 'fa-first-order', 'order.index', 4, 0, NULL, NULL),
(5, 0, 'Customer', 'fa-group', 'customer.index', 5, 0, NULL, NULL),
(6, 0, 'General Setting', 'fa-cog', NULL, 6, 0, NULL, NULL),
(7, 0, 'Emailing User', 'fa-envelope', 'email.index', 7, 0, NULL, NULL),
(8, 1, 'Role', NULL, 'role.index', 1, 0, NULL, NULL),
(9, 1, 'Manage Admin', NULL, 'admin.index', 2, 0, NULL, NULL),
(10, 2, 'Category', NULL, 'category.index', 1, 0, NULL, NULL),
(11, 2, 'Brand', NULL, 'brand.index', 2, 0, NULL, NULL),
(12, 2, 'Sub Category', NULL, 'sub-category.index', 3, 0, NULL, NULL),
(13, 2, 'Product', NULL, 'product.index', 4, 0, NULL, NULL),
(14, 3, 'Campaign', NULL, 'offer.index', 1, 0, NULL, NULL),
(15, 6, 'Currency Setting', NULL, 'currency.index', 1, 0, NULL, NULL),
(16, 6, 'Pyament Gateway Setting', NULL, 'gateway.index', 2, 0, NULL, NULL),
(17, 6, 'Social Login Setting', NULL, 'social.index', 3, 0, NULL, NULL),
(18, 6, 'Shop Setting', NULL, 'shop.index', 4, 0, NULL, NULL),
(19, 6, 'Page Seting', NULL, 'pages.index', 5, 0, NULL, NULL),
(20, 6, 'Seo Setting', NULL, 'seo.index', 6, 0, NULL, NULL),
(21, 6, 'Messenger & Google Analytics', NULL, 'message.analytics', 7, 0, NULL, NULL),
(22, 6, 'Mail Setting', NULL, 'email-setting.index', 8, 0, NULL, NULL),
(27, 0, 'Report', 'fa-fire', NULL, 9, 0, NULL, NULL),
(28, 27, 'Stock Report', NULL, 'stock.report', 1, 0, NULL, NULL),
(29, 27, 'Sales Report', NULL, 'sales.report', 2, 0, NULL, NULL),
(30, 27, 'Invoice Report', NULL, 'invoice.report', 3, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `messengers`
--

CREATE TABLE `messengers` (
  `id` int(10) UNSIGNED NOT NULL,
  `app_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messengers`
--

INSERT INTO `messengers` (`id`, `app_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'my_facebook_page_id', 1, NULL, '2020-02-27 03:44:42');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_24_062500_create_categories_table', 1),
(5, '2019_12_24_063542_create_sub_categories_table', 1),
(6, '2019_12_24_063938_create_products_table', 1),
(7, '2019_12_24_083508_create_currencies_table', 1),
(8, '2019_12_24_084148_create_current_currencies_table', 1),
(9, '2019_12_24_094706_create_brands_table', 1),
(10, '2019_12_26_112745_create_admins_table', 1),
(11, '2020_01_05_102155_create_sub_category_brands_table', 2),
(14, '2020_01_14_105633_create_product_keywords_table', 3),
(15, '2020_01_19_062248_create_product_images_table', 3),
(16, '2020_01_27_100851_create_campaigns_table', 4),
(21, '2020_02_03_111021_create_social_creadentials_table', 5),
(22, '2020_02_04_055030_create_payment_settings_table', 5),
(24, '2020_02_06_073208_create_seo_settings_table', 6),
(25, '2020_02_06_073820_create_seo_keywords_table', 6),
(26, '2020_02_09_083433_create_shop_settings_table', 7),
(27, '2020_02_05_094536_create_pages_table', 8),
(29, '2020_02_11_094321_create_orders_table', 9),
(30, '2020_02_11_094510_create_order_details_table', 9),
(31, '2020_02_11_121923_create_messengers_table', 10),
(32, '2020_02_11_122454_create_google_analytics_table', 10),
(33, '2020_02_23_054824_create_roles_table', 11),
(34, '2020_02_23_055338_create_menus_table', 11),
(35, '2020_02_23_055421_create_permissions_table', 11),
(36, '2020_02_13_062611_create_shipping_costs_table', 12),
(37, '2020_02_25_123355_create_emails_table', 13),
(38, '2020_03_07_150336_create_customers_table', 14),
(39, '2020_03_22_182842_create_subscribers_table', 14);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int(11) NOT NULL COMMENT 'customer id',
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `total_item` int(11) NOT NULL DEFAULT 0,
  `total_amount` double NOT NULL,
  `total_buying_amount` double NOT NULL DEFAULT 0,
  `cupon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cash_back` double DEFAULT NULL,
  `discount` double NOT NULL,
  `payment_id` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_id` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 not paid 1 = paid',
  `payment_method` tinyint(4) NOT NULL DEFAULT 0,
  `order_date` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `delivery_date` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `delivered_by` int(11) NOT NULL DEFAULT 0,
  `confirmed_by` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 pending,1=on process,2=on delivery,3 = delivered',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_name`, `user_id`, `phone`, `email`, `address`, `shipping_amount`, `total_item`, `total_amount`, `total_buying_amount`, `cupon`, `cash_back`, `discount`, `payment_id`, `payer_id`, `payment_status`, `payment_method`, `order_date`, `delivery_date`, `delivered_by`, `confirmed_by`, `status`, `created_at`, `updated_at`) VALUES
(1001, 'Shakhawat Hossain', 1, '01834394211', 'shakhawatfci@gmail.com', 'feni bangladesh', 20, 3, 300, 280, NULL, NULL, 0, NULL, NULL, 0, 1, '2020-02-28', '', 0, 0, 3, '2020-03-17 09:15:51', '2020-03-17 05:12:03');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL DEFAULT 0,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'customer_id',
  `quantity` int(11) NOT NULL,
  `selling_price` double NOT NULL,
  `buying_price` double NOT NULL,
  `total_buying_price` double NOT NULL,
  `total_selling_price` double NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `category_id`, `sub_category_id`, `brand_id`, `product_id`, `user_id`, `quantity`, `selling_price`, `buying_price`, `total_buying_price`, `total_selling_price`, `status`, `created_at`, `updated_at`) VALUES
(1, 1001, 6, 10, 0, 3, 1, 3, 100, 93.33, 280, 300, 0, '2020-03-17 12:20:31', '2020-03-17 12:20:33');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `publish` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `description`, `publish`, `created_at`, `updated_at`) VALUES
(1, 'Privacy', '<p>this is a privacy page</p>', 1, '2020-02-10 23:36:32', '2020-02-10 23:36:32');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `provider` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_secret` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `live_status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_settings`
--

INSERT INTO `payment_settings` (`id`, `provider`, `client_id`, `client_secret`, `status`, `live_status`, `created_at`, `updated_at`) VALUES
(1, 'paypal', 'your_paypal_client_id_update', 'your_payal_client_secret_update', 1, 1, NULL, '2020-02-04 23:23:14'),
(2, 'stripe', 'your_stripe_client_key', 'your_stripe_secret', 1, 1, NULL, '2020-02-05 03:04:21');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `role_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `role_id`, `menu_id`, `created_at`, `updated_at`) VALUES
(57, 2, 7, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(58, 2, 20, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(59, 2, 19, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(60, 2, 6, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(61, 2, 5, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(62, 2, 14, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(63, 2, 3, '2020-02-24 04:04:20', '2020-02-24 04:04:20'),
(64, 3, 10, '2020-02-24 04:59:24', '2020-02-24 04:59:24'),
(65, 3, 2, '2020-02-24 04:59:24', '2020-02-24 04:59:24'),
(107, 4, 9, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(108, 4, 1, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(109, 4, 16, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(110, 4, 6, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(111, 4, 5, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(112, 4, 4, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(113, 4, 14, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(114, 4, 3, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(115, 4, 13, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(116, 4, 12, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(117, 4, 11, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(118, 4, 10, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(119, 4, 2, '2020-02-25 05:55:50', '2020-02-25 05:55:50'),
(168, 1, 9, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(169, 1, 8, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(170, 1, 1, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(171, 1, 28, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(172, 1, 29, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(173, 1, 30, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(174, 1, 27, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(175, 1, 7, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(176, 1, 15, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(177, 1, 22, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(178, 1, 21, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(179, 1, 20, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(180, 1, 19, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(181, 1, 18, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(182, 1, 17, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(183, 1, 16, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(184, 1, 6, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(185, 1, 5, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(186, 1, 4, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(187, 1, 14, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(188, 1, 3, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(189, 1, 10, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(190, 1, 11, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(191, 1, 12, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(192, 1, 13, '2020-03-15 11:17:37', '2020-03-15 11:17:37'),
(193, 1, 2, '2020-03-15 11:17:37', '2020-03-15 11:17:37');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `product_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_native_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_thumb` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_keyword` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `current_quantity` int(11) NOT NULL DEFAULT 0,
  `quantity_unit` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buying_price` double NOT NULL,
  `selling_price` double NOT NULL,
  `total_view` int(11) NOT NULL DEFAULT 0,
  `total_sold` int(11) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `discount_type` tinyint(4) DEFAULT 0 COMMENT '1 is amount 2 is percent',
  `discount_status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 = no discount , 1= discount',
  `discount` double DEFAULT 0,
  `discount_amount` double DEFAULT 0,
  `campaign_id` int(11) DEFAULT 0,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `home_view` tinyint(4) NOT NULL DEFAULT 1,
  `hot_deal` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `sub_category_id`, `brand_id`, `product_name`, `product_native_name`, `product_image`, `product_thumb`, `product_description`, `product_keyword`, `stock_quantity`, `current_quantity`, `quantity_unit`, `buying_price`, `selling_price`, `total_view`, `total_sold`, `price`, `discount_type`, `discount_status`, `discount`, `discount_amount`, `campaign_id`, `created_by`, `updated_by`, `home_view`, `hot_deal`, `status`, `created_at`, `updated_at`) VALUES
(3, 6, 10, NULL, 'Kochur Chora', 'Kochur Chora', '5e27e57c1bddd.jpeg', NULL, '<p>kochur chora is very healthy vegitable </p><p><br></p><p>lorem ispum dolor suit imor </p>', 'kochu, kochur chora, chora, kochur mathi', 21, 21, 'undefined', 12, 24, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 1, 1, '2020-01-22 00:02:36', '2020-02-02 00:09:27'),
(4, 4, 7, 5, 'Dog Delicasi', 'Kuttar Mojadar Khana', '5e27e9db55cbd.jpeg', NULL, '<p>kuttar mojar mojar khana dana</p>', 'kuttar khana, dog food, kuttar mojadar, mojai moja', 20, 20, 'undefined', 300, 340, 0, 0, 0, 2, 1, 15, 51, 1, 1, 1, 1, 0, 1, '2020-01-22 00:21:16', '2020-02-03 23:45:38'),
(5, 6, 10, NULL, 'Lady Finger', 'vendi', '5e27eb7db3e98.jpeg', NULL, '<p>Lady finger is very healthy food said by legend marzuk vai</p>', 'vendi, dedosh, ladi, finger', 12, 12, '1/2 kg', 12, 15, 0, 0, 0, 1, 0, 0, 0, 0, 1, NULL, 1, 1, 1, '2020-01-22 00:28:13', '2020-03-10 03:26:25'),
(6, 5, 11, 9, 'Fresh Drinking Water 2 litter', 'Fresh khawar pani', '5e27ed8551fa2.jpeg', NULL, '<p>Fresh Drinking water </p>', 'pani, water, jol, lorem', 30, 30, 'undefined', 25, 30, 0, 0, 0, 1, 1, 5, 5, 7, 1, 1, 1, 1, 1, '2020-01-22 00:36:53', '2020-03-10 03:26:05'),
(7, 5, 4, 5, 'Beauty Achar 250 g bottle', 'Aamer achar', '5e27eee6741c6.webp', NULL, '<p>khub tass</p>', 'achar, amer achar, beauty', 10, 10, 'undefined', 60, 80, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-01-22 00:42:46', '2020-02-27 04:21:07'),
(8, 3, 8, 5, 'Rui Fish - 4kgs', 'rui deshis', '5e2d5dee01de0.jpeg', NULL, '<p>lorem ispum dolor </p>', 'mas, fish, rui, deshi, deshi mas, pukurer mas', 104, 104, 'undefined', 2001, 2135, 0, 0, 0, 2, 1, 30, 639.6, 1, 1, 1, 1, 1, 1, '2020-01-26 03:37:50', '2020-03-10 01:32:49'),
(9, 3, 8, 5, 'Hilsha Fish . 1kg size', 'Ilish Mas 1kg ojon', '5e2d898d6a19d.jpeg', NULL, '<p>Ilish is very Delicious fish famous in bangladesh .</p><p><br></p><p>we provide the fresh ilish from the river fodma </p>', 'mas, ilish, podmar ilish, hilsha of podma', 11, 11, 'undefined', 500, 600, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 1, 1, '2020-01-26 06:43:57', '2020-02-10 23:37:03'),
(10, 3, 7, 5, 'Sea Koi fish', 'Sagorer koi', '5e2d8ed2a087f.jpeg', NULL, '<p>this is most exciting lorem ispum odolro</p>', 'mas, sagorer mas, কই, মাছ', 20, 20, '1/2 kg', 100, 200, 0, 0, 0, 1, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-01-26 07:06:28', '2020-02-02 00:09:27'),
(11, 5, 12, 5, 'Teer Soyabin oil 1kg pack', 'তীর সয়াবিন ১কেজি প্যাকেট', '5e2d90a4247ab.jpeg', NULL, NULL, 'tel, oil, pum oil, palm oil, soyabin', 20, 20, '1kg pack', 120, 125, 0, 0, 0, 1, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-01-26 07:14:12', '2020-02-02 00:09:27'),
(12, 5, 13, 5, 'Snicker', 'Snicker', '5e2d91cacd2cd.jpeg', NULL, '<p>lorem ispum dolor tag</p>', 'chocklet, kitkat, candy, mimi', 200, 200, 'undefined', 30, 35, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-01-26 07:19:07', '2020-02-13 05:10:28'),
(13, 5, 13, 5, 'Center Fresh Stick 20gm', 'Center Fruit', '5e2d92ea6d65f.jpeg', NULL, '<p>lorem ispum dolor suit imor simply dummy text</p>', 'fruit, center, swingum, cingam', 23, 23, 'undefined', 23, 25, 0, 0, 0, 2, 1, 30, 7.5, 1, 1, 1, 1, 0, 1, '2020-01-26 07:23:54', '2020-02-27 03:44:50'),
(14, 5, 4, 5, 'Bela Biscuit', 'Bela Buiscuit', '5e38ff451e96d.jpeg', NULL, '<p>lorem ispum dolor</p>', 'bela, khaja biscuite, dolor', 12, 12, 'undefined', 200, 220, 0, 0, 0, 2, 1, 2, 4.4, 7, 1, 1, 1, 0, 1, '2020-02-03 23:21:09', '2020-03-10 03:26:05'),
(15, 5, 14, NULL, 'Egg Layer', 'Lal Dim', '5e67429647edd.png', NULL, '<p>lorem ispum dolor suit</p>', 'dim, anda, egg', 12, 12, '6pc / packet', 45, 48, 0, 0, 0, 1, 1, 0, 0, 6, 1, NULL, 1, 0, 1, '2020-03-10 01:32:38', '2020-03-10 03:26:25');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `image_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_name`, `status`, `created_at`, `updated_at`) VALUES
(6, 8, '1580036302_1800.jpg', 1, '2020-01-26 04:58:22', '2020-01-26 04:58:22'),
(7, 14, '1580793670_3693.jpg', 1, '2020-02-03 23:21:10', '2020-02-03 23:21:10');

-- --------------------------------------------------------

--
-- Table structure for table `product_keywords`
--

CREATE TABLE `product_keywords` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `keyword_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_keywords`
--

INSERT INTO `product_keywords` (`id`, `product_id`, `keyword_name`, `code`, `status`, `created_at`, `updated_at`) VALUES
(14, 5, 'vendi', NULL, 1, '2020-01-22 00:28:13', '2020-01-22 00:28:13'),
(15, 5, 'dedosh', NULL, 1, '2020-01-22 00:28:13', '2020-01-22 00:28:13'),
(16, 5, 'ladi', NULL, 1, '2020-01-22 00:28:13', '2020-01-22 00:28:13'),
(17, 5, 'finger', NULL, 1, '2020-01-22 00:28:13', '2020-01-22 00:28:13'),
(62, 3, 'kochu', NULL, 1, '2020-01-26 06:40:19', '2020-01-26 06:40:19'),
(63, 3, 'kochur chora', NULL, 1, '2020-01-26 06:40:19', '2020-01-26 06:40:19'),
(64, 3, 'chora', NULL, 1, '2020-01-26 06:40:19', '2020-01-26 06:40:19'),
(65, 3, 'kochur mathi', NULL, 1, '2020-01-26 06:40:19', '2020-01-26 06:40:19'),
(66, 4, 'kuttar khana', NULL, 1, '2020-01-26 06:41:29', '2020-01-26 06:41:29'),
(67, 4, 'dog food', NULL, 1, '2020-01-26 06:41:29', '2020-01-26 06:41:29'),
(68, 4, 'kuttar mojadar', NULL, 1, '2020-01-26 06:41:29', '2020-01-26 06:41:29'),
(69, 4, 'mojai moja', NULL, 1, '2020-01-26 06:41:29', '2020-01-26 06:41:29'),
(74, 10, 'mas', NULL, 1, '2020-01-26 07:06:28', '2020-01-26 07:06:28'),
(75, 10, 'sagorer mas', NULL, 1, '2020-01-26 07:06:28', '2020-01-26 07:06:28'),
(76, 10, 'কই', NULL, 1, '2020-01-26 07:06:28', '2020-01-26 07:06:28'),
(77, 10, 'মাছ', NULL, 1, '2020-01-26 07:06:28', '2020-01-26 07:06:28'),
(82, 11, 'tel', NULL, 1, '2020-01-26 07:14:12', '2020-01-26 07:14:12'),
(83, 11, 'oil', NULL, 1, '2020-01-26 07:14:12', '2020-01-26 07:14:12'),
(84, 11, 'pum oil', NULL, 1, '2020-01-26 07:14:12', '2020-01-26 07:14:12'),
(85, 11, 'palm oil', NULL, 1, '2020-01-26 07:14:12', '2020-01-26 07:14:12'),
(86, 11, 'soyabin', NULL, 1, '2020-01-26 07:14:12', '2020-01-26 07:14:12'),
(99, 13, 'fruit', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(100, 13, 'center', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(101, 13, 'swingum', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(102, 13, 'cingam', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(103, 9, 'mas', NULL, 1, '2020-02-03 04:14:50', '2020-02-03 04:14:50'),
(104, 9, 'ilish', NULL, 1, '2020-02-03 04:14:50', '2020-02-03 04:14:50'),
(105, 9, 'podmar ilish', NULL, 1, '2020-02-03 04:14:50', '2020-02-03 04:14:50'),
(106, 9, 'hilsha of podma', NULL, 1, '2020-02-03 04:14:50', '2020-02-03 04:14:50'),
(107, 6, 'pani', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(108, 6, 'water', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(109, 6, 'jol', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(110, 6, 'lorem', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(114, 7, 'achar', NULL, 1, '2020-02-04 02:07:21', '2020-02-04 02:07:21'),
(115, 7, 'amer achar', NULL, 1, '2020-02-04 02:07:21', '2020-02-04 02:07:21'),
(116, 7, 'beauty', NULL, 1, '2020-02-04 02:07:21', '2020-02-04 02:07:21'),
(117, 14, 'bela', NULL, 1, '2020-02-05 00:05:07', '2020-02-05 00:05:07'),
(118, 14, 'khaja biscuite', NULL, 1, '2020-02-05 00:05:07', '2020-02-05 00:05:07'),
(119, 14, 'dolor', NULL, 1, '2020-02-05 00:05:07', '2020-02-05 00:05:07'),
(120, 8, 'mas', NULL, 1, '2020-02-12 08:20:20', '2020-02-12 08:20:20'),
(121, 8, 'fish', NULL, 1, '2020-02-12 08:20:20', '2020-02-12 08:20:20'),
(122, 8, 'rui', NULL, 1, '2020-02-12 08:20:20', '2020-02-12 08:20:20'),
(123, 8, 'deshi', NULL, 1, '2020-02-12 08:20:20', '2020-02-12 08:20:20'),
(124, 8, 'deshi mas', NULL, 1, '2020-02-12 08:20:20', '2020-02-12 08:20:20'),
(125, 8, 'pukurer mas', NULL, 1, '2020-02-12 08:20:20', '2020-02-12 08:20:20'),
(130, 12, 'chocklet', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(131, 12, 'kitkat', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(132, 12, 'candy', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(133, 12, 'mimi', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(134, 15, 'dim', NULL, 1, '2020-03-10 01:32:38', '2020-03-10 01:32:38'),
(135, 15, 'anda', NULL, 1, '2020-03-10 01:32:39', '2020-03-10 01:32:39'),
(136, 15, 'egg', NULL, 1, '2020-03-10 01:32:39', '2020-03-10 01:32:39');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `role_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `role_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', '2020-02-23 02:46:54', '2020-02-23 02:46:54'),
(2, 'Delivery Boy', '2020-02-23 03:06:03', '2020-02-23 03:06:03'),
(3, 'Sales Persions', '2020-02-23 03:06:19', '2020-02-23 03:20:56'),
(4, 'Sale Admin', '2020-02-23 03:06:26', '2020-02-23 03:06:26');

-- --------------------------------------------------------

--
-- Table structure for table `seo_keywords`
--

CREATE TABLE `seo_keywords` (
  `id` int(10) UNSIGNED NOT NULL,
  `seo_setting_id` int(11) NOT NULL,
  `keyword` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seo_keywords`
--

INSERT INTO `seo_keywords` (`id`, `seo_setting_id`, `keyword`, `created_at`, `updated_at`) VALUES
(5, 2, 'd', '2020-02-09 00:05:30', '2020-02-09 00:05:30'),
(6, 2, 'dd', '2020-02-09 00:05:30', '2020-02-09 00:05:30'),
(7, 2, 'c', '2020-02-09 00:05:30', '2020-02-09 00:05:30'),
(8, 2, 'l', '2020-02-09 00:05:30', '2020-02-09 00:05:30'),
(18, 1, 'lorem', '2020-02-09 03:46:47', '2020-02-09 03:46:47'),
(19, 1, 'dolor', '2020-02-09 03:46:47', '2020-02-09 03:46:47'),
(20, 1, 'ispum', '2020-02-09 03:46:47', '2020-02-09 03:46:47');

-- --------------------------------------------------------

--
-- Table structure for table `seo_settings`
--

CREATE TABLE `seo_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sitemap_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keyword` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `author` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `seo_settings`
--

INSERT INTO `seo_settings` (`id`, `title`, `meta_image`, `sitemap_link`, `keyword`, `author`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Swissgroce | largest Grocery Shop in Swizerland', '5e3fd507396be.jpeg', 'sitemap.com', 'lorem, dolor, ispum', 'Shakhawat hosaain', '<p>hello lorem ispum odlo suit imor ss</p>', '2020-02-09 00:05:09', '2020-02-09 03:46:47');

-- --------------------------------------------------------

--
-- Table structure for table `shipping_costs`
--

CREATE TABLE `shipping_costs` (
  `id` int(10) UNSIGNED NOT NULL,
  `shipping_amount` double NOT NULL,
  `order_amount` double NOT NULL,
  `discount_amount` double NOT NULL,
  `shipping_status` tinyint(4) NOT NULL DEFAULT 0,
  `discount_status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shop_settings`
--

CREATE TABLE `shop_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `shop_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_short_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `footer_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `facebook` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `youtube` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_header` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo_footer` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shop_settings`
--

INSERT INTO `shop_settings` (`id`, `shop_name`, `shop_short_name`, `address`, `footer_text`, `phone`, `email`, `facebook`, `twitter`, `youtube`, `logo_header`, `logo_footer`, `favicon`, `created_at`, `updated_at`) VALUES
(1, 'Swissgroce Shop', NULL, '219 muktobangla complex , Dhaka-1205', '2020 all right reserve by @ Shakhawat Hossain', '01834394216', '94shakha.18@gmail.com', 'https://facebook.com', 'https://twitter.com', 'https://youtube.com', '5e412ab4def97.png', '5e412ab57fdd1.png', '5e412ab589ffc.png', '2020-02-10 03:00:06', '2020-02-12 23:56:51');

-- --------------------------------------------------------

--
-- Table structure for table `social_creadentials`
--

CREATE TABLE `social_creadentials` (
  `id` int(10) UNSIGNED NOT NULL,
  `provider` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_id` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `app_secret` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `live_status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_creadentials`
--

INSERT INTO `social_creadentials` (`id`, `provider`, `app_id`, `app_secret`, `status`, `live_status`, `created_at`, `updated_at`) VALUES
(1, 'facebook', 'your_facebook_app_id', 'your_facebook_app_secret', 1, 1, NULL, '2020-02-05 00:01:27'),
(2, 'google', 'your_google_app_id', 'your_google_app_secret', 1, 1, NULL, '2020-02-05 00:45:49');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(10) UNSIGNED NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`, `status`, `created_at`, `updated_at`) VALUES
(1, 'sanita@gmail.com', 0, '2020-03-23 02:36:27', '2020-03-23 02:36:27'),
(2, 'Nimata@email.com', 0, '2020-03-23 03:19:18', '2020-03-23 03:19:18'),
(3, 'Namata@email.com', 0, '2020-03-23 03:20:24', '2020-03-23 03:20:24');

-- --------------------------------------------------------

--
-- Table structure for table `sub_categories`
--

CREATE TABLE `sub_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_category_native_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `home_view` tinyint(4) NOT NULL DEFAULT 1,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_categories`
--

INSERT INTO `sub_categories` (`id`, `category_id`, `sub_category_name`, `sub_category_native_name`, `icon`, `home_view`, `status`, `created_at`, `updated_at`) VALUES
(4, 5, 'Floure', 'Ata', '5e11c31aeff5c.png', 1, 1, '2020-01-05 05:06:03', '2020-01-05 05:06:03'),
(6, 3, 'Meat', 'Shutki', '5e16fd620c165.png', 1, 1, '2020-01-09 04:16:02', '2020-01-26 07:29:35'),
(7, 4, 'Dog Foodsss', 'kuttar khanas', '5e1b03d55bd30.png', 1, 1, '2020-01-12 01:42:04', '2020-01-14 06:08:17'),
(8, 3, 'Fish', 'Taza Mas', '5e1c59360143c.png', 1, 1, '2020-01-13 05:49:10', '2020-01-26 07:29:45'),
(9, 6, 'Fruits', 'Fol', '5e243c084949a.png', 1, 1, '2020-01-19 05:22:48', '2020-01-19 05:22:48'),
(10, 6, 'Fresh Vagitable', 'Taja Sobji', '5e257dd829995.png', 1, 1, '2020-01-20 04:15:53', '2020-01-20 04:15:53'),
(11, 5, 'Drinks', 'Panio', '5e27ec77d57d5.png', 1, 1, '2020-01-22 00:32:23', '2020-01-22 00:32:23'),
(12, 5, 'oil', 'তেল', '5e2d90013dc0c.jpeg', 1, 1, '2020-01-26 07:11:29', '2020-01-26 07:11:29'),
(13, 5, 'Chocolates & Candies', 'Chocolates & Candies', '5e2d9114a8861.jpeg', 1, 1, '2020-01-26 07:16:04', '2020-01-26 07:16:04'),
(14, 5, 'Cooking  Item', 'Protin Item', '5e673d846bb26.png', 1, 1, '2020-03-10 01:11:00', '2020-03-10 01:11:00');

-- --------------------------------------------------------

--
-- Table structure for table `sub_category_brands`
--

CREATE TABLE `sub_category_brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_category_brands`
--

INSERT INTO `sub_category_brands` (`id`, `sub_category_id`, `brand_id`, `status`, `created_at`, `updated_at`) VALUES
(31, 4, 6, 1, '2020-01-12 23:26:55', '2020-01-12 23:26:55'),
(32, 4, 5, 1, '2020-01-12 23:26:55', '2020-01-12 23:26:55'),
(54, 7, 8, 1, '2020-01-14 06:08:17', '2020-01-14 06:08:17'),
(55, 7, 2, 1, '2020-01-14 06:08:17', '2020-01-14 06:08:17'),
(56, 7, 6, 1, '2020-01-14 06:08:17', '2020-01-14 06:08:17'),
(57, 7, 7, 1, '2020-01-14 06:08:17', '2020-01-14 06:08:17'),
(58, 7, 1, 1, '2020-01-14 06:08:17', '2020-01-14 06:08:17'),
(59, 7, 5, 1, '2020-01-14 06:08:17', '2020-01-14 06:08:17'),
(60, 10, 2, 1, '2020-01-20 04:15:53', '2020-01-20 04:15:53'),
(61, 10, 3, 1, '2020-01-20 04:15:53', '2020-01-20 04:15:53'),
(62, 10, 1, 1, '2020-01-20 04:15:53', '2020-01-20 04:15:53'),
(63, 11, 10, 1, '2020-01-22 00:32:23', '2020-01-22 00:32:23'),
(64, 11, 5, 1, '2020-01-22 00:32:23', '2020-01-22 00:32:23'),
(65, 11, 9, 1, '2020-01-22 00:32:23', '2020-01-22 00:32:23'),
(66, 12, 10, 1, '2020-01-26 07:11:29', '2020-01-26 07:11:29'),
(67, 12, 9, 1, '2020-01-26 07:11:29', '2020-01-26 07:11:29'),
(68, 12, 5, 1, '2020-01-26 07:11:29', '2020-01-26 07:11:29'),
(69, 13, 9, 1, '2020-01-26 07:16:04', '2020-01-26 07:16:04'),
(70, 13, 6, 1, '2020-01-26 07:16:04', '2020-01-26 07:16:04'),
(71, 13, 5, 1, '2020-01-26 07:16:04', '2020-01-26 07:16:04'),
(72, 13, 10, 1, '2020-01-26 07:16:04', '2020-01-26 07:16:04'),
(73, 6, 8, 1, '2020-01-26 07:29:35', '2020-01-26 07:29:35'),
(74, 6, 2, 1, '2020-01-26 07:29:35', '2020-01-26 07:29:35'),
(75, 6, 5, 1, '2020-01-26 07:29:35', '2020-01-26 07:29:35'),
(76, 8, 6, 1, '2020-01-26 07:29:45', '2020-01-26 07:29:45'),
(77, 8, 1, 1, '2020-01-26 07:29:45', '2020-01-26 07:29:45'),
(78, 8, 5, 1, '2020-01-26 07:29:45', '2020-01-26 07:29:45'),
(79, 14, 8, 1, '2020-03-10 01:11:01', '2020-03-10 01:11:01'),
(80, 14, 6, 1, '2020-03-10 01:11:01', '2020-03-10 01:11:01'),
(81, 14, 2, 1, '2020-03-10 01:11:01', '2020-03-10 01:11:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `points` double NOT NULL DEFAULT 0 COMMENT 'according points user will get bonus',
  `status` double NOT NULL DEFAULT 1,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `address`, `email_verified_at`, `password`, `points`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Mokhlesur Rahman', 'mokhles@gmail.com', '018934394216', NULL, '2020-03-04 12:29:52', NULL, 20, 1, NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `currency`
--
ALTER TABLE `currency`
  ADD PRIMARY KEY (`id`),
  ADD KEY `index_by_active` (`currency_status`);

--
-- Indexes for table `current_currencies`
--
ALTER TABLE `current_currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emails`
--
ALTER TABLE `emails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `google_analytics`
--
ALTER TABLE `google_analytics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messengers`
--
ALTER TABLE `messengers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_keywords`
--
ALTER TABLE `product_keywords`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seo_keywords`
--
ALTER TABLE `seo_keywords`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seo_settings`
--
ALTER TABLE `seo_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipping_costs`
--
ALTER TABLE `shipping_costs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shop_settings`
--
ALTER TABLE `shop_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_creadentials`
--
ALTER TABLE `social_creadentials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_category_brands`
--
ALTER TABLE `sub_category_brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `campaigns`
--
ALTER TABLE `campaigns`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `currency`
--
ALTER TABLE `currency`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `current_currencies`
--
ALTER TABLE `current_currencies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emails`
--
ALTER TABLE `emails`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `google_analytics`
--
ALTER TABLE `google_analytics`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `messengers`
--
ALTER TABLE `messengers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=194;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `product_keywords`
--
ALTER TABLE `product_keywords`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `seo_keywords`
--
ALTER TABLE `seo_keywords`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `seo_settings`
--
ALTER TABLE `seo_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `shipping_costs`
--
ALTER TABLE `shipping_costs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shop_settings`
--
ALTER TABLE `shop_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `social_creadentials`
--
ALTER TABLE `social_creadentials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `sub_category_brands`
--
ALTER TABLE `sub_category_brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
