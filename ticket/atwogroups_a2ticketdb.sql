-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 26, 2025 at 01:34 AM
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
-- Database: `atwogroups_a2ticketdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts_user`
--

CREATE TABLE `accounts_user` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `employee_id` varchar(50) NOT NULL,
  `personal_email` varchar(254) DEFAULT NULL,
  `office_email` varchar(254) DEFAULT NULL,
  `phone_number` varchar(20) NOT NULL,
  `position` varchar(100) NOT NULL,
  `profile_photo` varchar(100) DEFAULT NULL,
  `department_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `accounts_user`
--

INSERT INTO `accounts_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `name`, `employee_id`, `personal_email`, `office_email`, `phone_number`, `position`, `profile_photo`, `department_id`) VALUES
(1, 'pbkdf2_sha256$1000000$Scn4p4QNoxntEhCZnzguz9$e1s2jrLjx6xzIctKU4lk/uwzdcHN37akA6I3nw1jBK0=', NULL, 1, 'a2ticket', '', '', 'a2ticket@gmail.com', 1, 1, '2025-08-29 17:40:31.976279', '', '', NULL, NULL, '', '', '', NULL),
(5, 'pbkdf2_sha256$1000000$YG11R5Stq6eMiE6IIyyDcO$mtRf6kZviPH6y6GoVSfHKbxbady6QWpoxbN78hbT29c=', NULL, 0, 'newone', '', '', '', 0, 1, '2025-08-30 10:55:18.854183', 'John Doe', 'EMP1234', NULL, 'jdoe@company.com', '9876543210', 'Software Engineer', 'profiles/Ellipse_295_xsH2loK.png', 1),
(6, 'pbkdf2_sha256$1000000$Zo4RX4kx2At9k5cuqHu2hr$WanS/a7J/+ZIruYyACzvwUWb/a7JmXz6yuEZxwjMhkY=', NULL, 0, 'arman_ali', '', '', '', 0, 1, '2025-08-30 16:10:36.354789', 'Arman Ali', 'EMP12345', NULL, 'arman.ali.ahit@gmail.com', '7665407031', 'Java Full Stack Developer', '', 1),
(7, 'pbkdf2_sha256$1000000$1RA1Dmt8mbZOnoejQrDvQ6$zMlH8pTuVvteb2qbBWdOlhWX8vGZoqMSVJPmgfUGmbI=', NULL, 0, 'newone1', '', '', '', 0, 1, '2025-09-01 10:12:37.663859', 'John Doe', 'EMP1235', NULL, 'jdoe@company.com', '9876543210', 'Software Engineer', 'profiles/Ellipse_295_NKxWufv.png', 1),
(8, 'pbkdf2_sha256$1000000$MI8LOsyc3XTBmHwonFeZGZ$JG5VEwglJRJZChlhlY2OEb4CYK6wvxhdtEp9usS1ywQ=', NULL, 0, 'vakeel_sharma', '', '', '', 0, 1, '2025-09-01 10:57:59.817531', 'Vakeel Sharma', 'EMP6565', NULL, 'vakeel_sharma_ahit@gmail.com', '7665407031', 'Game Developer', 'profiles/22.jpg', 1),
(9, 'pbkdf2_sha256$1000000$qABUxkW5aCcwwDfDjYbJmM$CNERUSB5+qlRZf87TOdmcAj0Z8OKwH6hANvuQXGm2HU=', NULL, 0, 'irfan_maheshwari', '', '', '', 0, 1, '2025-09-01 12:27:09.642700', 'Arman Ali', 'EMP5911', NULL, 'irfan.maheshwari.ahit@gmail.com', '7665407031', 'Project Manager', 'profiles/29.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `accounts_user_groups`
--

CREATE TABLE `accounts_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `accounts_user_user_permissions`
--

CREATE TABLE `accounts_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `authtoken_token`
--

CREATE TABLE `authtoken_token` (
  `key` varchar(40) NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `authtoken_token`
--

INSERT INTO `authtoken_token` (`key`, `created`, `user_id`) VALUES
('6f041a602d673d24cd77e7356e13aeab82320664', '2025-08-30 16:10:36.585746', 6),
('9abc16b900e63d772d27c7ec8b059f9730c34d75', '2025-09-01 10:12:37.889670', 7),
('b3d29925d6241854b9f4c44b1362069b2b85f149', '2025-08-29 17:42:16.044681', 1),
('e25ec4b45b8f5db689747edbe3583fabfe0ff728', '2025-08-30 10:55:19.118234', 5),
('efb64785398e0d31596f8d452d379f4c314b3807', '2025-09-01 10:58:00.040323', 8),
('f25e608eac99e28e13ff29e6f4d7cd2d6ae61765', '2025-09-01 12:27:09.879888', 9);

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
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add ticket category', 6, 'add_ticketcategory'),
(22, 'Can change ticket category', 6, 'change_ticketcategory'),
(23, 'Can delete ticket category', 6, 'delete_ticketcategory'),
(24, 'Can view ticket category', 6, 'view_ticketcategory'),
(25, 'Can add ticket', 7, 'add_ticket'),
(26, 'Can change ticket', 7, 'change_ticket'),
(27, 'Can delete ticket', 7, 'delete_ticket'),
(28, 'Can view ticket', 7, 'view_ticket'),
(29, 'Can add ticket action', 8, 'add_ticketaction'),
(30, 'Can change ticket action', 8, 'change_ticketaction'),
(31, 'Can delete ticket action', 8, 'delete_ticketaction'),
(32, 'Can view ticket action', 8, 'view_ticketaction'),
(33, 'Can add user', 9, 'add_user'),
(34, 'Can change user', 9, 'change_user'),
(35, 'Can delete user', 9, 'delete_user'),
(36, 'Can view user', 9, 'view_user'),
(37, 'Can add department', 10, 'add_department'),
(38, 'Can change department', 10, 'change_department'),
(39, 'Can delete department', 10, 'delete_department'),
(40, 'Can view department', 10, 'view_department'),
(41, 'Can add Token', 11, 'add_token'),
(42, 'Can change Token', 11, 'change_token'),
(43, 'Can delete Token', 11, 'delete_token'),
(44, 'Can view Token', 11, 'view_token'),
(45, 'Can add Token', 12, 'add_tokenproxy'),
(46, 'Can change Token', 12, 'change_tokenproxy'),
(47, 'Can delete Token', 12, 'delete_tokenproxy'),
(48, 'Can view Token', 12, 'view_tokenproxy');

-- --------------------------------------------------------

--
-- Table structure for table `departments_department`
--

CREATE TABLE `departments_department` (
  `id` bigint(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  `logo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `departments_department`
--

INSERT INTO `departments_department` (`id`, `name`, `logo`) VALUES
(1, 'Engineering', 'departments/AHUF_Fave_Icon.png');

-- --------------------------------------------------------

--
-- Table structure for table `departments_department_heads`
--

CREATE TABLE `departments_department_heads` (
  `id` bigint(20) NOT NULL,
  `department_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `departments_department_heads`
--

INSERT INTO `departments_department_heads` (`id`, `department_id`, `user_id`) VALUES
(3, 1, 6),
(5, 1, 8);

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
  `user_id` bigint(20) NOT NULL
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
(9, 'accounts', 'user'),
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(11, 'authtoken', 'token'),
(12, 'authtoken', 'tokenproxy'),
(4, 'contenttypes', 'contenttype'),
(10, 'departments', 'department'),
(5, 'sessions', 'session'),
(7, 'ticket_app', 'ticket'),
(8, 'ticket_app', 'ticketaction'),
(6, 'ticket_app', 'ticketcategory');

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
(1, 'accounts', '0001_initial', '2025-08-29 17:13:28.941034'),
(2, 'departments', '0001_initial', '2025-08-29 17:13:28.958694'),
(3, 'contenttypes', '0001_initial', '2025-08-29 17:13:28.964943'),
(4, 'contenttypes', '0002_remove_content_type_name', '2025-08-29 17:13:28.976990'),
(5, 'auth', '0001_initial', '2025-08-29 17:13:29.024469'),
(6, 'auth', '0002_alter_permission_name_max_length', '2025-08-29 17:13:29.029630'),
(7, 'auth', '0003_alter_user_email_max_length', '2025-08-29 17:13:29.036250'),
(8, 'auth', '0004_alter_user_username_opts', '2025-08-29 17:13:29.039780'),
(9, 'auth', '0005_alter_user_last_login_null', '2025-08-29 17:13:29.043020'),
(10, 'auth', '0006_require_contenttypes_0002', '2025-08-29 17:13:29.043754'),
(11, 'auth', '0007_alter_validators_add_error_messages', '2025-08-29 17:13:29.053137'),
(12, 'auth', '0008_alter_user_username_max_length', '2025-08-29 17:13:29.057943'),
(13, 'auth', '0009_alter_user_last_name_max_length', '2025-08-29 17:13:29.061747'),
(14, 'auth', '0010_alter_group_name_max_length', '2025-08-29 17:13:29.066969'),
(15, 'auth', '0011_update_proxy_permissions', '2025-08-29 17:13:29.071986'),
(16, 'auth', '0012_alter_user_first_name_max_length', '2025-08-29 17:13:29.075138'),
(17, 'accounts', '0002_initial', '2025-08-29 17:13:29.149042'),
(18, 'admin', '0001_initial', '2025-08-29 17:13:29.179985'),
(19, 'admin', '0002_logentry_remove_auto_add', '2025-08-29 17:13:29.185308'),
(20, 'admin', '0003_logentry_add_action_flag_choices', '2025-08-29 17:13:29.190159'),
(21, 'sessions', '0001_initial', '2025-08-29 17:13:29.196676'),
(22, 'ticket_app', '0001_initial', '2025-08-29 17:13:29.276692'),
(23, 'authtoken', '0001_initial', '2025-08-29 17:30:29.108363'),
(24, 'authtoken', '0002_auto_20160226_1747', '2025-08-29 17:30:29.141783'),
(25, 'authtoken', '0003_tokenproxy', '2025-08-29 17:30:29.145016'),
(26, 'authtoken', '0004_alter_tokenproxy_options', '2025-08-29 17:30:29.147805'),
(27, 'departments', '0002_remove_department_head_department_heads', '2025-09-01 11:37:40.934854');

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
-- Table structure for table `ticket_app_ticket`
--

CREATE TABLE `ticket_app_ticket` (
  `id` bigint(20) NOT NULL,
  `ticket_code` varchar(30) NOT NULL,
  `detail` longtext NOT NULL,
  `status` varchar(10) NOT NULL,
  `attachment` varchar(100) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `department_id` bigint(20) DEFAULT NULL,
  `raised_by_id` bigint(20) NOT NULL,
  `raised_to_id` bigint(20) NOT NULL,
  `category_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ticket_app_ticket`
--

INSERT INTO `ticket_app_ticket` (`id`, `ticket_code`, `detail`, `status`, `attachment`, `created_at`, `updated_at`, `department_id`, `raised_by_id`, `raised_to_id`, `category_id`) VALUES
(1, 'TCK-20250901-02DUC', 'VPN is not working', 'RAISED', '', '2025-09-01 10:35:37.260738', '2025-09-01 10:35:37.260773', 1, 5, 7, 1),
(2, 'TCK-20250901-CUIWI', 'Reset password for employee', 'RAISED', '', '2025-09-01 10:56:50.745141', '2025-09-01 10:56:50.745174', 1, 6, 7, 1);

-- --------------------------------------------------------

--
-- Table structure for table `ticket_app_ticketaction`
--

CREATE TABLE `ticket_app_ticketaction` (
  `id` bigint(20) NOT NULL,
  `action` varchar(20) NOT NULL,
  `from_status` varchar(10) NOT NULL,
  `to_status` varchar(10) NOT NULL,
  `note` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `actor_id` bigint(20) DEFAULT NULL,
  `ticket_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_app_ticketcategory`
--

CREATE TABLE `ticket_app_ticketcategory` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ticket_app_ticketcategory`
--

INSERT INTO `ticket_app_ticketcategory` (`id`, `name`, `description`) VALUES
(1, 'Email Problems', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts_user`
--
ALTER TABLE `accounts_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `employee_id` (`employee_id`),
  ADD KEY `accounts_user_department_id_8dc06840_fk_departmen` (`department_id`);

--
-- Indexes for table `accounts_user_groups`
--
ALTER TABLE `accounts_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `accounts_user_groups_user_id_group_id_59c0b32f_uniq` (`user_id`,`group_id`),
  ADD KEY `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `accounts_user_user_permissions`
--
ALTER TABLE `accounts_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq` (`user_id`,`permission_id`),
  ADD KEY `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `authtoken_token`
--
ALTER TABLE `authtoken_token`
  ADD PRIMARY KEY (`key`),
  ADD UNIQUE KEY `user_id` (`user_id`);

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
-- Indexes for table `departments_department`
--
ALTER TABLE `departments_department`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `departments_department_heads`
--
ALTER TABLE `departments_department_heads`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `departments_department_heads_department_id_user_id_22bb2f72_uniq` (`department_id`,`user_id`),
  ADD KEY `departments_departme_user_id_65d40f2a_fk_accounts_` (`user_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_accounts_user_id` (`user_id`);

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
-- Indexes for table `ticket_app_ticket`
--
ALTER TABLE `ticket_app_ticket`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket_code` (`ticket_code`),
  ADD KEY `ticket_app_ticket_department_id_631adc07_fk_departmen` (`department_id`),
  ADD KEY `ticket_app_ticket_raised_by_id_24260819_fk_accounts_user_id` (`raised_by_id`),
  ADD KEY `ticket_app_ticket_raised_to_id_1cc5ee7a_fk_accounts_user_id` (`raised_to_id`),
  ADD KEY `ticket_app_ticket_category_id_676a2f90_fk_ticket_ap` (`category_id`);

--
-- Indexes for table `ticket_app_ticketaction`
--
ALTER TABLE `ticket_app_ticketaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_app_ticketaction_actor_id_9cb7887b_fk_accounts_user_id` (`actor_id`),
  ADD KEY `ticket_app_ticketact_ticket_id_c4bfcb5e_fk_ticket_ap` (`ticket_id`);

--
-- Indexes for table `ticket_app_ticketcategory`
--
ALTER TABLE `ticket_app_ticketcategory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts_user`
--
ALTER TABLE `accounts_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `accounts_user_groups`
--
ALTER TABLE `accounts_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `accounts_user_user_permissions`
--
ALTER TABLE `accounts_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `departments_department`
--
ALTER TABLE `departments_department`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `departments_department_heads`
--
ALTER TABLE `departments_department_heads`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `ticket_app_ticket`
--
ALTER TABLE `ticket_app_ticket`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ticket_app_ticketaction`
--
ALTER TABLE `ticket_app_ticketaction`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ticket_app_ticketcategory`
--
ALTER TABLE `ticket_app_ticketcategory`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accounts_user`
--
ALTER TABLE `accounts_user`
  ADD CONSTRAINT `accounts_user_department_id_8dc06840_fk_departmen` FOREIGN KEY (`department_id`) REFERENCES `departments_department` (`id`);

--
-- Constraints for table `accounts_user_groups`
--
ALTER TABLE `accounts_user_groups`
  ADD CONSTRAINT `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `accounts_user_groups_user_id_52b62117_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `accounts_user_user_permissions`
--
ALTER TABLE `accounts_user_user_permissions`
  ADD CONSTRAINT `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `accounts_user_user_p_user_id_e4f0a161_fk_accounts_` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `authtoken_token`
--
ALTER TABLE `authtoken_token`
  ADD CONSTRAINT `authtoken_token_user_id_35299eff_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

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
-- Constraints for table `departments_department_heads`
--
ALTER TABLE `departments_department_heads`
  ADD CONSTRAINT `departments_departme_department_id_638c6faf_fk_departmen` FOREIGN KEY (`department_id`) REFERENCES `departments_department` (`id`),
  ADD CONSTRAINT `departments_departme_user_id_65d40f2a_fk_accounts_` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `ticket_app_ticket`
--
ALTER TABLE `ticket_app_ticket`
  ADD CONSTRAINT `ticket_app_ticket_category_id_676a2f90_fk_ticket_ap` FOREIGN KEY (`category_id`) REFERENCES `ticket_app_ticketcategory` (`id`),
  ADD CONSTRAINT `ticket_app_ticket_department_id_631adc07_fk_departmen` FOREIGN KEY (`department_id`) REFERENCES `departments_department` (`id`),
  ADD CONSTRAINT `ticket_app_ticket_raised_by_id_24260819_fk_accounts_user_id` FOREIGN KEY (`raised_by_id`) REFERENCES `accounts_user` (`id`),
  ADD CONSTRAINT `ticket_app_ticket_raised_to_id_1cc5ee7a_fk_accounts_user_id` FOREIGN KEY (`raised_to_id`) REFERENCES `accounts_user` (`id`);

--
-- Constraints for table `ticket_app_ticketaction`
--
ALTER TABLE `ticket_app_ticketaction`
  ADD CONSTRAINT `ticket_app_ticketact_ticket_id_c4bfcb5e_fk_ticket_ap` FOREIGN KEY (`ticket_id`) REFERENCES `ticket_app_ticket` (`id`),
  ADD CONSTRAINT `ticket_app_ticketaction_actor_id_9cb7887b_fk_accounts_user_id` FOREIGN KEY (`actor_id`) REFERENCES `accounts_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
