-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 31, 2025 at 02:32 PM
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
-- Database: `bot`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add inventory', 7, 'add_inventory'),
(26, 'Can change inventory', 7, 'change_inventory'),
(27, 'Can delete inventory', 7, 'delete_inventory'),
(28, 'Can view inventory', 7, 'view_inventory'),
(29, 'Can add budget', 8, 'add_budget'),
(30, 'Can change budget', 8, 'change_budget'),
(31, 'Can delete budget', 8, 'delete_budget'),
(32, 'Can view budget', 8, 'view_budget'),
(33, 'Can add expense_category', 9, 'add_expense_category'),
(34, 'Can change expense_category', 9, 'change_expense_category'),
(35, 'Can delete expense_category', 9, 'delete_expense_category'),
(36, 'Can view expense_category', 9, 'view_expense_category'),
(37, 'Can add manufactured_products', 10, 'add_manufactured_products'),
(38, 'Can change manufactured_products', 10, 'change_manufactured_products'),
(39, 'Can delete manufactured_products', 10, 'delete_manufactured_products'),
(40, 'Can view manufactured_products', 10, 'view_manufactured_products'),
(41, 'Can add our_product', 11, 'add_our_product'),
(42, 'Can change our_product', 11, 'change_our_product'),
(43, 'Can delete our_product', 11, 'delete_our_product'),
(44, 'Can view our_product', 11, 'view_our_product'),
(45, 'Can add product_variant', 12, 'add_product_variant'),
(46, 'Can change product_variant', 12, 'change_product_variant'),
(47, 'Can delete product_variant', 12, 'delete_product_variant'),
(48, 'Can view product_variant', 12, 'view_product_variant'),
(49, 'Can add user_stock_record', 13, 'add_user_stock_record'),
(50, 'Can change user_stock_record', 13, 'change_user_stock_record'),
(51, 'Can delete user_stock_record', 13, 'delete_user_stock_record'),
(52, 'Can view user_stock_record', 13, 'view_user_stock_record'),
(53, 'Can add users', 14, 'add_users'),
(54, 'Can change users', 14, 'change_users'),
(55, 'Can delete users', 14, 'delete_users'),
(56, 'Can view users', 14, 'view_users'),
(57, 'Can add stock', 15, 'add_stock'),
(58, 'Can change stock', 15, 'change_stock'),
(59, 'Can delete stock', 15, 'delete_stock'),
(60, 'Can view stock', 15, 'view_stock'),
(61, 'Can add sales', 16, 'add_sales'),
(62, 'Can change sales', 16, 'change_sales'),
(63, 'Can delete sales', 16, 'delete_sales'),
(64, 'Can view sales', 16, 'view_sales'),
(65, 'Can add packing', 17, 'add_packing'),
(66, 'Can change packing', 17, 'change_packing'),
(67, 'Can delete packing', 17, 'delete_packing'),
(68, 'Can view packing', 17, 'view_packing'),
(69, 'Can add expense', 18, 'add_expense'),
(70, 'Can change expense', 18, 'change_expense'),
(71, 'Can delete expense', 18, 'delete_expense'),
(72, 'Can view expense', 18, 'view_expense'),
(73, 'Can add credit_payment', 19, 'add_credit_payment'),
(74, 'Can change credit_payment', 19, 'change_credit_payment'),
(75, 'Can delete credit_payment', 19, 'delete_credit_payment'),
(76, 'Can view credit_payment', 19, 'view_credit_payment'),
(77, 'Can add cashier_report', 20, 'add_cashier_report'),
(78, 'Can change cashier_report', 20, 'change_cashier_report'),
(79, 'Can delete cashier_report', 20, 'delete_cashier_report'),
(80, 'Can view cashier_report', 20, 'view_cashier_report'),
(81, 'Can add allocation', 21, 'add_allocation'),
(82, 'Can change allocation', 21, 'change_allocation'),
(83, 'Can delete allocation', 21, 'delete_allocation'),
(84, 'Can view allocation', 21, 'view_allocation');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_allocation`
--

CREATE TABLE `chatbot_allocation` (
  `id` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_size` double NOT NULL,
  `units` varchar(300) NOT NULL,
  `cost` decimal(60,2) NOT NULL,
  `total_cost` decimal(60,2) NOT NULL,
  `pack_id_id` varchar(255) NOT NULL,
  `user_id_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_allocation`
--

INSERT INTO `chatbot_allocation` (`id`, `date`, `quantity`, `unit_size`, `units`, `cost`, `total_cost`, `pack_id_id`, `user_id_id`) VALUES
(1, '2024-01-15', 10, 750, 'ml', 5.00, 50.00, 'pack1', 'user1'),
(2, '2024-01-16', 5, 2000, 'ml', 8.00, 40.00, 'pack2', 'user2'),
(3, '2024-01-17', 20, 300, 'ml', 2.50, 50.00, 'pack3', 'user3'),
(4, '2024-01-18', 10, 1000, 'ml', 7.00, 70.00, 'pack4', 'user4'),
(5, '2024-01-19', 15, 750, 'ml', 4.50, 67.50, 'pack5', 'user5');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_budget`
--

CREATE TABLE `chatbot_budget` (
  `id` bigint(20) NOT NULL,
  `budget_id` varchar(255) NOT NULL,
  `month` varchar(20) NOT NULL,
  `amount` decimal(60,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_budget`
--

INSERT INTO `chatbot_budget` (`id`, `budget_id`, `month`, `amount`) VALUES
(1, 'budget1', 'January ', 2000.00),
(2, 'budget2', 'February 2024', 2500.00),
(3, 'budget3', 'March 2024', 3000.00),
(4, 'budget4', 'April 2024', 3500.00),
(5, 'budget5', 'May 2024', 4000.00),
(6, 'budget1', 'January 2024', 2000.00),
(7, 'budget2', 'February 2024', 2500.00),
(8, 'budget3', 'March 2024', 3000.00),
(9, 'budget4', 'April 2024', 3500.00),
(10, 'budget5', 'May 2024', 4000.00),
(13, 'budget13', 'January 2025', 5600.00),
(14, 'budget14', 'February 2025', 5800.00),
(15, 'budget15', 'March 2025', 6000.00),
(16, 'budget16', 'April 2025', 6200.00),
(17, 'budget17', 'May 2025', 6400.00),
(18, 'budget18', 'June 2025', 6600.00),
(19, 'budget19', 'July 2025', 6800.00),
(20, 'budget20', 'August 2025', 7000.00),
(21, 'budget21', 'September 2025', 7200.00),
(22, 'budget22', 'October 2025', 7400.00);

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_cashier_report`
--

CREATE TABLE `chatbot_cashier_report` (
  `id` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `description` longtext NOT NULL,
  `type` varchar(255) NOT NULL,
  `amount` decimal(65,2) NOT NULL,
  `source_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_cashier_report`
--

INSERT INTO `chatbot_cashier_report` (`id`, `date`, `description`, `type`, `amount`, `source_id`) VALUES
(1, '2024-02-01', 'Cash received from customer', 'RECEIVE', 100.00, 'user1'),
(2, '2024-02-02', 'Cash released for expenses', 'RELEASE', 50.00, 'user2'),
(3, '2024-02-03', 'Received payment', 'RECEIVE', 80.00, 'user3'),
(4, '2024-02-04', 'Cash paid out', 'RELEASE', 30.00, 'user4'),
(5, '2024-02-05', 'Customer payment', 'RECEIVE', 120.00, 'user5'),
(6, '2025-01-05', 'Cash received from customer', 'RECEIVE', 130.00, 'user1'),
(7, '2025-01-10', 'Cash released for expenses', 'RELEASE', 60.00, 'user2'),
(8, '2025-01-15', 'Received payment', 'RECEIVE', 140.00, 'user3'),
(9, '2025-01-20', 'Cash paid out', 'RELEASE', 70.00, 'user4'),
(10, '2025-01-25', 'Customer payment', 'RECEIVE', 150.00, 'user5'),
(11, '2025-02-05', 'Cash received from customer', 'RECEIVE', 160.00, 'user1'),
(12, '2025-02-10', 'Cash released for expenses', 'RELEASE', 80.00, 'user2'),
(13, '2025-02-15', 'Received payment', 'RECEIVE', 170.00, 'user3'),
(14, '2025-02-20', 'Cash paid out', 'RELEASE', 90.00, 'user4'),
(15, '2025-02-25', 'Customer payment', 'RECEIVE', 180.00, 'user5'),
(16, '2025-03-05', 'Cash received from customer', 'RECEIVE', 190.00, 'user1'),
(17, '2025-03-10', 'Cash released for expenses', 'RELEASE', 100.00, 'user2'),
(18, '2025-03-15', 'Received payment', 'RECEIVE', 200.00, 'user3'),
(19, '2025-03-20', 'Cash paid out', 'RELEASE', 110.00, 'user4'),
(20, '2025-03-25', 'Customer payment', 'RECEIVE', 210.00, 'user5'),
(21, '2025-04-05', 'Cash received from customer', 'RECEIVE', 220.00, 'user1'),
(22, '2025-04-10', 'Cash released for expenses', 'RELEASE', 120.00, 'user2'),
(23, '2025-04-15', 'Received payment', 'RECEIVE', 230.00, 'user3'),
(24, '2025-04-20', 'Cash paid out', 'RELEASE', 130.00, 'user4'),
(25, '2025-04-25', 'Customer payment', 'RECEIVE', 240.00, 'user5'),
(26, '2025-05-05', 'Cash received from customer', 'RECEIVE', 250.00, 'user1'),
(27, '2025-05-10', 'Cash released for expenses', 'RELEASE', 140.00, 'user2'),
(28, '2025-05-15', 'Received payment', 'RECEIVE', 260.00, 'user3'),
(29, '2025-05-20', 'Cash paid out', 'RELEASE', 150.00, 'user4'),
(30, '2025-05-25', 'Customer payment', 'RECEIVE', 270.00, 'user5'),
(31, '2025-06-05', 'Cash received from customer', 'RECEIVE', 280.00, 'user1'),
(32, '2025-06-10', 'Cash released for expenses', 'RELEASE', 160.00, 'user2'),
(33, '2025-06-15', 'Received payment', 'RECEIVE', 290.00, 'user3'),
(34, '2025-06-20', 'Cash paid out', 'RELEASE', 170.00, 'user4'),
(35, '2025-06-25', 'Customer payment', 'RECEIVE', 300.00, 'user5'),
(36, '2025-07-05', 'Cash received from customer', 'RECEIVE', 310.00, 'user1'),
(37, '2025-07-10', 'Cash released for expenses', 'RELEASE', 180.00, 'user2'),
(38, '2025-07-15', 'Received payment', 'RECEIVE', 320.00, 'user3'),
(39, '2025-07-20', 'Cash paid out', 'RELEASE', 190.00, 'user4'),
(40, '2025-07-25', 'Customer payment', 'RECEIVE', 330.00, 'user5'),
(41, '2025-08-05', 'Cash received from customer', 'RECEIVE', 340.00, 'user1'),
(42, '2025-08-10', 'Cash released for expenses', 'RELEASE', 200.00, 'user2'),
(43, '2025-08-15', 'Received payment', 'RECEIVE', 350.00, 'user3'),
(44, '2025-08-20', 'Cash paid out', 'RELEASE', 210.00, 'user4'),
(45, '2025-08-25', 'Customer payment', 'RECEIVE', 360.00, 'user5'),
(46, '2025-09-05', 'Cash received from customer', 'RECEIVE', 370.00, 'user1'),
(47, '2025-09-10', 'Cash released for expenses', 'RELEASE', 220.00, 'user2'),
(48, '2025-09-15', 'Received payment', 'RECEIVE', 380.00, 'user3'),
(49, '2025-09-20', 'Cash paid out', 'RELEASE', 230.00, 'user4'),
(50, '2025-09-25', 'Customer payment', 'RECEIVE', 390.00, 'user5'),
(51, '2025-10-05', 'Cash received from customer', 'RECEIVE', 400.00, 'user1'),
(52, '2025-10-10', 'Cash released for expenses', 'RELEASE', 240.00, 'user2'),
(53, '2025-10-15', 'Received payment', 'RECEIVE', 410.00, 'user3'),
(54, '2025-10-20', 'Cash paid out', 'RELEASE', 250.00, 'user4'),
(55, '2025-10-25', 'Customer payment', 'RECEIVE', 420.00, 'user5');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_credit_payment`
--

CREATE TABLE `chatbot_credit_payment` (
  `id` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `amount` decimal(60,2) NOT NULL,
  `user_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_credit_payment`
--

INSERT INTO `chatbot_credit_payment` (`id`, `date`, `amount`, `user_id`) VALUES
(1, '2024-01-25', 100.00, 'user1'),
(2, '2024-01-26', 200.00, 'user2'),
(3, '2024-01-27', 150.00, 'user3'),
(4, '2024-01-28', 180.00, 'user4'),
(5, '2024-01-29', 220.00, 'user5'),
(6, '2025-01-05', 120.00, 'user1'),
(7, '2025-01-12', 250.00, 'user2'),
(8, '2025-01-18', 170.00, 'user3'),
(9, '2025-01-22', 200.00, 'user4'),
(10, '2025-01-28', 230.00, 'user5'),
(11, '2025-02-03', 130.00, 'user1'),
(12, '2025-02-10', 260.00, 'user2'),
(13, '2025-02-15', 180.00, 'user3'),
(14, '2025-02-20', 210.00, 'user4'),
(15, '2025-02-27', 240.00, 'user5'),
(16, '2025-03-04', 140.00, 'user1'),
(17, '2025-03-11', 270.00, 'user2'),
(18, '2025-03-16', 190.00, 'user3'),
(19, '2025-03-21', 220.00, 'user4'),
(20, '2025-03-28', 250.00, 'user5'),
(21, '2025-04-02', 150.00, 'user1'),
(22, '2025-04-09', 280.00, 'user2'),
(23, '2025-04-14', 200.00, 'user3'),
(24, '2025-04-20', 230.00, 'user4'),
(25, '2025-04-27', 260.00, 'user5'),
(26, '2025-05-03', 160.00, 'user1'),
(27, '2025-05-10', 290.00, 'user2'),
(28, '2025-05-15', 210.00, 'user3'),
(29, '2025-05-21', 240.00, 'user4'),
(30, '2025-05-28', 270.00, 'user5'),
(31, '2025-06-04', 170.00, 'user1'),
(32, '2025-06-11', 300.00, 'user2'),
(33, '2025-06-16', 220.00, 'user3'),
(34, '2025-06-22', 250.00, 'user4'),
(35, '2025-06-29', 280.00, 'user5'),
(36, '2025-07-03', 180.00, 'user1'),
(37, '2025-07-10', 310.00, 'user2'),
(38, '2025-07-15', 230.00, 'user3'),
(39, '2025-07-21', 260.00, 'user4'),
(40, '2025-07-28', 290.00, 'user5'),
(41, '2025-08-05', 190.00, 'user1'),
(42, '2025-08-12', 320.00, 'user2'),
(43, '2025-08-17', 240.00, 'user3'),
(44, '2025-08-22', 270.00, 'user4'),
(45, '2025-08-29', 300.00, 'user5'),
(46, '2025-09-03', 200.00, 'user1'),
(47, '2025-09-10', 330.00, 'user2'),
(48, '2025-09-15', 250.00, 'user3'),
(49, '2025-09-21', 280.00, 'user4'),
(50, '2025-09-28', 310.00, 'user5'),
(51, '2025-10-04', 210.00, 'user1'),
(52, '2025-10-11', 340.00, 'user2'),
(53, '2025-10-16', 260.00, 'user3'),
(54, '2025-10-22', 290.00, 'user4'),
(55, '2025-10-29', 320.00, 'user5');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_expense`
--

CREATE TABLE `chatbot_expense` (
  `id` bigint(20) NOT NULL,
  `expense_id` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `description` longtext NOT NULL,
  `amount` decimal(60,2) NOT NULL,
  `budget_id` bigint(20) NOT NULL,
  `category_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_expense`
--

INSERT INTO `chatbot_expense` (`id`, `expense_id`, `date`, `description`, `amount`, `budget_id`, `category_id`) VALUES
(11, 'exp1', '2024-01-20', 'Purchased raw materials', 500.00, 1, 1),
(12, 'exp2', '2024-01-21', 'Worker wages', 300.00, 1, 2),
(13, 'exp3', '2024-01-22', 'Transport costs', 150.00, 1, 3),
(14, 'exp4', '2024-01-23', 'Electricity bill', 100.00, 1, 4),
(15, 'exp5', '2024-01-24', 'Misc expenses', 50.00, 1, 5),
(16, 'exp1', '2024-01-20', 'Purchased raw materials', 500.00, 1, 1),
(17, 'exp2', '2024-01-21', 'Worker wages', 300.00, 1, 2),
(18, 'exp3', '2024-01-22', 'Transport costs', 150.00, 1, 3),
(19, 'exp4', '2024-01-23', 'Electricity bill', 100.00, 1, 4),
(20, 'exp5', '2024-01-24', 'Misc expenses', 50.00, 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_expense_category`
--

CREATE TABLE `chatbot_expense_category` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_expense_category`
--

INSERT INTO `chatbot_expense_category` (`id`, `name`) VALUES
(1, 'Raw Materials'),
(2, 'Labor'),
(3, 'Transport'),
(4, 'Utilities'),
(5, 'Miscellaneous');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_manufactured_products`
--

CREATE TABLE `chatbot_manufactured_products` (
  `m_id` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `quantity` int(11) NOT NULL,
  `description` longtext NOT NULL,
  `total` int(11) NOT NULL,
  `product_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_manufactured_products`
--

INSERT INTO `chatbot_manufactured_products` (`m_id`, `date`, `quantity`, `description`, `total`, `product_id`) VALUES
('mp1', '2024-01-01', 1000, 'Initial batch of Pinegel', 1000, 'prod1'),
('mp10', '2025-01-18', 1750, 'January Tile cleaner batch', 1750, 'prod5'),
('mp11', '2025-02-05', 1150, 'February Pinegel batch', 1150, 'prod1'),
('mp12', '2025-02-06', 2050, 'February Dishwash batch', 2050, 'prod2'),
('mp13', '2025-02-07', 1450, 'February Decreaser batch', 1450, 'prod3'),
('mp14', '2025-02-08', 1220, 'February Foambath batch', 1220, 'prod4'),
('mp15', '2025-02-09', 1800, 'February Tile cleaner batch', 1800, 'prod5'),
('mp16', '2025-03-10', 1300, 'March Pinegel batch', 1300, 'prod1'),
('mp17', '2025-03-12', 2150, 'March Dishwash batch', 2150, 'prod2'),
('mp18', '2025-03-14', 1500, 'March Decreaser batch', 1500, 'prod3'),
('mp19', '2025-03-16', 1280, 'March Foambath batch', 1280, 'prod4'),
('mp2', '2024-01-02', 2000, 'Dishwash production', 2000, 'prod2'),
('mp20', '2025-03-18', 1900, 'March Tile cleaner batch', 1900, 'prod5'),
('mp21', '2025-04-05', 1250, 'April Pinegel batch', 1250, 'prod1'),
('mp22', '2025-04-06', 2200, 'April Dishwash batch', 2200, 'prod2'),
('mp23', '2025-04-07', 1600, 'April Decreaser batch', 1600, 'prod3'),
('mp24', '2025-04-08', 1300, 'April Foambath batch', 1300, 'prod4'),
('mp25', '2025-04-09', 1850, 'April Tile cleaner batch', 1850, 'prod5'),
('mp26', '2025-05-03', 1400, 'May Pinegel batch', 1400, 'prod1'),
('mp27', '2025-05-05', 2300, 'May Dishwash batch', 2300, 'prod2'),
('mp28', '2025-05-07', 1700, 'May Decreaser batch', 1700, 'prod3'),
('mp29', '2025-05-09', 1350, 'May Foambath batch', 1350, 'prod4'),
('mp3', '2024-01-03', 1500, 'Decreaser batch', 1500, 'prod3'),
('mp30', '2025-05-11', 1950, 'May Tile cleaner batch', 1950, 'prod5'),
('mp31', '2025-06-10', 1500, 'June Pinegel batch', 1500, 'prod1'),
('mp32', '2025-06-12', 2400, 'June Dishwash batch', 2400, 'prod2'),
('mp33', '2025-06-14', 1650, 'June Decreaser batch', 1650, 'prod3'),
('mp34', '2025-06-16', 1400, 'June Foambath batch', 1400, 'prod4'),
('mp35', '2025-06-18', 2000, 'June Tile cleaner batch', 2000, 'prod5'),
('mp36', '2025-07-05', 1550, 'July Pinegel batch', 1550, 'prod1'),
('mp37', '2025-07-06', 2450, 'July Dishwash batch', 2450, 'prod2'),
('mp38', '2025-07-07', 1750, 'July Decreaser batch', 1750, 'prod3'),
('mp39', '2025-07-08', 1420, 'July Foambath batch', 1420, 'prod4'),
('mp4', '2024-01-04', 1200, 'Foambath batch', 1200, 'prod4'),
('mp40', '2025-07-09', 2100, 'July Tile cleaner batch', 2100, 'prod5'),
('mp41', '2025-08-02', 1600, 'August Pinegel batch', 1600, 'prod1'),
('mp42', '2025-08-03', 2500, 'August Dishwash batch', 2500, 'prod2'),
('mp43', '2025-08-04', 1800, 'August Decreaser batch', 1800, 'prod3'),
('mp44', '2025-08-05', 1450, 'August Foambath batch', 1450, 'prod4'),
('mp45', '2025-08-06', 2200, 'August Tile cleaner batch', 2200, 'prod5'),
('mp46', '2025-09-10', 1650, 'September Pinegel batch', 1650, 'prod1'),
('mp47', '2025-09-11', 2600, 'September Dishwash batch', 2600, 'prod2'),
('mp48', '2025-09-12', 1850, 'September Decreaser batch', 1850, 'prod3'),
('mp49', '2025-09-13', 1500, 'September Foambath batch', 1500, 'prod4'),
('mp5', '2024-01-05', 1800, 'Tile cleaner batch', 1800, 'prod5'),
('mp50', '2025-09-14', 2250, 'September Tile cleaner batch', 2250, 'prod5'),
('mp51', '2025-10-05', 1700, 'October Pinegel batch', 1700, 'prod1'),
('mp52', '2025-10-06', 2700, 'October Dishwash batch', 2700, 'prod2'),
('mp53', '2025-10-07', 1900, 'October Decreaser batch', 1900, 'prod3'),
('mp54', '2025-10-08', 1550, 'October Foambath batch', 1550, 'prod4'),
('mp55', '2025-10-09', 2300, 'October Tile cleaner batch', 2300, 'prod5'),
('mp6', '2025-01-10', 1100, 'January Pinegel batch', 1100, 'prod1'),
('mp7', '2025-01-12', 2100, 'January Dishwash batch', 2100, 'prod2'),
('mp8', '2025-01-14', 1400, 'January Decreaser batch', 1400, 'prod3'),
('mp9', '2025-01-16', 1250, 'January Foambath batch', 1250, 'prod4');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_our_product`
--

CREATE TABLE `chatbot_our_product` (
  `product_id` varchar(200) NOT NULL,
  `product_name` varchar(1000) NOT NULL,
  `units` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_our_product`
--

INSERT INTO `chatbot_our_product` (`product_id`, `product_name`, `units`) VALUES
('prod1', 'Pinegel', 'L'),
('prod2', 'Dishwash', 'L'),
('prod3', 'Decreaser', 'L'),
('prod4', 'Foambath', 'L'),
('prod5', 'Tile cleaner', 'L');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_packing`
--

CREATE TABLE `chatbot_packing` (
  `pack_id` varchar(255) NOT NULL,
  `quantity` double NOT NULL,
  `unit_size` double NOT NULL,
  `unit` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `product_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_packing`
--

INSERT INTO `chatbot_packing` (`pack_id`, `quantity`, `unit_size`, `unit`, `date`, `product_id`) VALUES
('pack1', 100, 750, 'ml', '2024-01-10', 'var1'),
('pack10', 160, 750, 'ml', '2025-01-10', 'var5'),
('pack11', 130, 750, 'ml', '2025-02-12', 'var1'),
('pack12', 55, 2000, 'ml', '2025-02-12', 'var2'),
('pack13', 230, 300, 'ml', '2025-02-12', 'var3'),
('pack14', 115, 1000, 'ml', '2025-02-12', 'var4'),
('pack15', 155, 750, 'ml', '2025-02-12', 'var5'),
('pack16', 140, 750, 'ml', '2025-03-10', 'var1'),
('pack17', 70, 2000, 'ml', '2025-03-10', 'var2'),
('pack18', 240, 300, 'ml', '2025-03-10', 'var3'),
('pack19', 120, 1000, 'ml', '2025-03-10', 'var4'),
('pack2', 50, 2000, 'ml', '2024-01-10', 'var2'),
('pack20', 165, 750, 'ml', '2025-03-10', 'var5'),
('pack21', 135, 750, 'ml', '2025-04-08', 'var1'),
('pack22', 65, 2000, 'ml', '2025-04-08', 'var2'),
('pack23', 250, 300, 'ml', '2025-04-08', 'var3'),
('pack24', 125, 1000, 'ml', '2025-04-08', 'var4'),
('pack25', 170, 750, 'ml', '2025-04-08', 'var5'),
('pack26', 145, 750, 'ml', '2025-05-09', 'var1'),
('pack27', 68, 2000, 'ml', '2025-05-09', 'var2'),
('pack28', 255, 300, 'ml', '2025-05-09', 'var3'),
('pack29', 130, 1000, 'ml', '2025-05-09', 'var4'),
('pack3', 200, 300, 'ml', '2024-01-10', 'var3'),
('pack30', 175, 750, 'ml', '2025-05-09', 'var5'),
('pack31', 150, 750, 'ml', '2025-06-10', 'var1'),
('pack32', 72, 2000, 'ml', '2025-06-10', 'var2'),
('pack33', 260, 300, 'ml', '2025-06-10', 'var3'),
('pack34', 135, 1000, 'ml', '2025-06-10', 'var4'),
('pack35', 180, 750, 'ml', '2025-06-10', 'var5'),
('pack36', 155, 750, 'ml', '2025-07-08', 'var1'),
('pack37', 75, 2000, 'ml', '2025-07-08', 'var2'),
('pack38', 265, 300, 'ml', '2025-07-08', 'var3'),
('pack39', 140, 1000, 'ml', '2025-07-08', 'var4'),
('pack4', 100, 1000, 'ml', '2024-01-10', 'var4'),
('pack40', 185, 750, 'ml', '2025-07-08', 'var5'),
('pack41', 160, 750, 'ml', '2025-08-06', 'var1'),
('pack42', 78, 2000, 'ml', '2025-08-06', 'var2'),
('pack43', 270, 300, 'ml', '2025-08-06', 'var3'),
('pack44', 145, 1000, 'ml', '2025-08-06', 'var4'),
('pack45', 190, 750, 'ml', '2025-08-06', 'var5'),
('pack46', 165, 750, 'ml', '2025-09-05', 'var1'),
('pack47', 80, 2000, 'ml', '2025-09-05', 'var2'),
('pack48', 275, 300, 'ml', '2025-09-05', 'var3'),
('pack49', 150, 1000, 'ml', '2025-09-05', 'var4'),
('pack5', 150, 750, 'ml', '2024-01-10', 'var5'),
('pack50', 195, 750, 'ml', '2025-09-05', 'var5'),
('pack51', 170, 750, 'ml', '2025-10-10', 'var1'),
('pack52', 85, 2000, 'ml', '2025-10-10', 'var2'),
('pack53', 280, 300, 'ml', '2025-10-10', 'var3'),
('pack54', 155, 1000, 'ml', '2025-10-10', 'var4'),
('pack55', 200, 750, 'ml', '2025-10-10', 'var5'),
('pack6', 120, 750, 'ml', '2025-01-10', 'var1'),
('pack7', 60, 2000, 'ml', '2025-01-10', 'var2'),
('pack8', 220, 300, 'ml', '2025-01-10', 'var3'),
('pack9', 110, 1000, 'ml', '2025-01-10', 'var4');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_product_variant`
--

CREATE TABLE `chatbot_product_variant` (
  `product_var_id` varchar(200) NOT NULL,
  `unit_size` double NOT NULL,
  `unit` varchar(10) NOT NULL,
  `product_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_product_variant`
--

INSERT INTO `chatbot_product_variant` (`product_var_id`, `unit_size`, `unit`, `product_id`) VALUES
('var1', 750, 'ml', 'prod2'),
('var2', 2000, 'ml', 'prod2'),
('var3', 300, 'ml', 'prod1'),
('var4', 1000, 'ml', 'prod1'),
('var5', 750, 'ml', 'prod5'),
('var6', 5000, 'ml', 'prod3'),
('var7', 500, 'ml', 'prod3'),
('var8', 750, 'ml', 'prod4');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_sales`
--

CREATE TABLE `chatbot_sales` (
  `id` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `description` longtext NOT NULL,
  `quantity` int(11) NOT NULL,
  `cost` decimal(60,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  `total_cost` decimal(60,2) NOT NULL,
  `product_id` varchar(200) NOT NULL,
  `user_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_sales`
--

INSERT INTO `chatbot_sales` (`id`, `date`, `description`, `quantity`, `cost`, `status`, `total_cost`, `product_id`, `user_id`) VALUES
(1, '2024-02-01', 'Sold Pinegel 750ml', 5, 5.00, 'Completed', 25.00, 'var1', 'user1'),
(2, '2024-02-02', 'Sold Dishwash 2000ml', 3, 8.00, 'Completed', 24.00, 'var2', 'user2'),
(3, '2024-02-03', 'Sold Pinegel 300ml', 8, 2.50, 'Completed', 20.00, 'var3', 'user3'),
(4, '2024-02-04', 'Sold Pinegel 1000ml', 4, 7.00, 'Completed', 28.00, 'var4', 'user4'),
(5, '2025-10-04', 'Sold Tile cleaner 750ml', 6, 4.50, 'Completed', 27.00, 'var5', 'user5'),
(6, '2025-01-05', 'Sold Pinegel 750ml', 10, 5.00, 'Completed', 50.00, 'var1', 'user1'),
(7, '2025-01-07', 'Sold Dishwash 2000ml', 6, 8.00, 'Completed', 48.00, 'var2', 'user2'),
(8, '2025-01-09', 'Sold Pinegel 300ml', 12, 2.50, 'Completed', 30.00, 'var3', 'user3'),
(9, '2025-01-10', 'Sold Pinegel 1000ml', 7, 7.00, 'Completed', 49.00, 'var4', 'user4'),
(10, '2025-01-12', 'Sold Tile cleaner 750ml', 8, 4.50, 'Completed', 36.00, 'var5', 'user5'),
(11, '2025-02-03', 'Sold Pinegel 750ml', 9, 5.00, 'Completed', 45.00, 'var1', 'user1'),
(12, '2025-02-04', 'Sold Dishwash 2000ml', 5, 8.00, 'Completed', 40.00, 'var2', 'user2'),
(13, '2025-02-05', 'Sold Pinegel 300ml', 15, 2.50, 'Completed', 37.50, 'var3', 'user3'),
(14, '2025-02-06', 'Sold Pinegel 1000ml', 6, 7.00, 'Completed', 42.00, 'var4', 'user4'),
(15, '2025-02-07', 'Sold Tile cleaner 750ml', 7, 4.50, 'Completed', 31.50, 'var5', 'user5'),
(16, '2025-03-04', 'Sold Pinegel 750ml', 11, 5.00, 'Completed', 55.00, 'var1', 'user1'),
(17, '2025-03-06', 'Sold Dishwash 2000ml', 7, 8.00, 'Completed', 56.00, 'var2', 'user2'),
(18, '2025-03-07', 'Sold Pinegel 300ml', 14, 2.50, 'Completed', 35.00, 'var3', 'user3'),
(19, '2025-03-08', 'Sold Pinegel 1000ml', 5, 7.00, 'Completed', 35.00, 'var4', 'user4'),
(20, '2025-03-09', 'Sold Tile cleaner 750ml', 10, 4.50, 'Completed', 45.00, 'var5', 'user5'),
(21, '2025-04-02', 'Sold Pinegel 750ml', 8, 5.00, 'Completed', 40.00, 'var1', 'user1'),
(22, '2025-04-03', 'Sold Dishwash 2000ml', 9, 8.00, 'Completed', 72.00, 'var2', 'user2'),
(23, '2025-04-04', 'Sold Pinegel 300ml', 16, 2.50, 'Completed', 40.00, 'var3', 'user3'),
(24, '2025-04-05', 'Sold Pinegel 1000ml', 8, 7.00, 'Completed', 56.00, 'var4', 'user4'),
(25, '2025-04-06', 'Sold Tile cleaner 750ml', 9, 4.50, 'Completed', 40.50, 'var5', 'user5'),
(26, '2025-05-04', 'Sold Pinegel 750ml', 12, 5.00, 'Completed', 60.00, 'var1', 'user1'),
(27, '2025-05-05', 'Sold Dishwash 2000ml', 10, 8.00, 'Completed', 80.00, 'var2', 'user2'),
(28, '2025-05-06', 'Sold Pinegel 300ml', 18, 2.50, 'Completed', 45.00, 'var3', 'user3'),
(29, '2025-05-07', 'Sold Pinegel 1000ml', 9, 7.00, 'Completed', 63.00, 'var4', 'user4'),
(30, '2025-05-08', 'Sold Tile cleaner 750ml', 12, 4.50, 'Completed', 54.00, 'var5', 'user5'),
(31, '2025-06-02', 'Sold Pinegel 750ml', 10, 5.00, 'Completed', 50.00, 'var1', 'user1'),
(32, '2025-06-03', 'Sold Dishwash 2000ml', 8, 8.00, 'Completed', 64.00, 'var2', 'user2'),
(33, '2025-06-04', 'Sold Pinegel 300ml', 17, 2.50, 'Completed', 42.50, 'var3', 'user3'),
(34, '2025-06-05', 'Sold Pinegel 1000ml', 10, 7.00, 'Completed', 70.00, 'var4', 'user4'),
(35, '2025-06-06', 'Sold Tile cleaner 750ml', 13, 4.50, 'Completed', 58.50, 'var5', 'user5'),
(36, '2025-07-03', 'Sold Pinegel 750ml', 9, 5.00, 'Completed', 45.00, 'var1', 'user1'),
(37, '2025-07-04', 'Sold Dishwash 2000ml', 11, 8.00, 'Completed', 88.00, 'var2', 'user2'),
(38, '2025-07-05', 'Sold Pinegel 300ml', 20, 2.50, 'Completed', 50.00, 'var3', 'user3'),
(39, '2025-07-06', 'Sold Pinegel 1000ml', 8, 7.00, 'Completed', 56.00, 'var4', 'user4'),
(40, '2025-07-07', 'Sold Tile cleaner 750ml', 15, 4.50, 'Completed', 67.50, 'var5', 'user5'),
(41, '2025-08-02', 'Sold Pinegel 750ml', 14, 5.00, 'Completed', 70.00, 'var1', 'user1'),
(42, '2025-08-03', 'Sold Dishwash 2000ml', 12, 8.00, 'Completed', 96.00, 'var2', 'user2'),
(43, '2025-08-04', 'Sold Pinegel 300ml', 22, 2.50, 'Completed', 55.00, 'var3', 'user3'),
(44, '2025-08-05', 'Sold Pinegel 1000ml', 10, 7.00, 'Completed', 70.00, 'var4', 'user4'),
(45, '2025-08-06', 'Sold Tile cleaner 750ml', 16, 4.50, 'Completed', 72.00, 'var5', 'user5'),
(46, '2025-09-05', 'Sold Pinegel 750ml', 13, 5.00, 'Completed', 65.00, 'var1', 'user1'),
(47, '2025-09-06', 'Sold Dishwash 2000ml', 10, 8.00, 'Completed', 80.00, 'var2', 'user2'),
(48, '2025-09-07', 'Sold Pinegel 300ml', 19, 2.50, 'Completed', 47.50, 'var3', 'user3'),
(49, '2025-09-08', 'Sold Pinegel 1000ml', 11, 7.00, 'Completed', 77.00, 'var4', 'user4'),
(50, '2025-09-09', 'Sold Tile cleaner 750ml', 14, 4.50, 'Completed', 63.00, 'var5', 'user5'),
(51, '2025-10-05', 'Sold Pinegel 750ml', 15, 5.00, 'Completed', 75.00, 'var1', 'user1'),
(52, '2025-10-06', 'Sold Dishwash 2000ml', 13, 8.00, 'Completed', 104.00, 'var2', 'user2'),
(53, '2025-10-07', 'Sold Pinegel 300ml', 23, 2.50, 'Completed', 57.50, 'var3', 'user3'),
(54, '2025-10-08', 'Sold Pinegel 1000ml', 12, 7.00, 'Completed', 84.00, 'var4', 'user4'),
(55, '2025-10-09', 'Sold Tile cleaner 750ml', 17, 4.50, 'Completed', 76.50, 'var5', 'user5');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_stock`
--

CREATE TABLE `chatbot_stock` (
  `stock_id` varchar(200) NOT NULL,
  `col_allo_stat` varchar(30) NOT NULL,
  `quantity` int(11) NOT NULL,
  `product_id_id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_users`
--

CREATE TABLE `chatbot_users` (
  `user_id` varchar(200) NOT NULL,
  `full_name` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chatbot_users`
--

INSERT INTO `chatbot_users` (`user_id`, `full_name`) VALUES
('user1', 'John Doe'),
('user2', 'Jane Smith'),
('user3', 'Alice Johnson'),
('user4', 'Bob Williams'),
('user5', 'Emily Davis');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_user_stock_record`
--

CREATE TABLE `chatbot_user_stock_record` (
  `id` bigint(20) NOT NULL,
  `user` varchar(255) NOT NULL,
  `product` varchar(255) NOT NULL,
  `unit_size` double NOT NULL,
  `unit` varchar(255) NOT NULL,
  `allocated` double NOT NULL,
  `sold` double NOT NULL,
  `remaining` double NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(21, 'chatbot', 'allocation'),
(8, 'chatbot', 'budget'),
(20, 'chatbot', 'cashier_report'),
(19, 'chatbot', 'credit_payment'),
(18, 'chatbot', 'expense'),
(9, 'chatbot', 'expense_category'),
(7, 'chatbot', 'inventory'),
(10, 'chatbot', 'manufactured_products'),
(11, 'chatbot', 'our_product'),
(17, 'chatbot', 'packing'),
(12, 'chatbot', 'product_variant'),
(16, 'chatbot', 'sales'),
(15, 'chatbot', 'stock'),
(14, 'chatbot', 'users'),
(13, 'chatbot', 'user_stock_record'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-10-04 17:14:29.528259'),
(2, 'auth', '0001_initial', '2025-10-04 17:14:30.383557'),
(3, 'admin', '0001_initial', '2025-10-04 17:14:30.740221'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-10-04 17:14:30.769210'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-10-04 17:14:30.814962'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-10-04 17:14:30.946547'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-10-04 17:14:31.030162'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-10-04 17:14:31.050905'),
(9, 'auth', '0004_alter_user_username_opts', '2025-10-04 17:14:31.068085'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-10-04 17:14:31.134205'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-10-04 17:14:31.140129'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-10-04 17:14:31.161338'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-10-04 17:14:31.201869'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-10-04 17:14:31.239821'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-10-04 17:14:31.277220'),
(16, 'auth', '0011_update_proxy_permissions', '2025-10-04 17:14:31.314792'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-10-04 17:14:31.351110'),
(18, 'chatbot', '0001_initial', '2025-10-04 17:14:32.468236'),
(19, 'chatbot', '0002_remove_allocation_pack_id_remove_allocation_user_id_and_more', '2025-10-04 17:14:36.772383'),
(20, 'chatbot', '0003_initial', '2025-10-04 17:14:37.654803'),
(21, 'sessions', '0001_initial', '2025-10-04 17:14:37.697388');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `chatbot_allocation`
--
ALTER TABLE `chatbot_allocation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_allocation_pack_id_id_0e069afd_fk_chatbot_p` (`pack_id_id`),
  ADD KEY `chatbot_allocation_user_id_id_97c2cc4a_fk_chatbot_users_user_id` (`user_id_id`);

--
-- Indexes for table `chatbot_budget`
--
ALTER TABLE `chatbot_budget`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chatbot_cashier_report`
--
ALTER TABLE `chatbot_cashier_report`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_cashier_repo_source_id_86991c30_fk_chatbot_u` (`source_id`);

--
-- Indexes for table `chatbot_credit_payment`
--
ALTER TABLE `chatbot_credit_payment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_credit_payment_user_id_f07b83dc_fk_chatbot_users_user_id` (`user_id`);

--
-- Indexes for table `chatbot_expense`
--
ALTER TABLE `chatbot_expense`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_expense_budget_id_e330d8bb_fk_chatbot_budget_id` (`budget_id`),
  ADD KEY `chatbot_expense_category_id_7a82618f_fk_chatbot_e` (`category_id`);

--
-- Indexes for table `chatbot_expense_category`
--
ALTER TABLE `chatbot_expense_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chatbot_manufactured_products`
--
ALTER TABLE `chatbot_manufactured_products`
  ADD PRIMARY KEY (`m_id`),
  ADD KEY `chatbot_manufactured_product_id_352fbda5_fk_chatbot_o` (`product_id`);

--
-- Indexes for table `chatbot_our_product`
--
ALTER TABLE `chatbot_our_product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `chatbot_packing`
--
ALTER TABLE `chatbot_packing`
  ADD PRIMARY KEY (`pack_id`),
  ADD KEY `chatbot_packing_product_id_a33cadfb_fk_chatbot_p` (`product_id`);

--
-- Indexes for table `chatbot_product_variant`
--
ALTER TABLE `chatbot_product_variant`
  ADD PRIMARY KEY (`product_var_id`),
  ADD KEY `chatbot_product_vari_product_id_33f4b3c6_fk_chatbot_o` (`product_id`);

--
-- Indexes for table `chatbot_sales`
--
ALTER TABLE `chatbot_sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_sales_product_id_0996beb2_fk_chatbot_p` (`product_id`),
  ADD KEY `chatbot_sales_user_id_9abf9b47_fk_chatbot_users_user_id` (`user_id`);

--
-- Indexes for table `chatbot_stock`
--
ALTER TABLE `chatbot_stock`
  ADD PRIMARY KEY (`stock_id`),
  ADD KEY `chatbot_stock_product_id_id_f1540871_fk_chatbot_m` (`product_id_id`);

--
-- Indexes for table `chatbot_users`
--
ALTER TABLE `chatbot_users`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `chatbot_user_stock_record`
--
ALTER TABLE `chatbot_user_stock_record`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chatbot_allocation`
--
ALTER TABLE `chatbot_allocation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `chatbot_budget`
--
ALTER TABLE `chatbot_budget`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `chatbot_cashier_report`
--
ALTER TABLE `chatbot_cashier_report`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `chatbot_credit_payment`
--
ALTER TABLE `chatbot_credit_payment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `chatbot_expense`
--
ALTER TABLE `chatbot_expense`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `chatbot_expense_category`
--
ALTER TABLE `chatbot_expense_category`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `chatbot_sales`
--
ALTER TABLE `chatbot_sales`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `chatbot_user_stock_record`
--
ALTER TABLE `chatbot_user_stock_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `chatbot_allocation`
--
ALTER TABLE `chatbot_allocation`
  ADD CONSTRAINT `chatbot_allocation_pack_id_id_0e069afd_fk_chatbot_p` FOREIGN KEY (`pack_id_id`) REFERENCES `chatbot_packing` (`pack_id`),
  ADD CONSTRAINT `chatbot_allocation_user_id_id_97c2cc4a_fk_chatbot_users_user_id` FOREIGN KEY (`user_id_id`) REFERENCES `chatbot_users` (`user_id`);

--
-- Constraints for table `chatbot_cashier_report`
--
ALTER TABLE `chatbot_cashier_report`
  ADD CONSTRAINT `chatbot_cashier_repo_source_id_86991c30_fk_chatbot_u` FOREIGN KEY (`source_id`) REFERENCES `chatbot_users` (`user_id`);

--
-- Constraints for table `chatbot_credit_payment`
--
ALTER TABLE `chatbot_credit_payment`
  ADD CONSTRAINT `chatbot_credit_payment_user_id_f07b83dc_fk_chatbot_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `chatbot_users` (`user_id`);

--
-- Constraints for table `chatbot_expense`
--
ALTER TABLE `chatbot_expense`
  ADD CONSTRAINT `chatbot_expense_budget_id_e330d8bb_fk_chatbot_budget_id` FOREIGN KEY (`budget_id`) REFERENCES `chatbot_budget` (`id`),
  ADD CONSTRAINT `chatbot_expense_category_id_7a82618f_fk_chatbot_e` FOREIGN KEY (`category_id`) REFERENCES `chatbot_expense_category` (`id`);

--
-- Constraints for table `chatbot_manufactured_products`
--
ALTER TABLE `chatbot_manufactured_products`
  ADD CONSTRAINT `chatbot_manufactured_product_id_352fbda5_fk_chatbot_o` FOREIGN KEY (`product_id`) REFERENCES `chatbot_our_product` (`product_id`);

--
-- Constraints for table `chatbot_packing`
--
ALTER TABLE `chatbot_packing`
  ADD CONSTRAINT `chatbot_packing_product_id_a33cadfb_fk_chatbot_p` FOREIGN KEY (`product_id`) REFERENCES `chatbot_product_variant` (`product_var_id`);

--
-- Constraints for table `chatbot_product_variant`
--
ALTER TABLE `chatbot_product_variant`
  ADD CONSTRAINT `chatbot_product_vari_product_id_33f4b3c6_fk_chatbot_o` FOREIGN KEY (`product_id`) REFERENCES `chatbot_our_product` (`product_id`);

--
-- Constraints for table `chatbot_sales`
--
ALTER TABLE `chatbot_sales`
  ADD CONSTRAINT `chatbot_sales_product_id_0996beb2_fk_chatbot_p` FOREIGN KEY (`product_id`) REFERENCES `chatbot_product_variant` (`product_var_id`),
  ADD CONSTRAINT `chatbot_sales_user_id_9abf9b47_fk_chatbot_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `chatbot_users` (`user_id`);

--
-- Constraints for table `chatbot_stock`
--
ALTER TABLE `chatbot_stock`
  ADD CONSTRAINT `chatbot_stock_product_id_id_f1540871_fk_chatbot_m` FOREIGN KEY (`product_id_id`) REFERENCES `chatbot_manufactured_products` (`m_id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;