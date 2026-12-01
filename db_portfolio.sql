-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 04:12 AM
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
-- Database: `db_portfolio`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(25, 'Can add contact message', 7, 'add_contactmessage'),
(26, 'Can change contact message', 7, 'change_contactmessage'),
(27, 'Can delete contact message', 7, 'delete_contactmessage'),
(28, 'Can view contact message', 7, 'view_contactmessage'),
(29, 'Can add education', 8, 'add_education'),
(30, 'Can change education', 8, 'change_education'),
(31, 'Can delete education', 8, 'delete_education'),
(32, 'Can view education', 8, 'view_education'),
(33, 'Can add experience', 9, 'add_experience'),
(34, 'Can change experience', 9, 'change_experience'),
(35, 'Can delete experience', 9, 'delete_experience'),
(36, 'Can view experience', 9, 'view_experience'),
(37, 'Can add profile', 10, 'add_profile'),
(38, 'Can change profile', 10, 'change_profile'),
(39, 'Can delete profile', 10, 'delete_profile'),
(40, 'Can view profile', 10, 'view_profile'),
(41, 'Can add project', 11, 'add_project'),
(42, 'Can change project', 11, 'change_project'),
(43, 'Can delete project', 11, 'delete_project'),
(44, 'Can view project', 11, 'view_project'),
(45, 'Can add skill', 12, 'add_skill'),
(46, 'Can change skill', 12, 'change_skill'),
(47, 'Can delete skill', 12, 'delete_skill'),
(48, 'Can view skill', 12, 'view_skill');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$DlCT1fmQj6qkY23NulW7NF$b1A/pVRGIx8rqo7028w6ysYbCKjZGcodYBrWGdMxYuk=', '2026-11-24 08:12:46.594693', 1, 'elitebook', '', '', '25008antoniojosedearujo@gmail.com', 1, 1, '2026-11-24 07:18:14.213348');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-24 08:27:20.853749', '1', 'Antonio Jose De Araujo', 1, '[{\"added\": {}}]', 10, 1),
(2, '2026-11-24 08:30:32.574452', '2', 'Antonio Jose De Araujo', 1, '[{\"added\": {}}]', 10, 1),
(3, '2026-11-24 08:50:02.441993', '2', 'Antonio Jose De Araujo', 2, '[]', 10, 1),
(4, '2026-11-24 08:54:30.795925', '2', 'Antonio Jose De Araujo', 2, '[{\"changed\": {\"fields\": [\"Fotografia perfil\"]}}]', 10, 1),
(5, '2026-11-24 08:57:52.949247', '1', 'UNIVERSITARIU - UNIVERSIDADE NASIONAL TIMOR LOROSA\'E UNTL.', 1, '[{\"added\": {}}]', 8, 1),
(6, '2026-11-24 09:01:40.733389', '1', 'Manorin Lian Ingles - TWCD/CJMA', 1, '[{\"added\": {}}]', 9, 1),
(7, '2026-11-24 09:06:09.316636', '1', 'Antonio Jose De Araujo', 3, '', 10, 1),
(8, '2026-11-24 09:07:53.728495', '2', 'Antonio Jose De Araujo', 2, '[{\"changed\": {\"fields\": [\"Fotografia perfil\"]}}]', 10, 1),
(9, '2026-11-24 09:18:56.027073', '1', 'DJANGO', 1, '[{\"added\": {}}]', 11, 1),
(10, '2026-11-24 09:21:21.328584', '1', 'Skills teknolojia  Name	Level Python	80 Django	75 HTML	90 CSS	85 JavaScript	65 B', 1, '[{\"added\": {}}]', 12, 1),
(11, '2026-11-25 01:21:08.481552', '2', 'Antonio Jose De Araujo', 2, '[{\"changed\": {\"fields\": [\"T\\u00edtulu / Profisaun\"]}}]', 10, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'portfolio', 'contactmessage'),
(8, 'portfolio', 'education'),
(9, 'portfolio', 'experience'),
(10, 'portfolio', 'profile'),
(11, 'portfolio', 'project'),
(12, 'portfolio', 'skill'),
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-24 07:11:45.074547'),
(2, 'auth', '0001_initial', '2026-11-24 07:11:45.910874'),
(3, 'admin', '0001_initial', '2026-11-24 07:11:46.092070'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-24 07:11:46.116454'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-24 07:11:46.134959'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-24 07:11:46.263936'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-24 07:11:46.389313'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-24 07:11:46.416862'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-24 07:11:46.432941'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-24 07:11:46.550597'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-24 07:11:46.563670'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-24 07:11:46.577459'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-24 07:11:46.601306'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-24 07:11:46.628400'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-24 07:11:46.655818'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-24 07:11:46.676822'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-24 07:11:46.702495'),
(18, 'portfolio', '0001_initial', '2026-11-24 07:11:46.862476'),
(19, 'sessions', '0001_initial', '2026-11-24 07:11:46.932646');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('wq3ltf2zxz5b3j29jkld10u83ccawknz', '.eJxVjEsOwiAUAO_y1oZA-Xfp3jOQBw-kaiAp7cp4d9OkC93OTOYNAfethn3kNSwEMwi4_LKI6ZnbIeiB7d5Z6m1bl8iOhJ12sFun_Lqe7d-g4qgwgzEpKYzkMBapiWtHaLNAid5OklAYFbXlRM65IkxM0iqvfZmMJJ14hs8X_zM4Nw:1xVldu:6SiFjGZioDHRWMY3ks-jfTAgtS_9_qdMVBtpmKzqAAQ', '2026-12-08 08:12:46.598278');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_contactmessage`
--

CREATE TABLE `portfolio_contactmessage` (
  `id` bigint(20) NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(254) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_read` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio_contactmessage`
--

INSERT INTO `portfolio_contactmessage` (`id`, `name`, `email`, `subject`, `message`, `created_at`, `is_read`) VALUES
(1, 'Antonio Jose De Araujo', '25008antoniojosedearaujo@gmail.com', 'HALO TREBALHO', 'MAI ITA BA KAMPUS', '2026-11-24 08:43:50.844157', 0),
(2, 'TONISIO LOBO', 'tonisiodossatoslobo@gmail.com', 'HALO TREBALHO', 'mai ita ba iha campus', '2026-11-26 16:17:00.368335', 0);

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_education`
--

CREATE TABLE `portfolio_education` (
  `id` bigint(20) NOT NULL,
  `institution` varchar(200) NOT NULL,
  `level` varchar(100) NOT NULL,
  `start_year` int(10) UNSIGNED NOT NULL CHECK (`start_year` >= 0),
  `end_year` int(10) UNSIGNED DEFAULT NULL CHECK (`end_year` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio_education`
--

INSERT INTO `portfolio_education` (`id`, `institution`, `level`, `start_year`, `end_year`) VALUES
(1, 'UNIVERSIDADE NASIONAL TIMOR LOROSA\'E UNTL.', 'UNIVERSITARIU', 2025, 2030);

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_experience`
--

CREATE TABLE `portfolio_experience` (
  `id` bigint(20) NOT NULL,
  `company` varchar(200) NOT NULL,
  `position` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio_experience`
--

INSERT INTO `portfolio_experience` (`id`, `company`, `position`, `start_date`, `end_date`, `description`) VALUES
(1, 'TWCD/CJMA', 'Manorin Lian Ingles', '2023-11-21', '2024-12-01', 'Hanorin lian Ingles ba estudante sira iha nivel báziku to\'o intermediate. Responsabilidade inklui prepara planu aula, hanorin grammar, vocabulary, speaking no listening, no halo avaliasaun regulár atu haree progresu estudante sira.');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_profile`
--

CREATE TABLE `portfolio_profile` (
  `id` bigint(20) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL,
  `intro` longtext NOT NULL,
  `biography` longtext NOT NULL,
  `birth_date` date DEFAULT NULL,
  `address` varchar(200) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `about` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio_profile`
--

INSERT INTO `portfolio_profile` (`id`, `full_name`, `photo`, `title`, `intro`, `biography`, `birth_date`, `address`, `email`, `phone`, `about`) VALUES
(2, 'Antonio Jose De Araujo', 'profile/ANTO.png', 'ESTUDANTE', 'Hau estudante Informátika ne\'ebé gosta dezenvolve website no sistema ho Python Django no MySQL.', 'Hau naran ANTONIO JOSE DE ARAUJO, estudante iha área Informátika. Hau interese ba dezenvolvimentu web, database no teknolojia IoT. Durante estudu, hau hala\'o ona projetu hirak hanesan sistema apotik, sistema irigasaun IoT, no website portofóliu ne\'e. Hau gosta aprende teknolojia foun no servisu hamutuk ho ema seluk.', '2004-09-10', 'EDI GOULOLO', '25008antoniojosedearaujo@gmail.com', '73970982', 'Hau ema ne\'ebé dixiplinadu, gosta rezolve problema liuhosi kódigu, no hakarak sai programadór profisionál iha futuru.');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_project`
--

CREATE TABLE `portfolio_project` (
  `id` bigint(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) NOT NULL,
  `technologies` varchar(250) NOT NULL,
  `link` varchar(200) NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio_project`
--

INSERT INTO `portfolio_project` (`id`, `name`, `description`, `image`, `technologies`, `link`, `created_at`) VALUES
(1, 'DJANGO', 'Atu kria apliksaun sira liu husi DJANGO', '', 'Python, Django, MySQL, Bootstrap', '', '2026-11-24 09:18:56.026019');

-- --------------------------------------------------------

--
-- Table structure for table `portfolio_skill`
--

CREATE TABLE `portfolio_skill` (
  `id` bigint(20) NOT NULL,
  `name` varchar(80) NOT NULL,
  `level` smallint(5) UNSIGNED NOT NULL CHECK (`level` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio_skill`
--

INSERT INTO `portfolio_skill` (`id`, `name`, `level`) VALUES
(1, 'Skills teknolojia  Name	Level Python	80 Django	75 HTML	90 CSS	85 JavaScript	65 B', 50);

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
-- Indexes for table `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_education`
--
ALTER TABLE `portfolio_education`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_project`
--
ALTER TABLE `portfolio_project`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `portfolio_education`
--
ALTER TABLE `portfolio_education`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `portfolio_project`
--
ALTER TABLE `portfolio_project`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
