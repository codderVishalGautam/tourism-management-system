-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 06, 2025 at 10:34 PM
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
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"trav_db\",\"table\":\"tbl_addpkg\"},{\"db\":\"trav_db\",\"table\":\"tbl_userbooking\"},{\"db\":\"trav_db\",\"table\":\"tbl_blog\"},{\"db\":\"trav_db\",\"table\":\"trav_login\"},{\"db\":\"trav_db\",\"table\":\"tbl_complain\"},{\"db\":\"trav_db\",\"table\":\"tbl_feedback\"},{\"db\":\"trav_db\",\"table\":\"trav_registration\"},{\"db\":\"trav_db\",\"table\":\"tbl_enquiry\"},{\"db\":\"trav_db\",\"table\":\"tbl_events\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2025-08-06 20:33:51', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `trav_db`
--
CREATE DATABASE IF NOT EXISTS `trav_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `trav_db`;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_addpkg`
--

CREATE TABLE `tbl_addpkg` (
  `Sno_` int(11) NOT NULL,
  `pkg_id` varchar(30) NOT NULL,
  `destination` varchar(100) NOT NULL,
  `pkg_rate` varchar(20) NOT NULL,
  `duration` varchar(30) NOT NULL,
  `pkg_desc` varchar(300) NOT NULL,
  `pkg_photo` varchar(100) NOT NULL,
  `add_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_addpkg`
--

INSERT INTO `tbl_addpkg` (`Sno_`, `pkg_id`, `destination`, `pkg_rate`, `duration`, `pkg_desc`, `pkg_photo`, `add_on`) VALUES
(2, 'PKG001', 'Manali, Himachal Pradesh', '18999', '5 Days', 'Explore the snow-capped mountains, rivers, and adventure sports of Manali.', 'p1.avif', '2025-08-06 20:27:50');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_blog`
--

CREATE TABLE `tbl_blog` (
  `blogid` int(11) NOT NULL,
  `userId` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL,
  `travel_date` varchar(60) NOT NULL,
  `title` varchar(500) NOT NULL,
  `content` varchar(10000) NOT NULL,
  `photo_file` varchar(500) NOT NULL,
  `written_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_blog`
--

INSERT INTO `tbl_blog` (`blogid`, `userId`, `location`, `travel_date`, `title`, `content`, `photo_file`, `written_on`) VALUES
(1, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@32850dff', '2025-08-04 11:02:40'),
(2, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@5df0d907', '2025-08-04 11:07:57'),
(3, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@5c32fd7f', '2025-08-04 11:08:13'),
(4, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@69675837', '2025-08-04 11:08:25'),
(5, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@7cdbc759', '2025-08-04 11:08:28'),
(6, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@7a0d4558', '2025-08-04 11:08:32'),
(7, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@6b6d627', '2025-08-04 11:08:42'),
(8, 'vishal@gmail.com', 'agra', '2025-08-03', 'Taj', 'csfwfew dvdv vfv', 'org.springframework.web.multipart.commons.CommonsMultipartFile@3ea56a08', '2025-08-04 11:09:11'),
(9, 'egffgrgf@gmail.com', 'fefew', '2025-08-06', 'dwdwqd', 'wdwdw', 'satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-06 12:00:59'),
(10, 'egffgrgf@gmail.com', 'fefew', '2025-08-06', 'dwdwqd', 'wdwdw', 'satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-06 12:03:12'),
(11, 'egffgrgf@gmail.com', 'fefew', '2025-08-06', 'dwdwqd', 'wdwdw', 'satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-06 12:03:15'),
(12, 'egffgrgf@gmail.com', 'agra', '2025-08-06', 'fefewfew', 'fefewfewf', 'satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-06 12:09:27'),
(13, 'egffgrgf@gmail.com', 'fefew', '2025-08-06', 'dwd', 'dwd', 'satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-06 12:28:16');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_complain`
--

CREATE TABLE `tbl_complain` (
  `cid` int(11) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `complain_msg` varchar(500) NOT NULL,
  `cdt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_complain`
--

INSERT INTO `tbl_complain` (`cid`, `userid`, `subject`, `complain_msg`, `cdt`) VALUES
(1, 'egffgrgf@gmail.com', 'hii', 'fijdyfgewf wefg8ewfew8ygf', '2025-08-06 11:26:14'),
(2, 'egffgrgf@gmail.com', 'hlo', 'fernjoferfrehfre', '2025-08-06 11:26:52');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_enquiry`
--

CREATE TABLE `tbl_enquiry` (
  `enquiryid` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `emailId` varchar(100) NOT NULL,
  `mob_no` varchar(16) NOT NULL,
  `query_msg` varchar(500) NOT NULL,
  `enquiry_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_enquiry`
--

INSERT INTO `tbl_enquiry` (`enquiryid`, `name`, `emailId`, `mob_no`, `query_msg`, `enquiry_dt`) VALUES
(1, 'Yogesh Chaudhary', 'vehesec839@ethsms.com', '1234567890', 'qsdfgswtd ewgfyew fhgef fewhfew newuifew fej', '2025-08-01 15:27:06'),
(2, 'Nitin ', 'yagabif426@finfave.com', '1234567890', 'kfger jgbrejg fjbejffebfjfbbe fbehbffbhfbbfhb bfehb', '2025-08-02 05:57:38'),
(3, 'YOGESH CHAUDHARY', 'yagabif426@finfave.com', '08126207246', 'derweew', '2025-08-06 13:55:14'),
(4, 'YOGESH CHAUDHARY', 'yagabif426@finfave.com', '08126207246', 'derweew', '2025-08-06 13:56:21'),
(5, 'YOGESH CHAUDHARY', 'yagabif426@finfave.com', '08126207246', 'derweew', '2025-08-06 13:57:38');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_events`
--

CREATE TABLE `tbl_events` (
  `eventId` int(11) NOT NULL,
  `notification` varchar(300) NOT NULL,
  `saved_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_events`
--

INSERT INTO `tbl_events` (`eventId`, `notification`, `saved_on`) VALUES
(2, 'Hello', '2025-08-01 14:05:27'),
(3, 'effwefef', '2025-08-04 19:00:37');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `fid` int(11) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `feed_msg` varchar(500) NOT NULL,
  `fdt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`fid`, `userid`, `title`, `feed_msg`, `fdt`) VALUES
(1, 'ada@gmail.com', 'sorry', 'dcdfidgsyfgfgvch chewvfyge hicevyf', '0000-00-00 00:00:00'),
(2, 'egffgrgf@gmail.com', '', '', '2025-08-06 11:09:58'),
(3, 'egffgrgf@gmail.com', '', '', '2025-08-06 11:27:56'),
(4, 'egffgrgf@gmail.com', '', '', '2025-08-06 11:28:18'),
(5, 'egffgrgf@gmail.com', '', '', '2025-08-06 11:29:19'),
(6, 'egffgrgf@gmail.com', '', '', '2025-08-06 11:31:46');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_userbooking`
--

CREATE TABLE `tbl_userbooking` (
  `userbookingid` int(11) NOT NULL,
  `pkg_id` varchar(100) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `start_date` varchar(50) NOT NULL,
  `adults` int(100) NOT NULL,
  `remark` varchar(500) NOT NULL,
  `book_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_userbooking`
--

INSERT INTO `tbl_userbooking` (`userbookingid`, `pkg_id`, `userid`, `start_date`, `adults`, `remark`, `book_on`) VALUES
(1, 'fef', 'egffgrgf@gmail.com', '2025-08-06', 12, 'bdewgydfw', '2025-08-06 13:37:56');

-- --------------------------------------------------------

--
-- Table structure for table `trav_login`
--

CREATE TABLE `trav_login` (
  `userId` varchar(100) NOT NULL,
  `pass` varchar(100) NOT NULL,
  `userType` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trav_login`
--

INSERT INTO `trav_login` (`userId`, `pass`, `userType`) VALUES
('admin@gmail.com', '345', 'ADMIN'),
('vishal@gmail.com', '567', 'USER'),
('egffgrgf@gmail.com', 'bcd', 'USER'),
('djwudhw@gmail.com', '3456', 'USER');

-- --------------------------------------------------------

--
-- Table structure for table `trav_registration`
--

CREATE TABLE `trav_registration` (
  `name` varchar(60) NOT NULL,
  `emailId` varchar(100) NOT NULL,
  `mobno` varchar(16) NOT NULL,
  `Gender` varchar(20) NOT NULL,
  `state` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `pincode` int(20) NOT NULL,
  `f_Location` varchar(200) NOT NULL,
  `image` varchar(300) NOT NULL,
  `registration_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trav_registration`
--

INSERT INTO `trav_registration` (`name`, `emailId`, `mobno`, `Gender`, `state`, `address`, `pincode`, `f_Location`, `image`, `registration_dt`) VALUES
('YOGESH CHAUDHARY', 'djwudhw@gmail.com', '08126207246', 'Male', 'Uttar Pradesh', 'New Mau\r\nWe', 282005, 'Historical Place', 'y9a56l_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-06 17:39:43'),
('ravi', 'effer@gmail.com', '42175547889', 'Male', 'mp', 'dedf3e', 123213, 'Holy Place', '64YHlD_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-04 19:13:31'),
('YOGESH CHAUDHARY', 'egffgrgf@gmail.com', '08126207246', 'Male', 'Uttar Pradesh', 'New Mau\r\nWe', 282005, 'Cold Place', '5Fue6n_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-05 20:01:40'),
('YOGESH CHAUDHARY', 'gauti@gmail.com', '08126207246', 'Male', 'Uttar Pradesh', 'New Mau\r\nWe', 282005, 'Valley', 'cEg65h_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-05 17:55:01'),
('gautam jaat', 'jaat@gmail.com', '5678904356', 'Male', 'up', 'jaat land', 123456, 'Cold Place', 'nYL7kl_Wallpaper.jpg', '2025-08-05 17:50:33'),
('nitin solanki', 'ns@gmail.com', '9411670000', 'Male', 'up', 'jaatland', 909087, 'Valley', 'EGGEcU_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-05 17:44:55'),
('YOGESH CHAUDHARY', 'yc@gmail.com', '08126207246', 'Male', 'Uttar Pradesh', 'New Mau\r\nWe', 282005, 'Historical Place', 'tW9dX6_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-08-05 18:12:26'),
('YOGESH CHAUDHARY', 'yogeshc@gmail.com', '08126207246', 'Male', 'Uttar Pradesh', 'New Mau\r\nWe', 282005, 'Historical Place', 'zqe236_satoru-gojo-amoled-3840x2160-16769.jpg', '2025-07-30 17:46:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_addpkg`
--
ALTER TABLE `tbl_addpkg`
  ADD PRIMARY KEY (`Sno_`);

--
-- Indexes for table `tbl_blog`
--
ALTER TABLE `tbl_blog`
  ADD PRIMARY KEY (`blogid`);

--
-- Indexes for table `tbl_complain`
--
ALTER TABLE `tbl_complain`
  ADD PRIMARY KEY (`cid`);

--
-- Indexes for table `tbl_enquiry`
--
ALTER TABLE `tbl_enquiry`
  ADD PRIMARY KEY (`enquiryid`);

--
-- Indexes for table `tbl_events`
--
ALTER TABLE `tbl_events`
  ADD PRIMARY KEY (`eventId`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`fid`);

--
-- Indexes for table `tbl_userbooking`
--
ALTER TABLE `tbl_userbooking`
  ADD PRIMARY KEY (`userbookingid`);

--
-- Indexes for table `trav_registration`
--
ALTER TABLE `trav_registration`
  ADD PRIMARY KEY (`emailId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_addpkg`
--
ALTER TABLE `tbl_addpkg`
  MODIFY `Sno_` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_blog`
--
ALTER TABLE `tbl_blog`
  MODIFY `blogid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_complain`
--
ALTER TABLE `tbl_complain`
  MODIFY `cid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_enquiry`
--
ALTER TABLE `tbl_enquiry`
  MODIFY `enquiryid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_events`
--
ALTER TABLE `tbl_events`
  MODIFY `eventId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_userbooking`
--
ALTER TABLE `tbl_userbooking`
  MODIFY `userbookingid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `trav_table`
--
CREATE DATABASE IF NOT EXISTS `trav_table` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `trav_table`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
