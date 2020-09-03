-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 14, 2020 at 01:25 PM
-- Server version: 10.4.8-MariaDB
-- PHP Version: 7.3.11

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
  `admin_area_id` int(11) DEFAULT 0,
  `role_id` int(11) NOT NULL,
  `reset_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `admin_area_id`, `role_id`, `reset_token`, `avatar`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Limmerz Admin', 'admin@limmerz.com', '$2y$10$4JDaeQdXxZx.AuEokD1qzupUjjQyQ3Ml338k7mAD68q22rUL59QnG', 3, 1, NULL, 'avatar5e5b929a67826.jpeg', 1, '2020-04-18 22:44:05', '2020-06-01 08:14:21'),
(3, 'Arifuzzaman', 'arifuzzaman.rb@gmail.com', '$2y$10$VYHARpYWxoOaffzN4ZVpQ.Hpz8MTWJ5NLJIeuWQVQXawHXI/uDQt6', 1, 4, NULL, 'avatar5ed50d5791816.png', 1, '2020-05-12 04:48:55', '2020-06-01 08:14:47');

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
(5, 'Teer', 'Teer', '5e896fec70d47.png', 1, '2020-01-05 04:54:00', '2020-04-04 23:43:08'),
(6, 'Boshundara', 'dddd', '5e11c06b5596e.png', 1, '2020-01-05 04:54:35', '2020-01-05 04:54:35'),
(7, 'Dog Foods', 'kuttar khanas', '5e11c08202f8f.png', 0, '2020-01-05 04:54:58', '2020-01-12 05:29:30'),
(8, 'All Time', 'All Time', '5e11c09170ec2.png', 1, '2020-01-05 04:55:13', '2020-01-05 04:55:13'),
(9, 'Fresh', 'Fresh', '5e896fe1709bc.png', 1, '2020-01-22 00:31:02', '2020-04-04 23:42:57'),
(10, 'Arong', 'Arong', '5e896fbfdb37e.png', 1, '2020-01-22 00:31:22', '2020-04-04 23:42:30'),
(11, 'Nestle', 'Nestle', '5e75b0a5f056a.png', 1, '2020-03-21 00:13:58', '2020-03-21 00:13:58'),
(12, 'Dano', 'Dano', '5e75b8eb08996.png', 1, '2020-03-21 00:49:15', '2020-03-21 00:49:15'),
(13, 'Farlin', 'Farlin', '5e75bb09753df.png', 1, '2020-03-21 00:58:17', '2020-03-21 00:58:17');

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
(1, '30% discount on Deol products', 'banner_image_5eb6d031a4542.jpeg', 'meta_image5eb6d031b942a.jpeg', NULL, NULL, 1, '2020-01-30 00:44:11', '2020-05-09 09:45:53'),
(6, '10% discount on dim baji', 'banner_image_5eb6d0233c4df.jpeg', 'meta_image5eb6d02352cad.jpeg', NULL, NULL, 1, '2020-03-10 00:32:07', '2020-05-09 09:45:39'),
(7, 'Eid Damaka Discount up to 30%', 'banner_image_5eb6d012947b1.jpeg', 'meta_image5eb6d014ccf42.jpeg', NULL, NULL, 1, '2020-03-10 03:26:05', '2020-05-09 09:45:25');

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
(4, 'Pets Care', 'kukurer khawar', '5eb9129a2e854.png', 1, 1, '2019-12-31 06:22:04', '2020-07-02 04:54:12'),
(5, 'Food Items', 'Khabar Samogri', '5e0b42b562923.png', 1, 1, '2019-12-31 06:44:37', '2019-12-31 06:44:37'),
(6, 'Fruits & Vegitable', 'Fol & Shobzi', '5e243bb4a16d6.png', 1, 1, '2020-01-19 05:21:28', '2020-01-19 05:21:28'),
(7, 'chicken & Meat', 'Murgi & Mangsho', '5e662750f2ea7.png', 1, 1, '2020-03-09 05:24:01', '2020-03-09 05:24:01'),
(8, 'Cooking Item', 'Rannar Item', '5e66282e6a383.png', 1, 1, '2020-03-09 05:27:42', '2020-03-19 02:51:37');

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
(30, 'Cyprus', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-05-12 05:19:27'),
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
(124, 'United States of America', 'Dollars', 'USD', '$', 1, 1, NULL, '2020-05-12 15:55:30'),
(125, 'Uruguay', 'Pesos', 'UYU', '$U', 0, 1, NULL, '2020-02-03 01:20:55'),
(126, 'Uzbekistan', 'Sums', 'UZS', 'лв', 0, 1, NULL, NULL),
(127, 'Vatican City', 'Euro', 'EUR', '€', 0, 1, NULL, '2020-02-03 23:44:40'),
(128, 'Venezuela', 'Bolivares Fuertes', 'VEF', 'Bs', 0, 1, NULL, '2020-02-03 02:18:46'),
(129, 'Vietnam', 'Dong', 'VND', '₫', 0, 1, NULL, '2020-02-09 00:14:06'),
(130, 'Yemen', 'Rials', 'YER', '﷼', 0, 1, NULL, NULL),
(131, 'Zimbabwe', 'Zimbabwe Dollars', 'ZWD', 'Z$', 0, 1, NULL, '2020-02-03 01:20:40'),
(133, 'Bangladesh', 'bangladeshi taka', 'BDT', '৳', 0, 1, '2020-02-03 00:38:33', '2020-05-12 15:55:30');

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

--
-- Dumping data for table `emails`
--

INSERT INTO `emails` (`id`, `driver`, `host`, `port`, `username`, `password`, `encryption`, `from_address`, `from_name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'smtp', 'smtp.mailtrap.io', '2525', '8adc7961f8ca9c', '6ad5741d317a79', 'tls', 'no-reply@lacommerz.com', 'Limmerz', 1, '2020-05-03 09:20:50', '2020-05-18 00:46:03');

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
(1, 'UA-148146141-1', 0, NULL, '2020-05-10 10:18:05');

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
(3, 0, 'Offers & Slider', 'fa-fire', NULL, 3, 0, NULL, NULL),
(4, 0, 'Order', 'fa-first-order', NULL, 4, 0, NULL, NULL),
(5, 0, 'Customer', 'fa-group', 'customer.index', 5, 0, NULL, NULL),
(6, 0, 'General Setting', 'fa-cog', NULL, 6, 0, NULL, NULL),
(7, 0, 'Emailing User', 'fa-envelope', 'email.index', 7, 0, NULL, NULL),
(8, 1, 'Role', NULL, 'role.index', 1, 0, NULL, NULL),
(9, 1, 'Manage Admin', NULL, 'admin.index', 2, 0, NULL, NULL),
(10, 2, 'Category', NULL, 'category.index', 1, 0, NULL, NULL),
(11, 2, 'Brand', NULL, 'brand.index', 3, 0, NULL, NULL),
(12, 2, 'Sub Category', NULL, 'sub-category.index', 2, 0, NULL, NULL),
(13, 2, 'Product', NULL, 'product.index', 5, 0, NULL, NULL),
(14, 3, 'Campaign', NULL, 'offer.index', 1, 0, NULL, NULL),
(15, 6, 'Currency Setting', NULL, 'currency.index', 1, 0, NULL, NULL),
(16, 6, 'Pyament Gateway Setting', NULL, 'gateway.index', 2, 0, NULL, NULL),
(17, 6, 'Social Login Setting', NULL, 'social.index', 3, 0, NULL, NULL),
(18, 6, 'Shop Setting', NULL, 'shop.index', 4, 0, NULL, NULL),
(19, 6, 'Page Seting', NULL, 'pages.index', 5, 0, NULL, NULL),
(20, 6, 'Seo Setting', NULL, 'seo.index', 6, 0, NULL, NULL),
(21, 6, 'Messenger & Google Analytics', NULL, 'message.analytics', 7, 0, NULL, NULL),
(22, 6, 'Mail Setting', NULL, 'email-setting.index', 8, 0, NULL, NULL),
(23, 6, 'Shipping Cost Setting', NULL, 'shipping.index', 2, 0, NULL, NULL),
(24, 0, 'Report', 'fa-fire', NULL, 9, 0, NULL, NULL),
(25, 24, 'Stock Report', NULL, 'stock.report', 1, 0, NULL, NULL),
(26, 24, 'Sales Report', NULL, 'sales.report', 2, 0, NULL, NULL),
(27, 24, 'Invoice Report', NULL, 'invoice.report', 3, 0, NULL, NULL),
(28, 6, 'Order Area', NULL, 'order-area.index', 9, 0, NULL, NULL),
(29, 4, 'All Order', NULL, 'order.index', 1, 0, NULL, NULL),
(30, 4, 'My Area\'s Order', NULL, 'areawiseorder.index', 2, 0, NULL, NULL),
(31, 24, 'Account Report', NULL, 'transection.report', 4, 0, NULL, NULL),
(32, 2, 'Sub Sub Category', NULL, 'sub-sub-category.index', 4, 1, NULL, NULL),
(33, 3, 'Slider', NULL, 'slider.index', 2, 1, '2020-07-10 09:35:22', '2020-07-10 09:35:23');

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
(1, '147855768574821', 1, NULL, '2020-05-12 05:25:33');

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
(39, '2020_03_22_182842_create_subscribers_table', 15),
(40, '2020_04_03_115233_create_shipping_areas_table', 16),
(41, '2020_05_19_083351_create_sub_sub_categories_table', 17),
(42, '2020_06_04_113657_create_o_t_p_s_table', 18),
(43, '2020_06_09_115052_create_stockhistories_table', 19),
(44, '2020_07_10_101352_create_sliders_table', 20);

-- --------------------------------------------------------

--
-- Table structure for table `mobile_otp`
--

CREATE TABLE `mobile_otp` (
  `id` int(10) UNSIGNED NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  `note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_area_id` int(11) DEFAULT NULL,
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
  `card_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `validation_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_date` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delivery_date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delivered_by` int(11) NOT NULL DEFAULT 0,
  `confirmed_by` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 pending,1=on process,2=on delivery,3 = delivered',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_name`, `user_id`, `phone`, `email`, `address`, `note`, `shipping_area_id`, `shipping_amount`, `total_item`, `total_amount`, `total_buying_amount`, `cupon`, `cash_back`, `discount`, `payment_id`, `payer_id`, `payment_status`, `payment_method`, `card_type`, `validation_id`, `order_date`, `payment_date`, `delivery_date`, `delivered_by`, `confirmed_by`, `status`, `created_at`, `updated_at`) VALUES
(1001, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 10, 2, 800, 600, NULL, NULL, 0, NULL, NULL, 1, 4, 'CITYBANKIB-City Bank', '200512122909hleXOX7qHJrSgEZ', '2020-05-12', '2020-05-12', NULL, 0, 0, 0, '2020-05-12 00:41:44', '2020-05-12 00:41:58'),
(1002, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 10, 2, 425, 400, NULL, NULL, 0, NULL, NULL, 1, 0, NULL, NULL, '2020-05-12', NULL, NULL, 0, 0, 2, '2020-05-12 00:45:48', '2020-05-12 01:23:34'),
(1003, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 4, 10, 2, 250, 1134, NULL, NULL, 1100, NULL, NULL, 1, 2, NULL, NULL, '2020-05-12', '2020-05-12', NULL, 0, 0, 0, '2020-05-12 00:50:16', '2020-05-12 00:55:58'),
(1004, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 10, 7, 2150, 800, NULL, NULL, 0, NULL, NULL, 1, 5, NULL, NULL, '2020-05-12', '2020-07-03', NULL, 0, 0, 0, '2020-05-12 00:57:13', '2020-07-03 14:42:37'),
(1005, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 2, 10, 2, 70, 60, NULL, NULL, 0, 'pay_FAKXLj97Gewb92', 'order_FAKWqm8eIFghTy', 1, 5, NULL, '8073bb85c6d595c405649fa638c550de11884d12497b42a504d993ae8856599d', '2020-05-12', '2020-07-04', '2020-05-18', 0, 0, 2, '2020-05-12 00:59:23', '2020-07-04 01:07:10'),
(1006, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 0, 5, 2150, 1540, NULL, NULL, 0, 'pay_FAJW252Ci50g0L', 'order_FAJVIs827VGS0S', 1, 5, NULL, 'acce67b708438456031c0530a1137afe6177f142800a65164f1ac22d66f5bbb7', '2020-05-12', '2020-07-04', '2020-05-22', 0, 0, 3, '2020-05-12 01:00:24', '2020-07-04 00:07:14'),
(1007, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 3, 10, 2, 850, 620, NULL, NULL, 0, NULL, NULL, 1, 0, NULL, NULL, '2020-05-12', NULL, '2020-05-12', 0, 0, 1, '2020-05-12 01:03:31', '2020-05-18 10:54:16'),
(1009, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 2, 40, 4, 865, 800, NULL, NULL, 0, NULL, NULL, 1, 4, 'DBBLMOBILEB-Dbbl Mobile Banking', '2005182259370adTxPFJoLP1bmK', '2020-05-18', '2020-05-18', '2020-05-22', 0, 0, 2, '2020-05-18 11:13:11', '2020-05-22 01:27:10'),
(1010, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 40, 2, 860, 650, NULL, NULL, 0, 'pay_FABE6D1lIRTnbO', 'order_FABDTi7ojC9di9', 1, 5, NULL, '4f4cd5dc20654911c2a6ead89f7aa3268c6d78a84256fb39058b96aa0921193e', '2020-06-01', '2020-07-03', NULL, 0, 0, 0, '2020-06-01 00:20:41', '2020-07-03 16:00:42'),
(1011, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 20, 8, 1600, 800, NULL, NULL, 0, 'pay_FAJRXzBbgrnTzJ', 'order_FAJQepaJUzT41Z', 1, 5, NULL, '512793ee8d047ec21b7ae1a8e41902fddc903aa3b693409089eff288eb9be3af', '2020-06-01', '2020-07-04', NULL, 0, 0, 0, '2020-06-01 00:53:00', '2020-07-04 00:03:00'),
(1012, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 2, 40, 1, 230, 220, NULL, NULL, 0, NULL, NULL, 1, 5, NULL, NULL, '2020-06-01', '2020-07-03', NULL, 0, 0, 0, '2020-06-01 00:55:57', '2020-07-03 15:41:00'),
(1013, 'Mokhlesur Rahman', 1, '018934394216', NULL, 'laskerhat feni', 'A United States government specification, published in 1990, that essentially required all government networking products to be compliant with the Open Systems Interconnection (OSI) protocols.', 2, 40, 2, 250, 1300, NULL, NULL, 1115, NULL, NULL, 1, 2, NULL, NULL, '2020-06-03', '2020-06-03', NULL, 0, 0, 0, '2020-06-03 04:38:19', '2020-06-03 04:42:06'),
(1014, 'Mokhlesur Rahman', 1, '018934394216', NULL, 'laskerhat feni', 'Such improved recognition system integrated with text localization will improve end', 3, 40, 2, 425, 400, NULL, NULL, 0, NULL, NULL, 1, 3, NULL, NULL, '2020-06-03', '2020-06-03', NULL, 0, 0, 0, '2020-06-03 04:43:19', '2020-06-03 04:43:24'),
(1015, 'Mokhlesur Rahman', 1, '018934394216', NULL, 'laskerhat feni', NULL, 3, 40, 2, 314, 320, NULL, NULL, 51, NULL, NULL, 1, 4, 'ABBANKIB-AB Bank', '2006031643010Cyvw1ZnFTEiEj0', '2020-06-03', '2020-06-03', NULL, 0, 0, 0, '2020-06-03 04:44:11', '2020-06-03 04:44:55'),
(1016, 'Kdz Pink', 18, '+0935685433', NULL, 'Lokkhandi', NULL, 1, 40, 3, 1025, 900, NULL, NULL, 0, NULL, NULL, 1, 1, NULL, NULL, '2020-06-09', '2020-06-09', '2020-06-09', 0, 0, 3, '2020-06-09 07:00:47', '2020-06-09 07:01:35'),
(1017, 'Kdz Pink', 18, '+0935685433', NULL, 'Lokkhandi', NULL, 3, 40, 2, 425, 400, NULL, NULL, 0, NULL, NULL, 0, 0, NULL, NULL, '2020-06-11', NULL, NULL, 0, 0, 0, '2020-06-11 02:25:04', '2020-06-11 02:25:04'),
(1018, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 3, 40, 2, 250, 1300, NULL, NULL, 1115, NULL, NULL, 1, 2, NULL, NULL, '2020-07-01', '2020-07-01', NULL, 0, 0, 0, '2020-07-01 00:33:42', '2020-07-01 00:35:30'),
(1019, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 40, 2, 230, 1800, NULL, NULL, 1600, NULL, NULL, 0, 0, NULL, NULL, '2020-07-06', NULL, NULL, 0, 0, 0, '2020-07-06 02:09:53', '2020-07-06 02:09:53'),
(1020, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 1, 40, 1, 220, 200, NULL, NULL, 0, NULL, NULL, 0, 0, NULL, NULL, '2020-07-06', NULL, NULL, 0, 0, 0, '2020-07-06 02:11:20', '2020-07-06 02:11:20'),
(1021, 'Customer', 2, '04943434334', NULL, '219 muktobangla complex , Dhaka-1205', NULL, 2, 40, 3, 365, 2200, NULL, NULL, 1915, NULL, NULL, 0, 0, NULL, NULL, '2020-07-06', NULL, NULL, 0, 0, 0, '2020-07-06 02:15:41', '2020-07-06 02:15:41');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `sub_sub_category_id` int(11) UNSIGNED DEFAULT 0,
  `brand_id` int(11) NOT NULL DEFAULT 0,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'customer_id',
  `quantity` int(11) NOT NULL,
  `selling_price` double NOT NULL,
  `buying_price` double NOT NULL,
  `total_buying_price` double NOT NULL,
  `total_selling_price` double NOT NULL,
  `unit_discount` double NOT NULL DEFAULT 0,
  `total_discount` double NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `category_id`, `sub_category_id`, `sub_sub_category_id`, `brand_id`, `product_id`, `user_id`, `quantity`, `selling_price`, `buying_price`, `total_buying_price`, `total_selling_price`, `unit_discount`, `total_discount`, `status`, `created_at`, `updated_at`) VALUES
(1, 1001, 3, 8, 0, 5, 9, 2, 1, 600, 500, 500, 600, 0, 0, 0, '2020-05-12 00:41:44', '2020-05-12 00:41:44'),
(2, 1001, 3, 6, 0, 5, 10, 2, 1, 200, 100, 100, 200, 0, 0, 0, '2020-05-12 00:41:44', '2020-05-12 00:41:44'),
(3, 1002, 6, 9, 0, 0, 51, 2, 1, 205, 200, 200, 205, 0, 0, 0, '2020-05-12 00:45:48', '2020-05-12 00:45:48'),
(4, 1002, 6, 9, 0, 2, 50, 2, 1, 220, 200, 200, 220, 0, 0, 0, '2020-05-12 00:45:48', '2020-05-12 00:45:48'),
(5, 1003, 2, 17, 0, 11, 28, 2, 1, 135, 234, 234, 135, 300, 300, 0, '2020-05-12 00:50:15', '2020-05-12 00:50:15'),
(6, 1003, 2, 17, 0, 11, 27, 2, 1, 115, 900, 900, 115, 800, 800, 0, '2020-05-12 00:50:16', '2020-05-12 00:50:16'),
(7, 1004, 3, 20, 0, 0, 37, 2, 5, 350, 120, 600, 1750, 0, 0, 0, '2020-05-12 00:57:13', '2020-05-22 00:43:34'),
(8, 1004, 3, 6, 0, 5, 10, 2, 2, 200, 100, 200, 400, 0, 0, 0, '2020-05-12 00:57:13', '2020-05-12 00:57:13'),
(10, 1005, 5, 4, 0, 5, 39, 2, 2, 40, 30, 60, 80, 0, 0, 0, '2020-05-12 00:59:23', '2020-05-22 01:26:37'),
(11, 1006, 4, 21, 0, 0, 32, 2, 2, 400, 320, 640, 800, 0, 0, 0, '2020-05-12 01:00:24', '2020-05-12 01:00:24'),
(12, 1006, 4, 21, 0, 0, 33, 2, 3, 450, 300, 900, 1350, 0, 0, 0, '2020-05-12 01:00:24', '2020-05-12 01:00:24'),
(13, 1007, 4, 21, 0, 0, 32, 2, 1, 400, 320, 320, 400, 0, 0, 0, '2020-05-12 01:03:31', '2020-05-12 01:03:31'),
(14, 1007, 4, 21, 0, 0, 33, 2, 1, 450, 300, 300, 450, 0, 0, 0, '2020-05-12 01:03:31', '2020-05-12 01:03:31'),
(17, 1009, 6, 9, 0, 2, 50, 2, 3, 220, 200, 600, 660, 0, 0, 0, '2020-05-18 11:13:11', '2020-05-22 01:27:10'),
(18, 1009, 6, 9, 0, 0, 51, 2, 1, 205, 200, 200, 205, 0, 0, 0, '2020-05-18 11:13:11', '2020-05-18 11:13:11'),
(19, 1010, 6, 9, 0, 0, 43, 2, 1, 800, 600, 600, 800, 0, 0, 0, '2020-06-01 00:20:40', '2020-06-01 00:20:40'),
(20, 1010, 6, 9, 0, 0, 42, 2, 1, 60, 50, 50, 60, 0, 0, 0, '2020-06-01 00:20:40', '2020-06-01 00:20:40'),
(21, 1011, 3, 6, 0, 5, 10, 2, 8, 200, 100, 800, 1600, 0, 0, 0, '2020-06-01 00:53:00', '2020-06-01 00:53:00'),
(22, 1012, 6, 9, 3, 12, 62, 2, 1, 230, 220, 220, 230, 0, 0, 0, '2020-06-01 00:55:57', '2020-06-01 00:55:57'),
(23, 1013, 2, 17, NULL, 11, 27, 1, 1, 115, 900, 900, 115, 800, 800, 0, '2020-06-03 04:38:19', '2020-06-03 04:38:19'),
(24, 1013, 2, 17, NULL, 11, 26, 1, 1, 135, 400, 400, 135, 315, 315, 0, '2020-06-03 04:38:19', '2020-06-03 04:38:19'),
(25, 1014, 6, 9, 0, 0, 51, 1, 1, 205, 200, 200, 205, 0, 0, 0, '2020-06-03 04:43:19', '2020-06-03 04:43:19'),
(26, 1014, 6, 9, 0, 2, 50, 1, 1, 220, 200, 200, 220, 0, 0, 0, '2020-06-03 04:43:19', '2020-06-03 04:43:19'),
(27, 1015, 4, 7, 0, 5, 4, 1, 1, 289, 300, 300, 289, 51, 51, 0, '2020-06-03 04:44:11', '2020-06-03 04:44:11'),
(28, 1015, 6, 10, 0, 2, 47, 1, 1, 25, 20, 20, 25, 0, 0, 0, '2020-06-03 04:44:11', '2020-06-03 04:44:11'),
(29, 1016, 6, 9, 0, 2, 50, 18, 1, 220, 200, 200, 220, 0, 0, 0, '2020-06-09 07:00:47', '2020-06-09 07:00:47'),
(30, 1016, 6, 9, 0, 0, 51, 18, 1, 205, 200, 200, 205, 0, 0, 0, '2020-06-09 07:00:47', '2020-06-09 07:00:47'),
(31, 1016, 3, 8, 0, 5, 9, 18, 1, 600, 500, 500, 600, 0, 0, 0, '2020-06-09 07:00:47', '2020-06-09 07:00:47'),
(32, 1017, 6, 9, 0, 2, 50, 18, 1, 220, 200, 200, 220, 0, 0, 0, '2020-06-11 02:25:04', '2020-06-11 02:25:04'),
(33, 1017, 6, 9, 0, 0, 51, 18, 1, 205, 200, 200, 205, 0, 0, 0, '2020-06-11 02:25:04', '2020-06-11 02:25:04'),
(34, 1018, 2, 17, NULL, 11, 27, 2, 1, 115, 900, 900, 115, 800, 800, 0, '2020-07-01 00:33:41', '2020-07-01 00:33:41'),
(35, 1018, 2, 17, NULL, 11, 26, 2, 1, 135, 400, 400, 135, 315, 315, 0, '2020-07-01 00:33:42', '2020-07-01 00:33:42'),
(36, 1019, 2, 17, NULL, 11, 27, 2, 2, 115, 900, 1800, 230, 1600, 1600, 0, '2020-07-06 02:09:53', '2020-07-06 02:09:53'),
(37, 1020, 6, 9, 0, 2, 50, 2, 1, 220, 200, 200, 220, 0, 0, 0, '2020-07-06 02:11:20', '2020-07-06 02:11:20'),
(38, 1021, 2, 17, NULL, 11, 27, 2, 2, 115, 900, 1800, 230, 1600, 1600, 0, '2020-07-06 02:15:41', '2020-07-06 02:15:41'),
(39, 1021, 2, 17, NULL, 11, 26, 2, 1, 135, 400, 400, 135, 315, 315, 0, '2020-07-06 02:15:41', '2020-07-06 02:15:41');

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
(1, 'Privacy', '<p>When you use our Website, we collect and store your personal information which is provided by you from time to time. Our primary goal in doing so is to provide you a safe, efficient, smooth and customized experience. This allows us to provide services and features that most likely meet your needs, and to customize our website to make your experience safer and easier. More importantly, while doing so, we collect personal information from you that we consider necessary for achieving this purpose.</p><p>Below are some of the ways in which we collect and store your information:</p><ul><li>We receive and store any information you enter on our website or give us in any other way.&nbsp;We use the information that you provide for such purposes as responding to your requests, customizing future shopping for you, improving our stores, and communicating with you.</li><li>We also store certain types of information whenever you interact with us. For example, like many websites, we use \"cookies,\" and we obtain certain types of information when your web browser accesses chaldal.com or advertisements and other content served by or on behalf of chaldal.com on other websites.</li><li>To help us make e-mails more useful and interesting, we often receive a confirmation when you open e-mail from Chaldal if your computer supports such capabilities.</li></ul><p>Information about our customers is an important part of our business, and we are not in the business of selling it to others.&nbsp;</p><p>We release account and other personal information when we believe release is appropriate to comply with the law; enforce or apply our&nbsp;Terms of Use&nbsp;and other agreements; or protect the rights, property, or safety of Chaldal.com, our users, or others. This includes exchanging information with other companies and organizations for fraud protection.</p>', 1, '2020-02-10 23:36:32', '2020-04-20 14:47:17'),
(2, 'FAQ', '<p><strong>Q. How does the site work?</strong>&nbsp;</p><p><br></p><p>A. You can browse the site or use our search engine to find your desired products. You can then add them to your shopping bag and click on place order. You let us know your address, select a delivery time – and voila, you are done.&nbsp;A Chaldal representative will then deliver your order right to your home or office.&nbsp;</p><p><br></p><p><strong>Q. How much do deliveries cost?</strong>&nbsp;</p><p><br></p><p>A. There is a BDT 29 delivery fee if the order value is BDT 300 or more. If the order value is less than BDT 300, we charge BDT 49 delivery fee.&nbsp;</p><p><br></p><p><strong>Q. How can I contact you?</strong>&nbsp;</p><p><br></p><p>A. You can always call&nbsp;<strong>+880-188-1234-567</strong>&nbsp;or mail us at support@chaldal.com.&nbsp;</p><p><br></p><p><strong>Q. How long do the deliveries take?</strong>&nbsp;</p><p><br></p><p>A. We are serving with 1 Hour Delivery Service to Azimpur, Badda, Banani, Banasree, Baridhara, Bashundhara RA, Cantonment, DOHS Banani, DOHS Baridhara, DOHS Mohakhali, Dhaka University, Dhanmondi, Eskaton, Farmgate, Gulshan, Kakrail, Kalabagan, Khilgaon, Mirpur, Mohakhali, Moghbazaar, Mohammadpur, Motijheel, Niketon, Nikunja, Pallabi, Paltan, Ramna, Rampura, Tejgaon, Uttara, DOHS Mirpur, Adabor, Shaymoli, Paikpara, Malibag, Gabtoli, Kallyanpur, Agargaon, Wari, Pink City, Uttar Khan, Dakshin Khan. For the rest of the Dhaka city, we are currently delivering within 4-7 hours timeframe.&nbsp;You can also specify a convenient time and we will send the products during that time.&nbsp;</p><p><br></p><p><strong>Q. What are your delivery hours?</strong>&nbsp;</p><p><br></p><p>A. We deliver from 8 am to 10 pm every day. You can choose from available slots to find something that is convenient to you.&nbsp;</p><p><br></p><p><strong>Q. How do I know when my order is here?</strong>&nbsp;</p><p><br></p><p>A. A Chaldal representative will call you as soon as they are at your house to let you know about your delivery.&nbsp;</p><p><br></p><p><strong>Q. How do I pay?</strong>&nbsp;</p><p><br></p><p>A. We accept cash on delivery and we also have Online Credit Card and Online Bkash service. Don’t worry, our Chaldal representatives should always carry enough change.&nbsp;</p>', 1, '2020-04-20 13:25:57', '2020-04-20 14:47:28');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`email`, `token`, `created_at`) VALUES
('arifuzzaman.rb@gmail.com', '$2y$10$liE2S.5BfqH6ggMWPNlXceoB5bqo0Eg5UC5lX93GVTH4J/lXE4WS6', '2020-04-24 02:03:53'),
('mokhles@gmail.com', '$2y$10$SkgL1PCvLVFNuEF4VE/xTONFOuN2rAwf8S0Ji0GjamlRY.NzH58nm', '2020-05-03 09:53:30');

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
(1, 'Cash', '', '', 1, 1, '2020-04-23 22:45:09', '2020-04-23 22:45:12'),
(2, 'paypal', 'AXhhMYItOyEdhEUJCF-wFASr9JGyPFd1f38jv32OtDzrxPiKUwBTLV9ewjgJJuZb8C_G7Nh-YXOil-vj', 'EF8JKcIf4YOMKtYTLBPiEx9VPenq6qiv5DNXlpJkDuPlIMUCYi16B08RDuLOY8r1VriMRNG563x_InvS', 1, 0, '2020-04-12 16:20:49', '2020-04-11 09:48:52'),
(3, 'stripe', 'pk_test_76vAdtoXsSBtYoxrZNCQAFPm007T5F0FL6', 'sk_test_6mdHPx4HzdfgvHl03vQeeKB500lLcs7oAy', 1, 0, '2020-04-12 16:20:50', '2020-05-11 03:19:36'),
(4, 'ssl-commerz', 'limme5e92958f76c27', 'limme5e92958f76c27@ssl', 1, 0, '2020-04-12 16:20:45', '2020-05-11 03:19:44'),
(5, 'Razorpay', 'rzp_test_u9yNniBONQCWfF', '2B5sHo2BbgRt9vnf6vaoSZk2', 1, 1, '2020-07-03 18:59:11', '2020-07-03 18:59:12');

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
(374, 3, 27, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(375, 3, 26, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(376, 3, 25, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(377, 3, 31, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(378, 3, 24, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(379, 3, 7, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(380, 3, 28, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(381, 3, 6, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(382, 3, 10, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(383, 3, 2, '2020-05-12 04:47:21', '2020-05-12 04:47:21'),
(416, 1, 9, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(417, 1, 8, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(418, 1, 1, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(419, 1, 10, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(420, 1, 11, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(421, 1, 12, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(422, 1, 13, '2020-07-10 03:45:20', '2020-07-10 03:45:20'),
(423, 1, 32, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(424, 1, 2, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(425, 1, 33, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(426, 1, 14, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(427, 1, 3, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(428, 1, 30, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(429, 1, 29, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(430, 1, 4, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(431, 1, 5, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(432, 1, 16, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(433, 1, 28, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(434, 1, 17, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(435, 1, 15, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(436, 1, 23, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(437, 1, 18, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(438, 1, 19, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(439, 1, 20, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(440, 1, 21, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(441, 1, 22, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(442, 1, 6, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(443, 1, 7, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(444, 1, 27, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(445, 1, 26, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(446, 1, 31, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(447, 1, 25, '2020-07-10 03:45:21', '2020-07-10 03:45:21'),
(448, 1, 24, '2020-07-10 03:45:21', '2020-07-10 03:45:21');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `sub_sub_category_id` int(11) DEFAULT 0,
  `brand_id` int(11) DEFAULT 0,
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

INSERT INTO `products` (`id`, `category_id`, `sub_category_id`, `sub_sub_category_id`, `brand_id`, `product_name`, `product_native_name`, `product_image`, `product_thumb`, `product_description`, `product_keyword`, `stock_quantity`, `current_quantity`, `quantity_unit`, `buying_price`, `selling_price`, `total_view`, `total_sold`, `price`, `discount_type`, `discount_status`, `discount`, `discount_amount`, `campaign_id`, `created_by`, `updated_by`, `home_view`, `hot_deal`, `status`, `created_at`, `updated_at`) VALUES
(3, 6, 10, 0, NULL, 'Kochur Chora', 'Kochur Chora', '5e27e57c1bddd.jpeg', NULL, '<p>kochur chora is very healthy vegitable .kochur chora is very healthy vegitable .kochur chora is very healthy vegitable .kochur chora is very healthy vegitable .kochur chora is very healthy vegitable .kochur chora is very healthy vegitable .kochur chora is very healthy vegitable .</p><p><br></p><p>lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .lorem ispum dolor suit imor .</p>', 'kochu, kochur chora, chora, kochur mathi', 121, 23, 'undefined', 12, 24, 0, 11, 0, 1, 0, 40, 40, 0, 1, 1, 1, 0, 1, '2020-01-22 00:02:36', '2020-06-07 03:25:15'),
(4, 4, 7, 0, 5, 'Dog Delicasi', 'Kuttar Mojadar Khana', '5e27e9db55cbd.jpeg', NULL, '<p>kuttar mojar mojar khana dana</p>', 'kuttar khana, dog food, kuttar mojadar, mojai moja', 120, 19, 'undefined', 300, 340, 0, 1, 0, 2, 1, 15, 51, 1, 1, 1, 1, 1, 1, '2020-01-22 00:21:16', '2020-06-07 03:25:12'),
(5, 6, 10, 0, NULL, 'Lady Finger', 'vendi', '5e27eb7db3e98.jpeg', NULL, '<p>Lady finger is very healthy food said by legend marzuk vai</p>', 'vendi, dedosh, ladi, finger', 112, 1, '1/2 kg', 12, 15, 0, 11, 0, 1, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-01-22 00:28:13', '2020-06-07 03:25:14'),
(6, 5, 11, 0, 9, 'Fresh Drinking Water 2 litter', 'Fresh khawar pani', '5e27ed8551fa2.jpeg', NULL, '<p>Fresh Drinking water </p>', 'pani, water, jol, lorem', 130, 21, 'undefined', 25, 30, 0, 10, 0, 1, 1, 5, 5, 7, 1, 1, 1, 0, 1, '2020-01-22 00:36:53', '2020-06-07 03:25:14'),
(7, 5, 4, NULL, 5, 'Beauty Achar 250 g bottle', 'Aamer achar', '5ed502140ed11.jpeg', NULL, '<p>khub tass</p>', 'achar, amer achar, beauty', 110, 10, 'undefined', 60, 80, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-01-22 00:42:46', '2020-06-07 03:25:12'),
(8, 3, 8, 0, 5, 'Rui Fish - 4kgs', 'rui deshis', '5e2d5dee01de0.jpeg', NULL, '<p>lorem ispum dolor </p>', 'mas, fish, rui, deshi, deshi mas, pukurer mas', 204, 104, '1kg', 2001, 2135, 0, 0, 0, 2, 1, 30, 640.5, 1, 1, 1, 1, 0, 1, '2020-01-26 03:37:50', '2020-06-07 03:25:14'),
(9, 3, 8, 0, 5, 'Hilsha Fish . 1kg size', 'Ilish Mas 1kg ojon', '5e2d898d6a19d.jpeg', NULL, '<p>Ilish is very Delicious fish famous in bangladesh .</p><p><br></p><p>we provide the fresh ilish from the river fodma </p>', 'mas, ilish, podmar ilish, hilsha of podma', 111, 9, '1kg', 500, 600, 0, 2, 0, 1, 0, 0, 0, 0, 1, 1, 1, 1, 1, '2020-01-26 06:43:57', '2020-06-09 07:00:47'),
(10, 3, 6, 0, 5, 'Sea Koi fish', 'Sagorer koi', '5e2d8ed2a087f.jpeg', NULL, '<p>this is most exciting lorem ispum odolro</p>', 'mas, sagorer mas, কই, মাছ', 120, 9, '1/2 kg', 100, 200, 0, 11, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-01-26 07:06:28', '2020-06-07 03:25:13'),
(11, 8, 23, 0, 5, 'Teer Soyabin oil 1kg pack', 'তীর সয়াবিন ১কেজি প্যাকেট', '5e2d90a4247ab.jpeg', NULL, NULL, 'tel, oil, pum oil, palm oil, soyabin', 120, 20, '1kg pack', 120, 125, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-01-26 07:14:12', '2020-06-07 03:25:14'),
(12, 5, 13, 0, 5, 'Snicker', 'Snicker', '5e2d91cacd2cd.jpeg', NULL, '<p>lorem ispum dolor tag</p>', 'chocklet, kitkat, candy, mimi', 300, 201, 'undefined', 30, 35, 0, 2, 0, 1, 0, 10, 10, 0, 1, 1, 1, 0, 1, '2020-01-26 07:19:07', '2020-06-07 03:25:14'),
(13, 5, 13, 0, 5, 'Center Fresh Stick 20gm', 'Center Fruit', '5e2d92ea6d65f.jpeg', NULL, '<p>lorem ispum dolor suit imor simply dummy text</p>', 'fruit, center, swingum, cingam', 123, 23, 'undefined', 23, 25, 0, 0, 0, 2, 1, 30, 7.5, 1, 1, 1, 1, 0, 1, '2020-01-26 07:23:54', '2020-06-07 03:25:14'),
(14, 5, 4, 0, 5, 'Bela Biscuit', 'Bela Buiscuit', '5e38ff451e96d.jpeg', NULL, '<p>lorem ispum dolor</p>', 'bela, khaja biscuite, dolor', 112, 12, 'undefined', 200, 220, 0, 0, 0, 2, 1, 2, 4.4, 7, 1, 1, 1, 0, 1, '2020-02-03 23:21:09', '2020-06-07 03:25:14'),
(15, 5, 14, 0, NULL, 'Egg Layer', 'Lal Dim', '5e67429647edd.png', NULL, '<p>lorem ispum dolor suit</p>', 'dim, anda, egg', 112, 12, '6pc / packet', 45, 48, 0, 0, 0, 2, 1, 2, 0.96, 6, 1, NULL, 1, 0, 1, '2020-03-10 01:32:38', '2020-06-07 03:25:14'),
(16, 2, 16, NULL, 2, 'Angel Selicon Nipple 6 month', 'feeder but', '5ed501eacbc2b.jpeg', NULL, '<p>feeder lorem ispum dolor suit imor simple dummy text</p>', 'feeder, baby feeder, feeder nipple', 220, 120, 'each', 40, 60, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-20 23:14:41', '2020-06-07 03:25:12'),
(18, 2, 16, NULL, 2, 'Angel Baby Feeding Bottle', 'Angel Baby Feeding Bottle', '5ed501d43db08.jpeg', NULL, '<p>lorem ispum dolor</p>', 'bottle, feeder, shishu', 112, 12, 'undefined', 230, 300, 0, 0, 0, 1, 0, 250, 250, 0, 1, 1, 1, 0, 1, '2020-03-20 23:18:23', '2020-06-07 03:25:13'),
(19, 2, 16, NULL, 3, 'Pur baby standard Nipple', 'Pur Nipple', '5ed50146cf416.jpeg', NULL, NULL, 'nipple', 123, 23, 'each', 120, 140, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-20 23:21:56', '2020-06-07 03:25:13'),
(20, 2, 15, NULL, 6, 'Boshundara diaper', 'boshudara diapers', '5ed501670b995.jpeg', NULL, '<p>boshundara xxl diapers lorem ispum dorol suit imor simple dummy text</p>', 'dipers, baby diapers', 223, 123, 'undefined', 340, 460, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-20 23:33:39', '2020-06-07 03:25:13'),
(21, 2, 15, NULL, 9, 'Love Baby baby Diapers', 'morplix diapers', '5ed5011c8ad91.jpeg', NULL, '<p>lorem ispum dolor suit diapers and wipes category </p>', 'wipes, morplex', 134, 34, '60 pieces', 123, 321, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-20 23:37:20', '2020-06-07 03:25:13'),
(22, 2, 17, NULL, 2, 'Nestlé LACTOGEN 4 Follow Up Formula (2-5years) BIB', 'Nestlé LACTOGEN 4 Follow Up Formula (2-5years) BIB', '5ed50069118b3.jpeg', NULL, '<p>neslte nan </p>', 'nestle, baby food', 112, 12, '400gm', 800, 830, 0, 0, 0, 2, 1, 80, 664, 0, 1, 1, 1, 0, 1, '2020-03-20 23:54:23', '2020-06-07 03:25:13'),
(23, 2, 17, NULL, 6, 'Nestlé Cerelac 1 Wheat With 3 Fruits (6 months +) BIB', 'Nestlé Cerelac 1 Wheat With 3 Fruits (6 months +) BIB', '5ed5005d3fa18.jpeg', NULL, NULL, 'cerelak', 445, 344, '350gm', 400, 450, 0, 1, 0, 2, 1, 60, 270, 0, 1, 1, 1, 0, 1, '2020-03-21 00:03:24', '2020-06-07 03:25:13'),
(24, 2, 17, NULL, 6, 'Cow & Gate Follow On Milk 2 (From Six Months)', 'Cow & Gate Follow On Milk 2 (From Six Months)', '5ed500f6a137c.jpeg', NULL, NULL, 'nestle, cow milk', 134, 34, '800 gm', 1000, 1095, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-21 00:09:51', '2020-06-07 03:25:13'),
(25, 2, 17, NULL, 11, 'Baby Luck 2 (6-18 months) Tin', 'Baby Luck 2 (6-18 months) Tin', '5ed500d82f9a9.jpeg', NULL, '<p>baby luck semi lorem ispum dolor 2-6 years </p>', 'baby luck', 134, 34, '800gm', 500, 590, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-21 00:22:13', '2020-06-07 03:25:13'),
(26, 2, 17, NULL, 11, 'Biomil AR (Infants)', 'Biomil AR (Infants)', '5ed4feb18f889.jpeg', NULL, NULL, 'biomil', 123, 20, '400 gm', 400, 450, 0, 3, 0, 2, 1, 70, 315, 0, 1, 1, 1, 1, 1, '2020-03-21 00:25:13', '2020-07-06 02:15:41'),
(27, 2, 17, NULL, 11, 'Gerber MultiGrain Cereal', 'Gerber MultiGrain Cereal', '5ed4fe8034ff1.jpeg', NULL, '<p>baby food lorem ispum dolor suit imor simple dummy</p>', 'garbel', 134, 27, '220 gm', 900, 915, 0, 7, 0, 1, 1, 800, 800, 0, 1, 1, 1, 1, 1, '2020-03-21 00:38:24', '2020-07-06 02:15:41'),
(28, 2, 17, NULL, 11, 'Ensure Plus Vanilla Flavour Powder Jar', 'Ensure Plus Vanilla Flavour Powder Jar', '5ed4fe67788a2.jpeg', NULL, '<h1>Ensure Plus Vanilla Flavour Powder Jar</h1><p><br></p>', 'ensure, baby food', 165, 63, '500 gm', 234, 435, 0, 2, 0, 1, 1, 300, 300, 0, 1, 1, 1, 1, 1, '2020-03-21 00:42:57', '2020-06-07 03:25:13'),
(29, 2, 17, NULL, 12, 'Fasska Gastro-Fix Special Formula Tin', 'Fasska Gastro-Fix Special Formula Tin', '5ed500bd5f6dc.jpeg', NULL, NULL, 'fasko', 176, 76, '200 gm', 1200, 1300, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-21 00:52:09', '2020-06-07 03:25:13'),
(30, 2, 19, NULL, 13, 'Smartcare Silicon Nipple (6+ months) L', 'Smartcare Silicon Nipple (6+ months) L', '5ed5009a5f65e.jpeg', NULL, NULL, 'nipple', 123, 22, 'each', 45, 55, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-21 01:01:14', '2020-06-07 03:25:13'),
(31, 2, 19, NULL, 13, 'Birthday Celebration Balloon', 'Birthday Celebration Balloon', '5ed5007ff0b8f.jpeg', NULL, NULL, 'farlin, balun, baby khelna', 245, 145, '22 pc', 80, 60, 0, 2, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-03-21 01:06:56', '2020-06-07 03:25:13'),
(32, 4, 21, NULL, NULL, 'Purina Gourmet Mon Petit Game Liver And Beef', 'Purina Gourmet Mon Petit Game Liver And Beef', '5ed4f5e2c1268.jpeg', NULL, NULL, 'bilair khana, cat food, cat, kitten', 125, 22, '400gm', 320, 400, 0, 3, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:07:19', '2020-06-07 03:25:13'),
(33, 4, 21, NULL, NULL, 'Purina Sheba Fresh Choise With Salmon', 'Purina Sheba Fresh Choise With Salmon', '5ed4f5b521c00.jpeg', NULL, '<p>\"Contains twenty-four (24) 2.6 oz. twin pack trays (48 servings total) of SHEBA PERFECT PORTIONS Wet Cat Food Cuts in Gravy Variety Pack: (12) Gourmet Salmon Entrée, (6) Signature Tuna Entrée, and (6) Delicate Whitefish &amp; Tuna Entrée</p><p>Made with real protein, plus essential vitamins and minerals for cat maintenance and kitten growth</p><p>Delectable soft cat food made without grain - no corn, soy, or wheat; Calorie Content (Calculated): 1170 kcal ME/kg, 45 kcal ME/serving</p><p>Your cat will devour the delicious taste of premium SHEBA Wet Cat Food in Gravy Trays</p>', 'hell, cat', 169, 65, '350gm', 300, 450, 0, 4, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:17:19', '2020-06-07 03:25:13'),
(34, 4, 7, NULL, 6, 'Drools Adult Dog Food Chicken And Egg', 'Drools Adult Dog Food Chicken And Egg', '5ed4ff6275ab8.jpeg', NULL, '<p>nutrients, minerals and nourishment for everything from solid issues that remains to be worked out assimilation. Slobbers chicken and egg is created to enable your canine to carry on with a long and sound life. Omega 6 and 3 unsaturated fats to enable your pooch to have solid skin and wonderful coat. Chicken, entire dried eggs, corn, rice, wheat, corn gluten feast, fish oil, soya refined, corn oil, lecithin, basic amino corrosive, minerals, nutrients, salt and cancer prevention agents.</p><p>Nutritional facts/Ingredients :\"</p><p>Antioxidants, Chicken, Corn, Corn gluten meal, corn oil, Essential Amino Acids, Fish Oil, Lecithin, Minerals, Salt, Soya Refined oil, Vitamins, Whole Dried Eggs\"</p>', NULL, 121, 21, '340gm', 250, 450, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:22:40', '2020-06-07 03:25:13'),
(35, 4, 7, NULL, 8, 'Foodinnova Dog Food Hong Hong Can Lamb Flavor', 'Foodinnova Dog Food Hong Hong Can Lamb Flavor', '5ed4ff8b14fec.jpeg', NULL, '<p>Produced from premiun quality meat. Contains Vitamin E and Collagen for a healthy skin and lustrous coat.</p><p>\"</p><p>Nutritional facts/Ingredients :Angkak, Chicken carcass, collagen, Enhencer, Ferric Oxide, Jelly powder, Lamb flavor, Lamb heart, Rice, rice flour, Tapioca modified starch, Tuna red meat, Vitamin and Minerals, Vitamin E</p>', 'dog, kuttar khaddo, khana', 165, 65, '700gm', 1205, 1500, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:26:18', '2020-06-07 03:25:13'),
(36, 4, 7, NULL, 2, 'Goodies Dog Food Milky Bone Calcium Plus S', 'Goodies Dog Food Milky Bone Calcium Plus S', '5ed4fed528dec.jpeg', NULL, NULL, 'kuttar khana', 132, 32, '520gm', 256, 300, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:28:52', '2020-06-07 03:25:13'),
(37, 3, 20, NULL, NULL, 'Organic Faissa Dry Fish', 'Organic Puti mas Dry Fish', '5ed4fcf7ad6dc.jpeg', NULL, NULL, 'shutki', 125, 20, '240gm', 120, 350, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:32:22', '2020-06-07 03:25:13'),
(38, 3, 20, NULL, NULL, 'CoxBazar\'s churi shutki', 'deshi churi shutki', '5ed5003c53f87.jpeg', NULL, NULL, 'churi', 121, 21, '500gm', 300, 400, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:34:37', '2020-06-07 03:25:13'),
(39, 5, 4, NULL, 5, 'Pran Muri packet', 'Pran muri', '5ed500016a2fb.jpeg', NULL, NULL, 'dfdsf', 123, 21, '1/2kg', 30, 40, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-11 04:43:26', '2020-06-07 03:25:13'),
(40, 5, 4, 0, 6, 'Kurkure Cream & Onion Chips 50g', 'Kurkure Cream & Onion Chips 50g', '5eb92e51bb3bc.jpeg', NULL, NULL, 'chips', 152, 52, '50gm', 12, 15, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 04:52:02', '2020-06-07 03:25:14'),
(41, 5, 4, 0, 6, 'Ruchi Bar-B-Q Chanachur 150gm', 'Ruchi Bar-B-Q Chanachur 150gm', '5eb92ed846213.jpeg', NULL, NULL, 'chanchur', 220, 120, '200gm', 40, 45, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 04:54:16', '2020-06-07 03:25:14'),
(42, 6, 9, 0, NULL, 'GREEN MANGO', 'kacha am', '5eb93026b9598.jpeg', NULL, NULL, NULL, 458, 57, '1kg', 50, 60, 0, 1, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 04:59:51', '2020-06-07 05:40:51'),
(43, 6, 9, 0, NULL, 'Dates  Lulu Loose kg', 'Dates (Khejur) Lulu Loose kg', '5eb9306fac1b3.jpeg', NULL, NULL, 'khajur', 520, 119, '1kg', 600, 800, 0, 1, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:01:03', '2020-06-07 05:40:51'),
(44, 6, 9, 0, NULL, 'Apple Fuji(P)kg', 'Apple Fuji(P)kg', '5eb930c1be333.jpeg', NULL, NULL, 'apple', 520, 120, '1kg', 180, 200, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:02:25', '2020-06-07 05:40:51'),
(45, 6, 9, 0, NULL, 'Sweet Orange South Africa', 'Sweet Orange South Africa', '5eb930f7708db.jpeg', NULL, NULL, 'komola', 420, 20, '1kg', 210, 220, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:03:19', '2020-06-07 05:40:51'),
(46, 6, 10, 0, NULL, 'Snake Gourd (Chichinga) 1 Kg', 'Snake Gourd (Chichinga) 1 Kg', '5eb9316f6a081.jpeg', NULL, NULL, 'sosinda', 120, 20, '1kg', 20, 30, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:05:19', '2020-06-07 03:25:14'),
(47, 6, 10, 0, 2, 'Tomato red', 'Tomato Lal Kg 1 Kg', '5eb931cbbd2d5.jpeg', NULL, NULL, 'khatta', 120, 19, '2kg', 20, 25, 0, 1, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 1, 1, '2020-05-11 05:06:51', '2020-06-07 03:25:12'),
(48, 6, 10, 0, 3, 'Sweet pumpkin', 'Mishti Kumra', '5eb9322db463b.jpeg', NULL, NULL, 'misti komba', 158, 58, '1/2kg', 15, 25, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:08:29', '2020-06-07 03:25:14'),
(49, 6, 10, 0, 1, 'Eggplant/Begun (Long) 1 Kg', 'Eggplant/Begun (Long) 1 Kg', '5eb932a5bcd9d.jpeg', NULL, NULL, 'bagun', 220, 120, '1kg', 35, 40, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:10:29', '2020-06-07 03:25:14'),
(50, 6, 9, 0, 2, 'Apple Green 1 Kg', 'Apple Green 1 Kg', '5eb93302ce3a5.jpeg', NULL, NULL, 'apple, green apple', 450, 42, '1kg', 200, 220, 0, 9, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, '2020-05-11 05:12:02', '2020-07-06 02:11:20'),
(51, 6, 9, 0, NULL, 'Pear White (Nashpati) 1 Kg', 'Pear White (Nashpati) 1 Kg', '5eb9337bdba46.jpeg', NULL, NULL, NULL, 452, 47, '1kg', 200, 205, 0, 6, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 1, 1, '2020-05-11 05:14:03', '2020-06-11 02:25:04'),
(52, 3, 6, 0, 2, 'Pangas Cultured Medium (P)', 'Pangas Cultured Medium (P)', '5eb933e7f0cd5.jpeg', NULL, NULL, NULL, 125, 25, '1kg', 150, 160, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:15:52', '2020-06-07 03:25:14'),
(53, 3, 6, 0, 8, 'Telapiya Big', 'Telapiya Big (2 PCs/ Kg)', '5eb938480b158.jpeg', NULL, NULL, 'dfd', 165, 65, '2pc / kg', 120, 140, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:34:32', '2020-06-07 03:25:14'),
(54, 5, 11, 0, 9, 'Coke(Coca Cola) Can', 'Coke(Coca Cola) Can', '5eb938d355acd.jpeg', NULL, NULL, 'cocacola, coc', 300, 200, '250ml', 35, 40, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:36:51', '2020-06-07 03:25:14'),
(55, 5, 11, 0, 5, '7 up (Bottle) 500ml', '7 up (Bottle) 500ml', '5eb93908086fc.jpeg', NULL, NULL, '7up', 120, 20, '400ml', 35, 40, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:37:44', '2020-06-07 03:25:14'),
(56, 5, 11, 0, 5, 'Pepsi Diet 500 ml (Bottle)', 'Pepsi Diet 500 ml (Bottle)', '5eb9399f16962.jpeg', NULL, NULL, 'pepsi', 198, 98, '500ml', 45, 50, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:40:15', '2020-06-07 03:25:14'),
(57, 7, 26, 0, 10, 'Broiler Chicken Drumstick per Kg 1 Kg', 'Broiler Chicken Drumstick per Kg 1 Kg', '5eb93b8a0f7c2.jpeg', NULL, NULL, 'murgi', 130, 30, '1kg', 200, 220, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:48:26', '2020-06-07 03:25:14'),
(58, 7, 26, 0, 13, 'Broiler Chicken Breast with Bone', 'Broiler Chicken Breast with Bone (Kg) 1 Kg', '5eb93bf3bbba9.jpeg', NULL, NULL, 'murgi', 120, 20, '1kg', 200, 220, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:50:11', '2020-06-07 03:25:14'),
(59, 7, 27, 0, 8, 'Beef Premium', 'Beef Premium per Kg (+/- 100gm) 1 Kg', '5eb93c893ea1c.jpeg', NULL, NULL, 'gorur mangsho', 120, 20, '1kg', 600, 650, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:52:41', '2020-06-07 03:25:14'),
(60, 5, 12, 0, 9, 'Olympic Tip Crispy Salted Biscuits', 'Olympic Tip Crispy Salted Biscuits', '5eb93d458fb30.jpeg', NULL, NULL, 'biscuit', 120, 20, '1 pack', 220, 230, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:55:49', '2020-06-07 03:25:14'),
(61, 5, 12, 0, 9, 'Haque Digestive Biscuits', 'Haque Digestive Biscuits', '5eb93defd3960.jpeg', NULL, NULL, 'bis', 125, 25, '1 pack', 20, 23, 0, 0, 0, 0, 0, 0, 0, 0, 1, NULL, 1, 0, 1, '2020-05-11 05:58:40', '2020-06-07 03:25:14'),
(62, 6, 9, 3, 12, 'Apple For Test', 'Apple Testing', '5ec4346f2b33a.jpeg', NULL, '<p>this is apple greeen testing lorem </p>', 'aplle, apple green, apple test', 420, 19, '1kg', 220, 230, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 1, '2020-05-19 13:33:03', '2020-06-07 05:40:51');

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
(7, 14, '1580793670_3693.jpg', 1, '2020-02-03 23:21:10', '2020-02-03 23:21:10'),
(8, 18, '1584767975_3453.webp', 1, '2020-03-20 23:19:35', '2020-03-20 23:19:35'),
(9, 20, '1584768908_2043.webp', 1, '2020-03-20 23:35:08', '2020-03-20 23:35:08'),
(12, 21, '1584769233_2197.webp', 1, '2020-03-20 23:40:33', '2020-03-20 23:40:33');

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
(99, 13, 'fruit', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(100, 13, 'center', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(101, 13, 'swingum', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(102, 13, 'cingam', NULL, 1, '2020-01-27 00:08:26', '2020-01-27 00:08:26'),
(107, 6, 'pani', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(108, 6, 'water', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(109, 6, 'jol', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(110, 6, 'lorem', NULL, 1, '2020-02-03 04:48:59', '2020-02-03 04:48:59'),
(117, 14, 'bela', NULL, 1, '2020-02-05 00:05:07', '2020-02-05 00:05:07'),
(118, 14, 'khaja biscuite', NULL, 1, '2020-02-05 00:05:07', '2020-02-05 00:05:07'),
(119, 14, 'dolor', NULL, 1, '2020-02-05 00:05:07', '2020-02-05 00:05:07'),
(130, 12, 'chocklet', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(131, 12, 'kitkat', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(132, 12, 'candy', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(133, 12, 'mimi', NULL, 1, '2020-03-09 00:43:38', '2020-03-09 00:43:38'),
(134, 15, 'dim', NULL, 1, '2020-03-10 01:32:38', '2020-03-10 01:32:38'),
(135, 15, 'anda', NULL, 1, '2020-03-10 01:32:39', '2020-03-10 01:32:39'),
(136, 15, 'egg', NULL, 1, '2020-03-10 01:32:39', '2020-03-10 01:32:39'),
(209, 8, 'mas', NULL, 1, '2020-05-11 04:36:37', '2020-05-11 04:36:37'),
(210, 8, 'fish', NULL, 1, '2020-05-11 04:36:37', '2020-05-11 04:36:37'),
(211, 8, 'rui', NULL, 1, '2020-05-11 04:36:37', '2020-05-11 04:36:37'),
(212, 8, 'deshi', NULL, 1, '2020-05-11 04:36:37', '2020-05-11 04:36:37'),
(213, 8, 'deshi mas', NULL, 1, '2020-05-11 04:36:37', '2020-05-11 04:36:37'),
(214, 8, 'pukurer mas', NULL, 1, '2020-05-11 04:36:37', '2020-05-11 04:36:37'),
(215, 9, 'mas', NULL, 1, '2020-05-11 04:36:51', '2020-05-11 04:36:51'),
(216, 9, 'ilish', NULL, 1, '2020-05-11 04:36:51', '2020-05-11 04:36:51'),
(217, 9, 'podmar ilish', NULL, 1, '2020-05-11 04:36:51', '2020-05-11 04:36:51'),
(218, 9, 'hilsha of podma', NULL, 1, '2020-05-11 04:36:51', '2020-05-11 04:36:51'),
(219, 10, 'mas', NULL, 1, '2020-05-11 04:39:07', '2020-05-11 04:39:07'),
(220, 10, 'sagorer mas', NULL, 1, '2020-05-11 04:39:07', '2020-05-11 04:39:07'),
(221, 10, 'কই', NULL, 1, '2020-05-11 04:39:07', '2020-05-11 04:39:07'),
(222, 10, 'মাছ', NULL, 1, '2020-05-11 04:39:07', '2020-05-11 04:39:07'),
(224, 40, 'chips', NULL, 1, '2020-05-11 04:52:02', '2020-05-11 04:52:02'),
(225, 41, 'chanchur', NULL, 1, '2020-05-11 04:54:16', '2020-05-11 04:54:16'),
(226, 43, 'khajur', NULL, 1, '2020-05-11 05:01:03', '2020-05-11 05:01:03'),
(227, 44, 'apple', NULL, 1, '2020-05-11 05:02:25', '2020-05-11 05:02:25'),
(228, 45, 'komola', NULL, 1, '2020-05-11 05:03:19', '2020-05-11 05:03:19'),
(229, 46, 'sosinda', NULL, 1, '2020-05-11 05:05:19', '2020-05-11 05:05:19'),
(230, 47, 'khatta', NULL, 1, '2020-05-11 05:06:51', '2020-05-11 05:06:51'),
(231, 48, 'misti komba', NULL, 1, '2020-05-11 05:08:29', '2020-05-11 05:08:29'),
(232, 49, 'bagun', NULL, 1, '2020-05-11 05:10:29', '2020-05-11 05:10:29'),
(235, 50, 'apple', NULL, 1, '2020-05-11 05:12:59', '2020-05-11 05:12:59'),
(236, 50, 'green apple', NULL, 1, '2020-05-11 05:12:59', '2020-05-11 05:12:59'),
(237, 53, 'dfd', NULL, 1, '2020-05-11 05:34:32', '2020-05-11 05:34:32'),
(238, 54, 'cocacola', NULL, 1, '2020-05-11 05:36:51', '2020-05-11 05:36:51'),
(239, 54, 'coc', NULL, 1, '2020-05-11 05:36:51', '2020-05-11 05:36:51'),
(240, 55, '7up', NULL, 1, '2020-05-11 05:37:44', '2020-05-11 05:37:44'),
(241, 56, 'pepsi', NULL, 1, '2020-05-11 05:40:15', '2020-05-11 05:40:15'),
(242, 11, 'tel', NULL, 1, '2020-05-11 05:41:21', '2020-05-11 05:41:21'),
(243, 11, 'oil', NULL, 1, '2020-05-11 05:41:21', '2020-05-11 05:41:21'),
(244, 11, 'pum oil', NULL, 1, '2020-05-11 05:41:21', '2020-05-11 05:41:21'),
(245, 11, 'palm oil', NULL, 1, '2020-05-11 05:41:21', '2020-05-11 05:41:21'),
(246, 11, 'soyabin', NULL, 1, '2020-05-11 05:41:21', '2020-05-11 05:41:21'),
(247, 57, 'murgi', NULL, 1, '2020-05-11 05:48:26', '2020-05-11 05:48:26'),
(248, 58, 'murgi', NULL, 1, '2020-05-11 05:50:11', '2020-05-11 05:50:11'),
(249, 59, 'gorur mangsho', NULL, 1, '2020-05-11 05:52:41', '2020-05-11 05:52:41'),
(250, 60, 'biscuit', NULL, 1, '2020-05-11 05:55:49', '2020-05-11 05:55:49'),
(251, 61, 'bis', NULL, 1, '2020-05-11 05:58:40', '2020-05-11 05:58:40'),
(255, 62, 'aplle', NULL, 1, '2020-05-19 14:10:55', '2020-05-19 14:10:55'),
(256, 62, 'apple green', NULL, 1, '2020-05-19 14:10:55', '2020-05-19 14:10:55'),
(257, 62, 'apple test', NULL, 1, '2020-05-19 14:10:55', '2020-05-19 14:10:55'),
(258, 33, 'hell', NULL, 1, '2020-06-01 06:33:57', '2020-06-01 06:33:57'),
(259, 33, 'cat', NULL, 1, '2020-06-01 06:33:57', '2020-06-01 06:33:57'),
(260, 32, 'bilair khana', NULL, 1, '2020-06-01 06:34:42', '2020-06-01 06:34:42'),
(261, 32, 'cat food', NULL, 1, '2020-06-01 06:34:42', '2020-06-01 06:34:42'),
(262, 32, 'cat', NULL, 1, '2020-06-01 06:34:42', '2020-06-01 06:34:42'),
(263, 32, 'kitten', NULL, 1, '2020-06-01 06:34:42', '2020-06-01 06:34:42'),
(264, 37, 'shutki', NULL, 1, '2020-06-01 07:04:56', '2020-06-01 07:04:56'),
(266, 28, 'ensure', NULL, 1, '2020-06-01 07:11:03', '2020-06-01 07:11:03'),
(267, 28, 'baby food', NULL, 1, '2020-06-01 07:11:03', '2020-06-01 07:11:03'),
(268, 27, 'garbel', NULL, 1, '2020-06-01 07:11:28', '2020-06-01 07:11:28'),
(269, 26, 'biomil', NULL, 1, '2020-06-01 07:12:17', '2020-06-01 07:12:17'),
(270, 36, 'kuttar khana', NULL, 1, '2020-06-01 07:12:53', '2020-06-01 07:12:53'),
(271, 35, 'dog', NULL, 1, '2020-06-01 07:15:55', '2020-06-01 07:15:55'),
(272, 35, 'kuttar khaddo', NULL, 1, '2020-06-01 07:15:55', '2020-06-01 07:15:55'),
(273, 35, 'khana', NULL, 1, '2020-06-01 07:15:55', '2020-06-01 07:15:55'),
(274, 39, 'dfdsf', NULL, 1, '2020-06-01 07:17:53', '2020-06-01 07:17:53'),
(275, 38, 'churi', NULL, 1, '2020-06-01 07:18:52', '2020-06-01 07:18:52'),
(276, 23, 'cerelak', NULL, 1, '2020-06-01 07:19:25', '2020-06-01 07:19:25'),
(277, 22, 'nestle', NULL, 1, '2020-06-01 07:19:37', '2020-06-01 07:19:37'),
(278, 22, 'baby food', NULL, 1, '2020-06-01 07:19:37', '2020-06-01 07:19:37'),
(279, 31, 'farlin', NULL, 1, '2020-06-01 07:20:00', '2020-06-01 07:20:00'),
(280, 31, 'balun', NULL, 1, '2020-06-01 07:20:00', '2020-06-01 07:20:00'),
(281, 31, 'baby khelna', NULL, 1, '2020-06-01 07:20:00', '2020-06-01 07:20:00'),
(282, 30, 'nipple', NULL, 1, '2020-06-01 07:20:26', '2020-06-01 07:20:26'),
(283, 29, 'fasko', NULL, 1, '2020-06-01 07:21:01', '2020-06-01 07:21:01'),
(284, 25, 'baby luck', NULL, 1, '2020-06-01 07:21:28', '2020-06-01 07:21:28'),
(285, 24, 'nestle', NULL, 1, '2020-06-01 07:21:58', '2020-06-01 07:21:58'),
(286, 24, 'cow milk', NULL, 1, '2020-06-01 07:21:58', '2020-06-01 07:21:58'),
(287, 21, 'wipes', NULL, 1, '2020-06-01 07:22:36', '2020-06-01 07:22:36'),
(288, 21, 'morplex', NULL, 1, '2020-06-01 07:22:36', '2020-06-01 07:22:36'),
(291, 19, 'nipple', NULL, 1, '2020-06-01 07:23:18', '2020-06-01 07:23:18'),
(292, 20, 'dipers', NULL, 1, '2020-06-01 07:23:51', '2020-06-01 07:23:51'),
(293, 20, 'baby diapers', NULL, 1, '2020-06-01 07:23:51', '2020-06-01 07:23:51'),
(297, 18, 'bottle', NULL, 1, '2020-06-01 07:25:40', '2020-06-01 07:25:40'),
(298, 18, 'feeder', NULL, 1, '2020-06-01 07:25:40', '2020-06-01 07:25:40'),
(299, 18, 'shishu', NULL, 1, '2020-06-01 07:25:40', '2020-06-01 07:25:40'),
(300, 16, 'feeder', NULL, 1, '2020-06-01 07:26:02', '2020-06-01 07:26:02'),
(301, 16, 'baby feeder', NULL, 1, '2020-06-01 07:26:02', '2020-06-01 07:26:02'),
(302, 16, 'feeder nipple', NULL, 1, '2020-06-01 07:26:02', '2020-06-01 07:26:02'),
(303, 7, 'achar', NULL, 1, '2020-06-01 07:26:44', '2020-06-01 07:26:44'),
(304, 7, 'amer achar', NULL, 1, '2020-06-01 07:26:44', '2020-06-01 07:26:44'),
(305, 7, 'beauty', NULL, 1, '2020-06-01 07:26:44', '2020-06-01 07:26:44');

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
(61, 1, 'Limmex Groce', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(62, 1, 'grocery', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(63, 1, 'ecommerce', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(64, 1, 'home applience', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(65, 1, 'lacommerz', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(66, 1, 'lacommerz', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(67, 1, 'La commerz', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(68, 1, 'La commerz', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(69, 1, 'Limmex ecommerce', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(70, 1, 'Limmex ecommerce', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(71, 1, 'Limmex Automation', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(72, 1, 'Limmex Automation', '2020-06-01 08:04:49', '2020-06-01 08:04:49'),
(73, 1, 'limmerz', '2020-06-01 08:04:49', '2020-06-01 08:04:49');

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
(1, 'Limmerz | Start Your Own Ecommerce Today', '5ed50b0000acd.jpeg', 'sitemap.com', 'Limmex Groce, grocery, ecommerce, home applience, lacommerz, lacommerz, La commerz, La commerz, Limmex ecommerce, Limmex ecommerce, Limmex Automation, Limmex Automation, limmerz', 'Limmex Automation', 'Limmerz is an ecommerce solution for both grocery and lifestyle based on laravel and vue.js', '2020-02-09 00:05:09', '2020-06-01 08:04:49');

-- --------------------------------------------------------

--
-- Table structure for table `shipping_areas`
--

CREATE TABLE `shipping_areas` (
  `id` int(10) UNSIGNED NOT NULL,
  `city` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_areas`
--

INSERT INTO `shipping_areas` (`id`, `city`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Sonagazi', 1, '2020-04-08 22:55:04', '2020-04-08 22:55:06'),
(2, 'Porshuram', 1, '2020-04-08 22:55:59', '2020-05-03 10:25:25'),
(3, 'Fulgazi', 1, '2020-04-08 22:56:02', '2020-04-08 22:56:03'),
(4, 'Feni', 1, '2020-04-08 22:56:04', '2020-04-08 22:56:05');

-- --------------------------------------------------------

--
-- Table structure for table `shipping_costs`
--

CREATE TABLE `shipping_costs` (
  `id` int(10) UNSIGNED NOT NULL,
  `shipping_amount` double NOT NULL DEFAULT 0,
  `minimum_order_amount` double DEFAULT NULL,
  `order_amount` double NOT NULL,
  `discount_amount` double NOT NULL,
  `shipping_status` tinyint(4) NOT NULL DEFAULT 0,
  `discount_status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_costs`
--

INSERT INTO `shipping_costs` (`id`, `shipping_amount`, `minimum_order_amount`, `order_amount`, `discount_amount`, `shipping_status`, `discount_status`, `created_at`, `updated_at`) VALUES
(1, 40, 300, 1500, 20, 1, 1, '2020-04-18 20:48:42', '2020-05-18 06:32:41');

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
  `theme_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hot_deal_status` tinyint(4) DEFAULT 1,
  `slider_status` tinyint(4) DEFAULT 1,
  `onsale_status` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shop_settings`
--

INSERT INTO `shop_settings` (`id`, `shop_name`, `shop_short_name`, `address`, `footer_text`, `phone`, `email`, `facebook`, `twitter`, `youtube`, `logo_header`, `logo_footer`, `favicon`, `theme_color`, `hot_deal_status`, `slider_status`, `onsale_status`, `created_at`, `updated_at`) VALUES
(1, 'Limmerz', NULL, '219 muktobangla complex , Dhaka-1205', '2020 all right reserve by@LimmexAutomation', '01834394216', 'business@limmexbd.com', 'https://facebook.com', 'https://twitter.com', 'https://youtube.com', '5ed50bc056bf0.png', '5ed50bc05fd25.png', '5ed50bc066add.png', '#E3106E', 1, 1, 1, '2020-02-10 03:00:06', '2020-06-01 08:08:00');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slider_image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `back_link_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `title`, `slider_image`, `back_link_url`, `description`, `status`, `created_at`, `updated_at`) VALUES
(3, 'slider - II', 'slider_banner5f0889b23b0bc.png', 'http://localhost/software/swissgroce/product/sub-category/16/Feeders', NULL, 1, '2020-07-10 09:30:58', '2020-07-10 19:20:45'),
(4, 'slider - III', 'slider_banner5f088a12015b2.png', 'http://localhost/software/swissgroce/product/sub-category/21/Kitten-Food', NULL, 1, '2020-07-10 09:32:34', '2020-07-10 19:21:14'),
(5, 'Limmerz Slider - I', 'slider_banner5f08bd1d0769b.png', 'http://localhost/software/swissgroce/product/sub-category/20/Dry-Fish', NULL, 1, '2020-07-10 13:10:22', '2020-07-10 19:22:21'),
(6, 'Limmerz Slider - II', 'slider_banner5f08bd828333d.png', 'http://localhost/software/swissgroce/product/sub-category/11/Drinks-&-Minerals', NULL, 1, '2020-07-10 13:12:02', '2020-07-10 19:22:41');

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
(1, 'facebook', '1256802924708629', '793eeb9bc876ec94526243a212fd2f2e', 1, 1, '2020-04-11 16:09:55', '2020-04-24 23:09:28'),
(2, 'google', '500564591191-vcvu4nodvnca5c7nq6tr21fq2hhb0e11.apps.googleusercontent.com', 'FTiJAbCehKbdVWRIcDHDsG0Z', 1, 1, '2020-04-11 16:09:57', '2020-04-24 23:09:32'),
(3, 'twitter', 'your_twitter_app_id', 'your_twitter_app_secret', 0, 0, '2020-04-11 16:10:01', '2020-06-01 08:43:41');

-- --------------------------------------------------------

--
-- Table structure for table `stockhistories`
--

CREATE TABLE `stockhistories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_brand` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_category` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_sub_category` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `added_new_stock` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(10) UNSIGNED NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`, `status`, `created_at`, `updated_at`) VALUES
(1, 'sanita@gmail.com', 1, '2020-05-02 04:18:34', '2020-05-02 04:18:34'),
(2, 'Nimata@email.com', 1, '2020-05-02 04:18:39', '2020-05-02 04:18:39'),
(3, 'Namata@email.com', 1, '2020-05-02 04:18:45', '2020-05-02 04:18:45'),
(4, 'jamata@email.com', 1, '2020-05-02 04:19:02', '2020-05-02 04:19:02');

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
(4, 5, 'Snacks', 'Otirikto khawa', '5eb91ed1a55f4.png', 1, 1, '2020-01-05 05:06:03', '2020-05-11 03:45:53'),
(6, 3, 'Freshwater Fish', 'nodir mas', '5eb91413e8142.png', 1, 1, '2020-01-09 04:16:02', '2020-05-11 03:00:03'),
(7, 4, 'Dog Foodsss', 'kuttar khanas', '5e1b03d55bd30.png', 1, 1, '2020-01-12 01:42:04', '2020-01-14 06:08:17'),
(8, 3, 'Saltwater Fish', 'Sagorer mas', '5eb9137896f0e.png', 1, 1, '2020-01-13 05:49:10', '2020-05-11 02:57:28'),
(9, 6, 'Fruits', 'Fol', '5eb921ab97d76.png', 1, 1, '2020-01-19 05:22:48', '2020-05-11 03:58:03'),
(10, 6, 'Fresh Vagitable', 'Taja Sobji', '5eb921b591094.png', 1, 1, '2020-01-20 04:15:53', '2020-05-11 03:58:13'),
(11, 5, 'Drinks & Minerals', 'Panio', '5eb91e73a1e27.png', 1, 1, '2020-01-22 00:32:23', '2020-05-11 05:38:48'),
(12, 5, 'Bekary & Bread', 'ruti', '5eb91e8d9c27e.png', 1, 1, '2020-01-26 07:11:29', '2020-05-11 03:44:45'),
(13, 5, 'Chocolates & Candies', 'Chocolates & Candies', '5eb91e066aa96.png', 1, 1, '2020-01-26 07:16:04', '2020-05-11 03:42:30'),
(14, 5, 'Breakfast', 'Sokaler Nasta', '5eb91d498c7ea.png', 1, 1, '2020-03-10 01:11:00', '2020-05-11 03:39:21'),
(15, 2, 'Dipers & wipes', 'Dipers & wipes', '5e7322d86d49a.png', 1, 1, '2020-03-19 01:44:25', '2020-03-19 01:44:25'),
(16, 2, 'Feeders', 'piter', '5e732300d991a.png', 1, 1, '2020-03-19 01:45:04', '2020-03-19 01:45:04'),
(17, 2, 'Baby Fooding', 'bacchader khawar', '5e732321bfe60.png', 1, 1, '2020-03-19 01:45:37', '2020-03-19 01:45:37'),
(18, 2, 'Bath & SkinCare', 'Baby Skin Care', '5e73269c251d7.png', 1, 1, '2020-03-19 02:00:28', '2020-03-19 02:00:28'),
(19, 2, 'Baby Accessories', 'hola hainer jinish', '5e7326db63877.png', 1, 1, '2020-03-19 02:01:31', '2020-03-19 02:01:31'),
(20, 3, 'Dry Fish', 'shutki', '5eb9150f0839e.png', 1, 1, '2020-05-11 03:04:15', '2020-05-11 03:04:15'),
(21, 4, 'Kitten Food', 'Bilair Khana', '5eb9181c7ca50.png', 1, 1, '2020-05-11 03:17:17', '2020-05-11 03:17:17'),
(22, 5, 'Dairy', 'Dugdo', '5eb91eeeb897f.png', 1, 1, '2020-05-11 03:46:22', '2020-05-11 03:46:22'),
(23, 8, 'Cooking Oil', 'Rannar Tel', '5eb920a480c25.png', 1, 1, '2020-05-11 03:53:40', '2020-05-11 03:53:40'),
(24, 8, 'Masala', 'Masala', '5eb920c2c80ce.png', 1, 1, '2020-05-11 03:54:11', '2020-05-11 03:54:11'),
(25, 8, 'Flour & Baking', 'flour', '5eb920e3c9cca.png', 1, 1, '2020-05-11 03:54:43', '2020-05-11 03:54:43'),
(26, 7, 'Chickhen & Birds', 'murgi and pakhi', '5eb93af21b4a0.png', 1, 1, '2020-05-11 05:45:54', '2020-05-11 05:45:54'),
(27, 7, 'Meat', 'gosto', '5eb93b0eee91b.png', 1, 1, '2020-05-11 05:46:23', '2020-05-11 05:46:23');

-- --------------------------------------------------------

--
-- Table structure for table `sub_category_brands`
--

CREATE TABLE `sub_category_brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `sub_sub_category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_category_brands`
--

INSERT INTO `sub_category_brands` (`id`, `sub_sub_category_id`, `brand_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 10, 1, '2020-05-19 06:26:32', '2020-05-19 06:26:32'),
(2, 2, 2, 1, '2020-05-19 06:26:32', '2020-05-19 06:26:32'),
(3, 2, 12, 1, '2020-05-19 06:26:32', '2020-05-19 06:26:32'),
(4, 3, 10, 1, '2020-05-19 09:05:12', '2020-05-19 09:05:12'),
(5, 3, 6, 1, '2020-05-19 09:05:12', '2020-05-19 09:05:12'),
(6, 3, 12, 1, '2020-05-19 09:05:12', '2020-05-19 09:05:12'),
(13, 4, 8, 1, '2020-05-19 10:25:00', '2020-05-19 10:25:00'),
(14, 4, 2, 1, '2020-05-19 10:25:00', '2020-05-19 10:25:00'),
(15, 4, 3, 1, '2020-05-19 10:25:00', '2020-05-19 10:25:00'),
(20, 5, 10, 1, '2020-06-01 10:31:35', '2020-06-01 10:31:35'),
(21, 5, 2, 1, '2020-06-01 10:31:35', '2020-06-01 10:31:35'),
(22, 5, 3, 1, '2020-06-01 10:31:35', '2020-06-01 10:31:35');

-- --------------------------------------------------------

--
-- Table structure for table `sub_sub_categories`
--

CREATE TABLE `sub_sub_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `sub_sub_category_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_sub_category_native_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_sub_categories`
--

INSERT INTO `sub_sub_categories` (`id`, `category_id`, `sub_category_id`, `sub_sub_category_name`, `sub_sub_category_native_name`, `icon`, `status`, `created_at`, `updated_at`) VALUES
(2, 2, 19, 'Birthday Item', 'birthday  item', '5ec3d07842167.jpeg', 1, '2020-05-19 06:26:32', '2020-05-19 06:26:32'),
(3, 6, 9, 'Native Fruits', 'Deshi fol', '5ec3f5a48579d.jpeg', 1, '2020-05-19 09:05:11', '2020-05-19 09:05:11'),
(4, 7, 26, 'Chikhen', 'murgi', '5ec3f5d453e02.jpeg', 1, '2020-05-19 09:05:56', '2020-05-19 09:05:56'),
(5, 6, 9, 'Foreign Fuit', 'Bideshi fols', '5ec4087cc29fc.jpeg', 1, '2020-05-19 09:06:54', '2020-05-19 10:25:34'),
(6, 7, 26, 'Duck', 'hash', '5ec3f97ce0833.jpeg', 1, '2020-05-19 09:21:33', '2020-05-19 09:21:33');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'default_avatar.png',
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

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `location_id`, `address`, `avatar`, `email_verified_at`, `password`, `points`, `status`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Mokhlesur Rahman', 'mokhles@gmail.com', '018934394216', NULL, 'laskerhat feni', 'Mokhlesur-Rahman_5e8a3760607f7.jpeg', '2020-03-04 12:29:52', '$2y$10$bAwh75icMHBMlOCZGhPPt.wk2OdZcuapR.DCnCafMJDdZdXCqZ62K', 20, 1, NULL, '2020-04-18 02:21:53', '2020-05-02 14:12:42'),
(2, 'Customer', 'customer@exp.com', '04943434334', 3, '219 muktobangla complex , Dhaka-1205', 'Customer_5eba4928a99b3.jpeg', NULL, '$2y$10$tuyWBV7iTTwCA1UTU7x9heX7jIo9ncz0DFLBI/Ejy1iLxW2e2WHzK', 0, 1, 'l1qGZdM5hQftOqZY7p7WFzITCecyV6aMd2NblCdxa8dFCbWdKP8Hi46deVLz', '2020-04-20 02:21:51', '2020-07-06 02:19:05'),
(3, 'shakhawat hossain', 'shakhawat@gmail.com', NULL, NULL, 'Lorem ispum dolor suit imor simply text', '', NULL, '$2y$10$YlYPBazbWlQOHPHaD8IB2ux3BxQ2l63xFGRo9srRHvrURocDkTpV6', 0, 1, 'Iqj959LsIVDcfziQBVVbfdrwPfh8pi5UftMTzv0W45FYV80FKzupklqrlZfM', '2020-04-24 18:00:00', '2020-03-31 11:59:52'),
(4, 'sibly Rahman', 'sibly@mail.com', '01333000449', NULL, 'Kalabagan', 'sibly-Rahman_5e8a3202a35a3.jpeg', NULL, '$2y$10$GXtMpsGUHvWhjQDjVRU1XOr2u0apH08nI4aE19THLh//wj5y7jFyu', 0, 1, NULL, '2020-04-20 18:00:00', '2020-04-05 13:31:15'),
(8, 'alen', 'alen@mail.com', '88345643565', NULL, 'Khilgaon, Dhaka', 'avatar.png', NULL, '$2y$10$gk9vnifvkuKlSnPE1pmfxOX3Dqw/7f./Z3CyfFEl0yLLpOTOUvEzO', 0, 1, NULL, '2020-05-01 07:21:54', '2020-05-01 07:24:21'),
(9, 'new comer', 'comer@exp.com', NULL, NULL, NULL, 'avatar.png', NULL, '$2y$10$ZgUEdxd/Cvzxv9NRPGYzxei.k/J54CCnvusSrDWkR0HrC1d1blp2i', 0, 1, NULL, '2020-06-06 10:25:59', '2020-06-06 10:25:59'),
(11, 'tanvir shaka', 'arifuzzaman@mail.com', '+4564356588', 1, 'Kaliakoir,Dhaka', 'tanvir-shaka_5edbc6b3181a0.jpeg', NULL, '$2y$10$9HIBNV6Cl6z39zoy3hWNN.Q//UCyq7mO6S8erZT5goFr87W2Icv7a', 0, 1, NULL, '2020-06-06 10:37:59', '2020-06-06 10:39:17'),
(18, 'Kdz Pink', 'pinklips6128@gmail.com', '+0935685433', 3, 'Lokkhandi', NULL, NULL, '$2y$10$9HIBNV6Cl6z39zoy3hWNN.Q//UCyq7mO6S8erZT5goFr87W2Icv7a', 0, 1, NULL, '2020-06-06 23:02:38', '2020-06-11 02:25:04'),
(19, 'haad', 'had@gmail.com', '774565745', NULL, NULL, 'default_avatar.png', NULL, '$2y$10$4WpieQ32zsBe.eRege6Nh.vHPzdZEonXL89i8J8GJJ6iTHW4PC9.W', 0, 1, NULL, '2020-06-25 23:50:20', '2020-06-25 23:50:20');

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
-- Indexes for table `mobile_otp`
--
ALTER TABLE `mobile_otp`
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
-- Indexes for table `shipping_areas`
--
ALTER TABLE `shipping_areas`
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
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_creadentials`
--
ALTER TABLE `social_creadentials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stockhistories`
--
ALTER TABLE `stockhistories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscribers_email_unique` (`email`);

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
-- Indexes for table `sub_sub_categories`
--
ALTER TABLE `sub_sub_categories`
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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `campaigns`
--
ALTER TABLE `campaigns`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `messengers`
--
ALTER TABLE `messengers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `mobile_otp`
--
ALTER TABLE `mobile_otp`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=449;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `product_keywords`
--
ALTER TABLE `product_keywords`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=306;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `seo_keywords`
--
ALTER TABLE `seo_keywords`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `seo_settings`
--
ALTER TABLE `seo_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `shipping_areas`
--
ALTER TABLE `shipping_areas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `shipping_costs`
--
ALTER TABLE `shipping_costs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shop_settings`
--
ALTER TABLE `shop_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `social_creadentials`
--
ALTER TABLE `social_creadentials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stockhistories`
--
ALTER TABLE `stockhistories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `sub_category_brands`
--
ALTER TABLE `sub_category_brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `sub_sub_categories`
--
ALTER TABLE `sub_sub_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
