-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 26, 2025 at 01:32 AM
-- Server version: 10.5.26-MariaDB
-- PHP Version: 8.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `atwogroups_tradersdatabase`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
(25, 'Can add order', 7, 'add_order'),
(26, 'Can change order', 7, 'change_order'),
(27, 'Can delete order', 7, 'delete_order'),
(28, 'Can view order', 7, 'view_order'),
(29, 'Can add product', 8, 'add_product'),
(30, 'Can change product', 8, 'change_product'),
(31, 'Can delete product', 8, 'delete_product'),
(32, 'Can view product', 8, 'view_product'),
(33, 'Can add sales channel', 9, 'add_saleschannel'),
(34, 'Can change sales channel', 9, 'change_saleschannel'),
(35, 'Can delete sales channel', 9, 'delete_saleschannel'),
(36, 'Can view sales channel', 9, 'view_saleschannel'),
(37, 'Can add vendor', 10, 'add_vendor'),
(38, 'Can change vendor', 10, 'change_vendor'),
(39, 'Can delete vendor', 10, 'delete_vendor'),
(40, 'Can view vendor', 10, 'view_vendor'),
(41, 'Can add order item', 11, 'add_orderitem'),
(42, 'Can change order item', 11, 'change_orderitem'),
(43, 'Can delete order item', 11, 'delete_orderitem'),
(44, 'Can view order item', 11, 'view_orderitem'),
(45, 'Can add inventory', 12, 'add_inventory'),
(46, 'Can change inventory', 12, 'change_inventory'),
(47, 'Can delete inventory', 12, 'delete_inventory'),
(48, 'Can view inventory', 12, 'view_inventory'),
(49, 'Can add stock movement', 13, 'add_stockmovement'),
(50, 'Can change stock movement', 13, 'change_stockmovement'),
(51, 'Can delete stock movement', 13, 'delete_stockmovement'),
(52, 'Can view stock movement', 13, 'view_stockmovement'),
(53, 'Can add damage inventory', 14, 'add_damageinventory'),
(54, 'Can change damage inventory', 14, 'change_damageinventory'),
(55, 'Can delete damage inventory', 14, 'delete_damageinventory'),
(56, 'Can view damage inventory', 14, 'view_damageinventory');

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
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(14, 'store_app', 'damageinventory'),
(12, 'store_app', 'inventory'),
(7, 'store_app', 'order'),
(11, 'store_app', 'orderitem'),
(8, 'store_app', 'product'),
(9, 'store_app', 'saleschannel'),
(13, 'store_app', 'stockmovement'),
(10, 'store_app', 'vendor');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-08-16 07:27:58.744954'),
(2, 'auth', '0001_initial', '2025-08-16 07:27:58.840874'),
(3, 'admin', '0001_initial', '2025-08-16 07:27:58.863839'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-08-16 07:27:58.868218'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-08-16 07:27:58.872180'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-08-16 07:27:58.889852'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-08-16 07:27:58.895775'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-08-16 07:27:58.901790'),
(9, 'auth', '0004_alter_user_username_opts', '2025-08-16 07:27:58.906852'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-08-16 07:27:58.919244'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-08-16 07:27:58.920008'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-08-16 07:27:58.923924'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-08-16 07:27:58.930785'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-08-16 07:27:58.938016'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-08-16 07:27:58.945739'),
(16, 'auth', '0011_update_proxy_permissions', '2025-08-16 07:27:58.949863'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-08-16 07:27:58.954987'),
(18, 'sessions', '0001_initial', '2025-08-16 07:27:58.961071'),
(19, 'store_app', '0001_initial', '2025-08-16 07:27:59.066441'),
(20, 'store_app', '0002_product_barcode_image_product_prefix_code_and_more', '2025-08-19 07:28:04.791972'),
(21, 'store_app', '0003_stockmovement_condition_alter_stockmovement_reason_and_more', '2025-08-27 07:10:00.923008'),
(22, 'store_app', '0004_vendor_country', '2025-08-27 07:13:28.454284'),
(23, 'store_app', '0005_vendor_firm_name_vendor_gst_number_vendor_with_gst', '2025-09-18 12:28:53.208086'),
(24, 'store_app', '0006_alter_vendor_gst_number', '2025-09-18 12:38:19.156328'),
(25, 'store_app', '0007_product_product_image_product_product_image_variants', '2025-09-19 07:22:17.393209'),
(26, 'store_app', '0008_product_unit_purchase_price', '2025-09-19 07:32:50.123480'),
(27, 'store_app', '0009_alter_product_unit_purchase_price', '2025-09-19 07:32:50.130797'),
(28, 'store_app', '0010_order_country_code_order_mobile', '2025-09-19 10:35:29.571227');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_app_damageinventory`
--

CREATE TABLE `store_app_damageinventory` (
  `id` bigint(20) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL CHECK (`quantity` >= 0),
  `product_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_damageinventory`
--

INSERT INTO `store_app_damageinventory` (`id`, `quantity`, `product_id`) VALUES
(1, 4, 5),
(2, 2, 8),
(3, 1, 9),
(4, 1, 6),
(5, 1, 14);

-- --------------------------------------------------------

--
-- Table structure for table `store_app_inventory`
--

CREATE TABLE `store_app_inventory` (
  `id` bigint(20) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL CHECK (`quantity` >= 0),
  `product_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_inventory`
--

INSERT INTO `store_app_inventory` (`id`, `quantity`, `product_id`) VALUES
(1, 500, 2),
(2, 11, 7),
(3, 500, 1),
(4, 1, 8),
(5, 499, 5),
(6, 103, 18),
(7, 3, 17);

-- --------------------------------------------------------

--
-- Table structure for table `store_app_order`
--

CREATE TABLE `store_app_order` (
  `id` bigint(20) NOT NULL,
  `customer_name` varchar(120) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `remarks` varchar(255) NOT NULL,
  `channel_id` bigint(20) NOT NULL,
  `country_code` varchar(10) NOT NULL,
  `mobile` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_order`
--

INSERT INTO `store_app_order` (`id`, `customer_name`, `created_at`, `remarks`, `channel_id`, `country_code`, `mobile`) VALUES
(1, 'Ravi Kumar', '2025-08-27 07:21:15.409987', 'Urgent order', 1, '+91', '0'),
(2, 'Ravi Kumar', '2025-08-28 06:48:45.760718', 'Urgent order', 1, '+91', '0'),
(3, 'Varun Gupta', '2025-09-03 07:29:42.583625', 'urgent order', 1, '+91', '0'),
(4, 'Rohan Mehra', '2025-09-03 09:12:40.233834', 'Trouser', 1, '+91', '0'),
(5, 'Rohit Mehra', '2025-09-03 09:14:21.017259', 'Trousers order', 1, '+91', '0'),
(6, 'ram lal', '2025-09-06 09:14:08.779528', 'order', 6, '+91', '0'),
(7, 'Customer', '2025-09-06 09:22:32.578055', 'order', 2, '+91', '0'),
(8, 'diljit', '2025-09-06 13:13:30.638054', 'urgent order', 6, '+91', '0'),
(9, 'rakesh', '2025-09-11 05:43:02.112239', '', 4, '+91', '0'),
(10, 'ronak', '2025-09-12 09:15:31.460983', 'order', 4, '+91', '0'),
(11, 'Dhruv Sharma', '2025-09-13 06:34:55.942272', 'Flash Sale Salling', 2, '+91', '0'),
(12, 'Aruj', '2025-09-18 07:42:54.129423', 'Best Product', 2, '+91', '0'),
(13, 'Ravi Kumar', '2025-09-19 10:39:06.203389', 'Urgent order', 1, '+91', '8945685565'),
(14, 'ramesh gupta', '2025-09-19 13:16:11.242415', 'order', 6, '+91', '9652341780'),
(15, 'Deva', '2025-09-20 07:40:17.286218', 'order', 3, '+91', '8529637413'),
(16, 'ghhhh', '2025-09-24 11:28:38.971862', 'ccvvvngff', 6, '+91', '9856324477'),
(17, 'jshsj', '2025-09-24 11:35:35.363743', 'hakkkdh', 2, '+91', '9785462365');

-- --------------------------------------------------------

--
-- Table structure for table `store_app_orderitem`
--

CREATE TABLE `store_app_orderitem` (
  `id` bigint(20) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL CHECK (`quantity` >= 0),
  `unit_price` decimal(10,2) NOT NULL,
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_orderitem`
--

INSERT INTO `store_app_orderitem` (`id`, `quantity`, `unit_price`, `order_id`, `product_id`) VALUES
(1, 2, 499.00, 1, 5),
(2, 1, 999.00, 1, 7),
(3, 2, 499.00, 2, 5),
(4, 1, 999.00, 2, 7),
(5, 1, 1500.00, 3, 6),
(6, 1, 599.00, 3, 5),
(7, 2, 999.00, 5, 8),
(8, 1, 599.00, 6, 8),
(9, 1, 999.00, 7, 8),
(10, 1, 399.00, 7, 4),
(11, 5, 899.00, 8, 8),
(12, 5, 399.00, 8, 4),
(13, 5, 1500.00, 8, 6),
(14, 1, 599.00, 9, 8),
(15, 1, 999.00, 9, 4),
(16, 5, 1259.00, 10, 6),
(17, 2, 999.00, 10, 8),
(18, 5, 399.00, 10, 1),
(19, 2, 12396.00, 11, 9),
(20, 3, 780.00, 12, 6),
(21, 2, 499.00, 13, 5),
(22, 1, 999.00, 13, 7),
(23, 1, 499.00, 14, 18),
(24, 2, 499.00, 15, 18),
(25, 2, 300.00, 16, 14),
(26, 2, 350.00, 17, 18),
(27, 3, 400.00, 17, 17);

-- --------------------------------------------------------

--
-- Table structure for table `store_app_product`
--

CREATE TABLE `store_app_product` (
  `id` bigint(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `size` varchar(50) NOT NULL,
  `color` varchar(50) NOT NULL,
  `material` varchar(50) NOT NULL,
  `serial` int(10) UNSIGNED DEFAULT NULL CHECK (`serial` >= 0),
  `sku` varchar(150) NOT NULL,
  `barcode` varchar(150) DEFAULT NULL,
  `vendor_id` bigint(20) NOT NULL,
  `barcode_image` varchar(100) DEFAULT NULL,
  `prefix_code` varchar(20) DEFAULT NULL,
  `product_image` varchar(100) DEFAULT NULL,
  `product_image_variants` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`product_image_variants`)),
  `unit_purchase_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_product`
--

INSERT INTO `store_app_product` (`id`, `name`, `size`, `color`, `material`, `serial`, `sku`, `barcode`, `vendor_id`, `barcode_image`, `prefix_code`, `product_image`, `product_image_variants`, `unit_purchase_price`) VALUES
(1, 'T-Shirt', 'L', 'Red', 'Cotton', 1, 'PRD-NI-T--RE-L-CO-00001', 'PRD-NI-T--RE-L-CO-00001', 2, 'barcodes/PRD-NI-T--RE-L-CO-00001.png', 'PRD', NULL, '[]', 0.00),
(2, 'TShirt', 'L', 'Red', 'Cotton', 2, 'PRD-NI-TS-RE-L-CO-00002', 'PRD-NI-TS-RE-L-CO-00002', 2, 'barcodes/PRD-NI-TS-RE-L-CO-00002.png', 'PRD', NULL, '[]', 0.00),
(3, 'TShirt', 'M', 'Blue', 'Cotton', 3, 'PRD-NI-TS-BL-M-CO-00003', 'PRD-NI-TS-BL-M-CO-00003', 2, 'barcodes/PRD-NI-TS-BL-M-CO-00003.png', 'PRD', NULL, '[]', 0.00),
(4, 'T-shirt', 'M', 'Black', 'Cotton', 1, 'PRD-HA-T--BL-M-CO-00001', 'PRD-HA-T--BL-M-CO-00001', 7, 'barcodes/PRD-HA-T--BL-M-CO-00001.png', 'PRD', NULL, '[]', 0.00),
(5, 'Shirt', 'XL', 'Blue', 'Denim', 1, 'SHR-NI-SH-BL-XL-DE-00001', 'SHR-NI-SH-BL-XL-DE-00001', 1, 'barcodes/SHR-NI-SH-BL-XL-DE-00001.png', 'SHR', NULL, '[]', 0.00),
(6, 'Jecket', 'M', 'Blue', 'Denim', 1, 'JKT-AS-JE-BL-M-DE-00001', 'JKT-AS-JE-BL-M-DE-00001', 9, 'barcodes/JKT-AS-JE-BL-M-DE-00001.png', 'JKT', NULL, '[]', 0.00),
(7, 'Shirt', 'L', 'Red', 'Cotton', 2, 'ANKI-NI-SH-RE-L-CO-00002', 'ANKI-NI-SH-RE-L-CO-00002', 1, 'barcodes/ANKI-NI-SH-RE-L-CO-00002.png', 'anki', NULL, '[]', 0.00),
(8, 'Trousers', 'L', 'Black', 'Cotton', 3, 'TRS-NI-TR-BL-L-CO-00003', 'TRS-NI-TR-BL-L-CO-00003', 1, 'barcodes/TRS-NI-TR-BL-L-CO-00003.png', 'TRS', NULL, '[]', 0.00),
(9, 'Steel Horse', 'Free Size', 'Black', 'Cotton', 1, 'DMH0123-RA-ST-BL-FREE SIZE-CO-00001', 'DMH0123-RA-ST-BL-FREE SIZE-CO-00001', 12, 'barcodes/DMH0123-RA-ST-BL-FREE_SIZE-CO-00001.png', 'DMH0123', NULL, '[]', 0.00),
(10, 'AC Remote', 'XL', 'Orange', 'plastic', 2, 'DMJ4021-RA-AC-OR-XL-PL-00002', 'DMJ4021-RA-AC-OR-XL-PL-00002', 12, 'barcodes/DMJ4021-RA-AC-OR-XL-PL-00002.png', 'DMJ4021', NULL, '[]', 0.00),
(11, 'TShirtTEST', 'L', 'RedTEST', 'CottonTEST', 4, 'TEST-NI-TS-RE-L-CO-00004', 'TEST-NI-TS-RE-L-CO-00004', 2, 'barcodes/TEST-NI-TS-RE-L-CO-00004.png', 'TEST', '', '[]', 199.00),
(12, 'TShirtTEST1', 'L', 'RedTEST1', 'CottonTEST1', 5, 'TEST1-NI-TS-RE-L-CO-00005', 'TEST1-NI-TS-RE-L-CO-00005', 2, 'barcodes/TEST1-NI-TS-RE-L-CO-00005.png', 'TEST1', '', '[]', 199.00),
(13, 'TShirtTEST1', 'L', 'RedTEST1', 'CottonTEST12', 6, 'TEST1-NI-TS-RE-L-CO-00006', 'TEST1-NI-TS-RE-L-CO-00006', 2, 'barcodes/TEST1-NI-TS-RE-L-CO-00006.png', 'TEST1', '', '[]', 199.00),
(14, 'TShirtTEST12', 'L', 'RedTEST1', 'CottonTEST12', 7, 'TEST12-NI-TS-RE-L-CO-00007', 'TEST12-NI-TS-RE-L-CO-00007', 2, 'barcodes/TEST12-NI-TS-RE-L-CO-00007.png', 'TEST12', '', '[]', 199.00),
(15, 'TShirtTEST121', 'L', 'RedTEST1', 'CottonTEST12', 8, 'TEST121-NI-TS-RE-L-CO-00008', 'TEST121-NI-TS-RE-L-CO-00008', 2, 'barcodes/TEST121-NI-TS-RE-L-CO-00008.png', 'TEST121', '', '[]', 199.00),
(16, 'TShirtTEST1212', 'L', 'RedTEST1', 'CottonTEST12', 9, 'TEST1212-NI-TS-RE-L-CO-00009', 'TEST1212-NI-TS-RE-L-CO-00009', 2, 'barcodes/TEST1212-NI-TS-RE-L-CO-00009.png', 'TEST1212', '', '[]', 199.00),
(17, 'TShirtTEST1212', 'L', 'RedTEST11', 'CottonTEST121', 10, 'TEST1212-NI-TS-RE-L-CO-00010', 'TEST1212-NI-TS-RE-L-CO-00010', 2, 'barcodes/TEST1212-NI-TS-RE-L-CO-00010.png', 'TEST1212', '', '[\"/media/product/17/image/imageCount_1.jpg\", \"/media/product/17/image/imageCount_2.jpg\", \"/media/product/17/image/imageCount_3.jpg\", \"/media/product/17/image/imageCount_4.jpg\", \"/media/product/17/image/imageCount_5.jpg\"]', 199.00),
(18, 'wooden Box', 'One Size', 'Brown', 'Wood', 1, 'WDB-DD-WO-BR-ONE SIZE-WO-00001', 'WDB-DD-WO-BR-ONE SIZE-WO-00001', 8, 'barcodes/WDB-DD-WO-BR-ONE_SIZE-WO-00001.png', 'WDB', '', '[\"/media/product/18/image/imageCount_1.jpg\", \"/media/product/18/image/imageCount_2.jpg\"]', 199.00);

-- --------------------------------------------------------

--
-- Table structure for table `store_app_saleschannel`
--

CREATE TABLE `store_app_saleschannel` (
  `id` bigint(20) NOT NULL,
  `name` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_saleschannel`
--

INSERT INTO `store_app_saleschannel` (`id`, `name`) VALUES
(4, 'Adidas'),
(6, 'Amazon'),
(3, 'blinkit'),
(2, 'flipkart'),
(5, 'Lee'),
(1, 'Nike'),
(7, 'Website');

-- --------------------------------------------------------

--
-- Table structure for table `store_app_stockmovement`
--

CREATE TABLE `store_app_stockmovement` (
  `id` bigint(20) NOT NULL,
  `delta` int(11) NOT NULL,
  `reason` varchar(10) NOT NULL,
  `note` varchar(255) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `channel_id` bigint(20) DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) NOT NULL,
  `condition` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_stockmovement`
--

INSERT INTO `store_app_stockmovement` (`id`, `delta`, `reason`, `note`, `created_at`, `channel_id`, `order_id`, `product_id`, `condition`) VALUES
(1, 0, 'RETURN', '', '2025-08-27 07:21:59.738042', NULL, 1, 5, 'DAMAGED'),
(2, 0, 'RETURN', '', '2025-08-27 07:23:12.515004', NULL, 1, 5, 'DAMAGED'),
(3, 1, 'WPS', '', '2025-08-27 07:30:23.857733', NULL, NULL, 2, 'OK'),
(4, 1, 'WPS', '', '2025-08-28 06:37:18.550086', NULL, NULL, 2, 'OK'),
(5, 0, 'RETURN', '', '2025-08-28 06:44:07.549873', NULL, 1, 5, 'DAMAGED'),
(6, 1, 'WPS', '', '2025-09-03 08:43:18.965655', NULL, NULL, 2, 'OK'),
(7, 0, 'RETURN', '', '2025-09-03 13:21:44.851654', NULL, 1, 5, 'DAMAGED'),
(8, 1, 'WPS', '', '2025-09-03 13:23:52.925310', NULL, NULL, 8, 'OK'),
(9, 1, 'RETURN', '', '2025-09-04 06:27:54.412034', NULL, 5, 8, 'OK'),
(10, 0, 'RETURN', '', '2025-09-04 06:29:19.635176', NULL, 5, 8, 'DAMAGED'),
(11, 1, 'WPS', '', '2025-09-04 06:30:48.894338', NULL, NULL, 8, 'OK'),
(12, -2, 'ORDER', 'Sold 2 units on Amazon', '2025-09-05 05:31:06.338865', NULL, NULL, 8, NULL),
(13, 1, 'OTHER', 'gghhjk', '2025-09-05 07:20:07.363679', NULL, NULL, 7, NULL),
(14, -1, 'ORDER', 'sell on amazon ', '2025-09-06 11:28:48.616972', NULL, NULL, 5, NULL),
(15, -3, 'DAMAGED', 'damage product ', '2025-09-06 11:30:11.243786', NULL, NULL, 2, NULL),
(16, 0, 'WPS', '', '2025-09-11 05:45:03.868308', NULL, NULL, 8, 'DAMAGED'),
(17, 0, 'WPS', '', '2025-09-13 06:36:52.660869', NULL, NULL, 9, 'DAMAGED'),
(18, 0, 'RETURN', '', '2025-09-18 07:43:30.742342', NULL, 12, 6, 'DAMAGED'),
(19, 10, 'ORDER', 'Restock', '2025-09-18 07:49:04.433090', NULL, NULL, 7, NULL),
(20, 1, 'WPS', '', '2025-09-24 12:54:50.130970', NULL, NULL, 18, 'OK'),
(21, 3, 'WPS', '', '2025-09-25 05:55:41.273007', NULL, NULL, 17, 'OK'),
(22, 1, 'WPS', '', '2025-09-25 09:41:02.836708', NULL, NULL, 18, 'OK'),
(23, 1, 'WPS', '', '2025-09-25 09:46:16.925890', 2, 17, 18, 'OK'),
(24, 0, 'WPS', '', '2025-09-25 09:47:56.816068', 6, 16, 14, 'DAMAGED');

-- --------------------------------------------------------

--
-- Table structure for table `store_app_vendor`
--

CREATE TABLE `store_app_vendor` (
  `id` bigint(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(254) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `pin_code` varchar(10) NOT NULL,
  `country_code` varchar(10) NOT NULL,
  `country` varchar(100) DEFAULT NULL,
  `firm_name` varchar(100) DEFAULT NULL,
  `gst_number` varchar(400) DEFAULT NULL,
  `with_Gst` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `store_app_vendor`
--

INSERT INTO `store_app_vendor` (`id`, `name`, `mobile`, `email`, `address`, `city`, `state`, `pin_code`, `country_code`, `country`, `firm_name`, `gst_number`, `with_Gst`) VALUES
(1, 'Nike', '9876543210', 'nike1@example.com', '123 Street, City', 'Mumbai', 'Maharashtra', '400001', '+91', NULL, NULL, NULL, 0),
(2, 'Nike', '9876543210', 'nike1@example.com', '123 Street, City', 'Mumbai', 'Maharashtra', '400001', '+91', NULL, NULL, NULL, 0),
(3, 'Rajasthani Crafts', '9876543210', 'example@gmail.com', '123 Street, City', 'Jaipur', 'Rajasthan', '365241', '+91', NULL, NULL, NULL, 0),
(4, 'Rttgggggg', '87666543567', 'sdfg@gmail.com', 'gghhggf, yhjhvghh', 'jaipur', 'rajasthan', '788778', '+91', NULL, NULL, NULL, 0),
(5, 'dev crafts', '8685555844', 'ass@gmail.com', 'fghjjjh, ghujjbb,  jjfds', 'gghjkkk', 'yybbhjklk', '877609', '+91', NULL, NULL, NULL, 0),
(6, 'ffgghhgt', '544525855588', 'dfghhh@gmail.com', 'ddtyuhvcg', 'gyuhbbj', 'uuggff', '556788', '+54', NULL, NULL, NULL, 0),
(7, 'Handicraft Hub', '1234567890', 'hub@gmail.com', '456 Market Road', 'Udaipur', 'Rajasthan', '313002', '+91', NULL, NULL, NULL, 0),
(8, 'DD crafts suppliers', '9632562355', 'ddcs@gmail.com', '34/td handicraft market', 'udaipur', 'rajasthan', '667898', '+91', NULL, NULL, NULL, 0),
(9, 'Astern creation', '566666558', 'ascre@gmail.com', '435 view street,', 'Sydney', 'New South Wales', '788044', '+61', NULL, NULL, NULL, 0),
(10, 'Tanisha Handicrafts', '8955009638', 'tanishahandicrafts@gmail.com', 'Ramgarh Mode Jaipur', 'Jaipur', 'Rajasthan', '302027', '+91', NULL, NULL, NULL, 0),
(11, 'amer prints', '9658412258', 'amerprints@gmail.com', 'amer road', 'Jaipur', 'Rajasthan', '889777', '+91', 'India', NULL, NULL, 0),
(12, 'Rajat Handicrafts', '7240007018', 'rajat.agnihotri.ahec@gmail.com', 'Patrakar Colony, Mansarovar Extension', 'Jaipur', 'Rajasthan', '302020', '+91', 'India', NULL, NULL, 0),
(13, 'Raj Traders', '9889543210', 'rajtreaders@example.com', '156 Street, City', 'Mumbai', 'Maharashtra', '400081', '+91', NULL, 'Raj traders', '08EIOUP5898W3ZU', 1),
(14, 'Raj Traders', '9889543210', 'rajtreaders@example.com', '156 Street, City', 'Mumbai', 'Maharashtra', '400081', '+91', NULL, 'Raj traders', NULL, 0),
(15, 'Akash singh', '9563214589', 'akasi@gmail.com', 'crafts Market amer road', 'Jaipur', 'Rajasthan', '302920', '+91', 'India', 'Akasi Traders and crafts', '08SIODG2345L5GP', 1);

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
-- Indexes for table `store_app_damageinventory`
--
ALTER TABLE `store_app_damageinventory`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_app_damageinve_product_id_0ce8db75_fk_store_app` (`product_id`);

--
-- Indexes for table `store_app_inventory`
--
ALTER TABLE `store_app_inventory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_id` (`product_id`);

--
-- Indexes for table `store_app_order`
--
ALTER TABLE `store_app_order`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_app_order_channel_id_45067a8b_fk_store_app_saleschannel_id` (`channel_id`);

--
-- Indexes for table `store_app_orderitem`
--
ALTER TABLE `store_app_orderitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_app_orderitem_order_id_1cccc116_fk_store_app_order_id` (`order_id`),
  ADD KEY `store_app_orderitem_product_id_5a27abee_fk_store_app_product_id` (`product_id`);

--
-- Indexes for table `store_app_product`
--
ALTER TABLE `store_app_product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `barcode` (`barcode`),
  ADD UNIQUE KEY `store_app_product_vendor_id_name_size_colo_137c0f5e_uniq` (`vendor_id`,`name`,`size`,`color`,`material`);

--
-- Indexes for table `store_app_saleschannel`
--
ALTER TABLE `store_app_saleschannel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `store_app_stockmovement`
--
ALTER TABLE `store_app_stockmovement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_app_stockmovem_channel_id_a225b88f_fk_store_app` (`channel_id`),
  ADD KEY `store_app_stockmovement_order_id_c6f889df_fk_store_app_order_id` (`order_id`),
  ADD KEY `store_app_stockmovem_product_id_4a4d7627_fk_store_app` (`product_id`);

--
-- Indexes for table `store_app_vendor`
--
ALTER TABLE `store_app_vendor`
  ADD PRIMARY KEY (`id`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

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
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `store_app_damageinventory`
--
ALTER TABLE `store_app_damageinventory`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `store_app_inventory`
--
ALTER TABLE `store_app_inventory`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `store_app_order`
--
ALTER TABLE `store_app_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `store_app_orderitem`
--
ALTER TABLE `store_app_orderitem`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `store_app_product`
--
ALTER TABLE `store_app_product`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `store_app_saleschannel`
--
ALTER TABLE `store_app_saleschannel`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `store_app_stockmovement`
--
ALTER TABLE `store_app_stockmovement`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `store_app_vendor`
--
ALTER TABLE `store_app_vendor`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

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
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `store_app_damageinventory`
--
ALTER TABLE `store_app_damageinventory`
  ADD CONSTRAINT `store_app_damageinve_product_id_0ce8db75_fk_store_app` FOREIGN KEY (`product_id`) REFERENCES `store_app_product` (`id`);

--
-- Constraints for table `store_app_inventory`
--
ALTER TABLE `store_app_inventory`
  ADD CONSTRAINT `store_app_inventory_product_id_1c8e319b_fk_store_app_product_id` FOREIGN KEY (`product_id`) REFERENCES `store_app_product` (`id`);

--
-- Constraints for table `store_app_order`
--
ALTER TABLE `store_app_order`
  ADD CONSTRAINT `store_app_order_channel_id_45067a8b_fk_store_app_saleschannel_id` FOREIGN KEY (`channel_id`) REFERENCES `store_app_saleschannel` (`id`);

--
-- Constraints for table `store_app_orderitem`
--
ALTER TABLE `store_app_orderitem`
  ADD CONSTRAINT `store_app_orderitem_order_id_1cccc116_fk_store_app_order_id` FOREIGN KEY (`order_id`) REFERENCES `store_app_order` (`id`),
  ADD CONSTRAINT `store_app_orderitem_product_id_5a27abee_fk_store_app_product_id` FOREIGN KEY (`product_id`) REFERENCES `store_app_product` (`id`);

--
-- Constraints for table `store_app_product`
--
ALTER TABLE `store_app_product`
  ADD CONSTRAINT `store_app_product_vendor_id_fd35dab9_fk_store_app_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `store_app_vendor` (`id`);

--
-- Constraints for table `store_app_stockmovement`
--
ALTER TABLE `store_app_stockmovement`
  ADD CONSTRAINT `store_app_stockmovem_channel_id_a225b88f_fk_store_app` FOREIGN KEY (`channel_id`) REFERENCES `store_app_saleschannel` (`id`),
  ADD CONSTRAINT `store_app_stockmovem_product_id_4a4d7627_fk_store_app` FOREIGN KEY (`product_id`) REFERENCES `store_app_product` (`id`),
  ADD CONSTRAINT `store_app_stockmovement_order_id_c6f889df_fk_store_app_order_id` FOREIGN KEY (`order_id`) REFERENCES `store_app_order` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
