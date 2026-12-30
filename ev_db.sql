-- phpMyAdmin SQL Dump
-- version 4.1.14
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Jan 11, 2024 at 11:27 AM
-- Server version: 5.6.17
-- PHP Version: 5.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `ev_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking_tb`
--

CREATE TABLE IF NOT EXISTS `booking_tb` (
  `b_id` int(11) NOT NULL AUTO_INCREMENT,
  `s_id` int(11) NOT NULL,
  `r_id` int(11) NOT NULL,
  `cat_id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `u_smartcard` varchar(50) NOT NULL,
  `b_date` datetime NOT NULL,
  `b_starttime` varchar(50) NOT NULL,
  `b_endtime` varchar(50) NOT NULL,
  `b_totaltime` varchar(50) NOT NULL,
  `b_totalamount` bigint(20) NOT NULL,
  `b_status` enum('Pending','Confirm','Complete','Cancel') NOT NULL,
  `b_cdate` datetime NOT NULL,
  `b_udate` datetime NOT NULL,
  `b_wallet` double NOT NULL,
  `b_leftwallet` double NOT NULL,
  PRIMARY KEY (`b_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `booking_tb`
--

INSERT INTO `booking_tb` (`b_id`, `s_id`, `r_id`, `cat_id`, `c_id`, `u_id`, `u_smartcard`, `b_date`, `b_starttime`, `b_endtime`, `b_totaltime`, `b_totalamount`, `b_status`, `b_cdate`, `b_udate`, `b_wallet`, `b_leftwallet`) VALUES
(1, 2, 2, 2, 3, 1, '0002399863', '2024-01-11 18:51:00', '15:53', '15:55', '2', 10, 'Complete', '2024-01-11 15:51:16', '2024-01-11 15:55:09', 150, 140);

-- --------------------------------------------------------

--
-- Table structure for table `category_tb`
--

CREATE TABLE IF NOT EXISTS `category_tb` (
  `cat_id` int(11) NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(20) NOT NULL,
  `cat_image` varchar(100) NOT NULL,
  `cat_status` enum('Active','Deactive') NOT NULL,
  `cat_cdate` datetime NOT NULL,
  `cat_udate` datetime NOT NULL,
  PRIMARY KEY (`cat_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `category_tb`
--

INSERT INTO `category_tb` (`cat_id`, `cat_name`, `cat_image`, `cat_status`, `cat_cdate`, `cat_udate`) VALUES
(1, 'Two - Wheeler', 'Two-wheeler_U61tg9V.jpg', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(2, 'SUV', 'suv1_bKONCkh.jpeg', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(4, 'Sedan', 'sedan-2 (2)_kVuEwMr.jpeg', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37');

-- --------------------------------------------------------

--
-- Table structure for table `connector_tb`
--

CREATE TABLE IF NOT EXISTS `connector_tb` (
  `c_id` int(11) NOT NULL AUTO_INCREMENT,
  `c_name` varchar(20) NOT NULL,
  `c_image` varchar(100) NOT NULL,
  `c_volt` varchar(50) NOT NULL,
  `c_status` enum('Active','Deactive') NOT NULL,
  `c_cdate` datetime NOT NULL,
  `c_udate` datetime NOT NULL,
  PRIMARY KEY (`c_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `connector_tb`
--

INSERT INTO `connector_tb` (`c_id`, `c_name`, `c_image`, `c_volt`, `c_status`, `c_cdate`, `c_udate`) VALUES
(1, 'Type-1', 'Type1_DUQQSVe.png', '2kw TO 34kw - AC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(2, 'Type-2', 'Type2_yTdtUny.png', '2kw TO 34kw - AC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(3, 'GB/T - AC', 'GBT-AC.png', '2kw TO 34kw - AC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(4, 'Tesla', 'Tesla.png', '2kw TO 34kw - AC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(5, 'CCS1', 'CCS1_Gli7xQb.png', '50kw TO 150kw - DC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(6, 'CCS2', 'CCS2_Ng8sbU0.png', '50kw TO 150kw - DC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(7, 'CHAdeMO', 'CHAdeMO.png', '50kw TO 150kw - DC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(8, 'GB/T - DC', 'GBT-DC.png', '50kw TO 150kw - DC', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37');

-- --------------------------------------------------------

--
-- Table structure for table `feedback_tb`
--

CREATE TABLE IF NOT EXISTS `feedback_tb` (
  `f_id` int(11) NOT NULL AUTO_INCREMENT,
  `f_name` varchar(20) NOT NULL,
  `f_contact` bigint(20) NOT NULL,
  `f_message` text NOT NULL,
  `f_status` enum('Show','Hide') NOT NULL,
  `f_cdate` datetime NOT NULL,
  `f_udate` datetime NOT NULL,
  PRIMARY KEY (`f_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `feedback_tb`
--

INSERT INTO `feedback_tb` (`f_id`, `f_name`, `f_contact`, `f_message`, `f_status`, `f_cdate`, `f_udate`) VALUES
(1, 'Khushbu', 9537433214, 'EV Charge Mate Company has made my life so much easier with their superb service and support. Their communication is always refreshing and they will always been up to our expectations when it comes to quality and delivery of the projects.', 'Show', '2024-01-11 15:30:12', '2024-01-11 15:30:29');

-- --------------------------------------------------------

--
-- Table structure for table `login_tb`
--

CREATE TABLE IF NOT EXISTS `login_tb` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL,
  `image` varchar(100) NOT NULL,
  `last_seen` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `login_tb`
--

INSERT INTO `login_tb` (`id`, `username`, `password`, `image`, `last_seen`) VALUES
(1, 'Admin', '12345', 'a.jpg', '2024-01-11 11:53:37'),
(2, 'Dhrupal', '12345', 'a.jpg', '2024-01-11 11:53:37');

-- --------------------------------------------------------

--
-- Table structure for table `rate_tb`
--

CREATE TABLE IF NOT EXISTS `rate_tb` (
  `r_id` int(11) NOT NULL AUTO_INCREMENT,
  `s_id` int(11) NOT NULL,
  `cat_id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `r_rate` double NOT NULL,
  `r_status` enum('Active','Deactive') NOT NULL,
  `r_cdate` datetime NOT NULL,
  `r_udate` datetime NOT NULL,
  PRIMARY KEY (`r_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `rate_tb`
--

INSERT INTO `rate_tb` (`r_id`, `s_id`, `cat_id`, `c_id`, `r_rate`, `r_status`, `r_cdate`, `r_udate`) VALUES
(1, 2, 1, 1, 2, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(2, 2, 2, 3, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(3, 3, 4, 6, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(4, 3, 2, 5, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(5, 4, 2, 8, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(6, 7, 1, 2, 2, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(7, 7, 2, 3, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(8, 8, 1, 1, 2, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(9, 8, 2, 6, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(10, 8, 4, 7, 5, 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37');

-- --------------------------------------------------------

--
-- Table structure for table `recharge_tb`
--

CREATE TABLE IF NOT EXISTS `recharge_tb` (
  `re_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_id` int(11) NOT NULL,
  `u_smartcard` varchar(20) NOT NULL,
  `re_amount` double NOT NULL,
  `re_status` enum('Active','Deactive') NOT NULL,
  `re_cdate` datetime NOT NULL,
  `re_udate` datetime NOT NULL,
  PRIMARY KEY (`re_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `recharge_tb`
--

INSERT INTO `recharge_tb` (`re_id`, `u_id`, `u_smartcard`, `re_amount`, `re_status`, `re_cdate`, `re_udate`) VALUES
(1, 1, '0002399863', 50, 'Active', '2024-01-11 15:38:33', '2024-01-11 15:39:33'),
(2, 1, '0002399863', 100, 'Active', '2024-01-11 15:39:46', '2024-01-11 15:39:46');

-- --------------------------------------------------------

--
-- Table structure for table `station_tb`
--

CREATE TABLE IF NOT EXISTS `station_tb` (
  `s_id` int(11) NOT NULL AUTO_INCREMENT,
  `s_name` varchar(200) NOT NULL,
  `s_contact` bigint(20) NOT NULL,
  `s_address` text NOT NULL,
  `s_ownername` varchar(100) NOT NULL,
  `s_image` varchar(100) NOT NULL,
  `s_details` text NOT NULL,
  `s_status` enum('Active','Deactive') NOT NULL,
  `s_cdate` datetime NOT NULL,
  `s_udate` datetime NOT NULL,
  PRIMARY KEY (`s_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=13 ;

--
-- Dumping data for table `station_tb`
--

INSERT INTO `station_tb` (`s_id`, `s_name`, `s_contact`, `s_address`, `s_ownername`, `s_image`, `s_details`, `s_status`, `s_cdate`, `s_udate`) VALUES
(2, 'Powergrid Electric Vehicle Charging Station', 7906001402, 'Shree Siddhi Vinayak Petroleum, Judges Bangla, Satya Marg, Bokadev, Bodakdev, Ahmedabad, Gujarat, 380054', 'Kirtan Patel ', 'station4.jpeg', 'DC - 1 Slots,\r\nGBT (Level 3) - 1 Slots (15 KW)', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(3, 'MobiLane Charging Station', 9773099324, 'beside Fire Station, Gujarat International Finance Tec-City, Gandhinagar, Gujarat 382355', 'Mr. Tapan Ray', 'station6.jpeg', 'Provide CCS port', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(4, 'Fairfield by marriott Ahmedabad', 7961566990, 'Ashram Rd, Satyawadi Society, Usmanpura, Ahmedabad, Gujarat, 380013, India', 'Mr.', 'station5.jpg', 'DC Charger by Tata Power EZ Charge app,\r\nCHAdeMO 1 Plug 25 kW,\r\nCCS/SAE 1 Plug 25 kW,\r\nType 2 1 Plug', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(7, 'Capital EV Gandhinagar', 7202038038, 'B-33, GIDC Electronic Estate, Sector 25, Gandhinagar, Gujarat 382024', 'Sanjay Patel', 'station2_fYioZtg.jpg', 'All type charger available', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(8, 'Tata Power Riya Autolink BokadElectric Vehicle Charging Station', 9223581898, 'SG highway, Ahmedabad, Gujarat, 380054', 'Mr. Ramesh Dorairajan', 'ev1_lVsjW4J.jpg', 'DC - 2 Slots,\r\nCHAdeMO (Level 3) - 1 Slots (25 KW),\r\nCCS2(V1) (Level 3) - 1 Slots (25 KW)', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(9, 'ChargePod Charging Station', 9874256385, 'The Landmark, Urjanagar 1, Kudasan, Gandhinagar, Gujarat 382421', 'Jay Oza', '20230311_212201.jpg', 'Type-2 Charger', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(10, 'Sai Electric Vehicle Charging Station', 8542567410, 'Hari Group, Kudasan Road, Gandhinagar, Gujarat 382421', 'Mr. Raj Patel', 'ev.png', 'CCS charger port', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(11, 'Charge And Drive Charging Station', 4620460046, '701, Sarkhej - Gandhinagar Hwy, Makarba, Ahmedabad, Gujarat 380051', 'Dhruv Prajapati', 'ev1.png', 'CHAdeMO-50.0 kW-Total 1, CCS-50.0 kW-Total 1', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37'),
(12, 'Gocharge Charging Station', 9879018558, ' Hotel Legend | Tarsali, Tarsali Bypass Bridge Between Kapurai, &, Tarsali, Vadodara, Gujarat 390009', 'Bakul Shah', 'ev01.png', 'CHAdeMO and CSS2 DC fast charger available', 'Active', '2024-01-11 11:53:37', '2024-01-11 11:53:37');

-- --------------------------------------------------------

--
-- Table structure for table `user_tb`
--

CREATE TABLE IF NOT EXISTS `user_tb` (
  `u_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_name` varchar(20) NOT NULL,
  `u_contact` bigint(20) NOT NULL,
  `u_address` text NOT NULL,
  `u_image` varchar(100) NOT NULL,
  `u_password` varchar(20) NOT NULL,
  `u_smartcard` varchar(20) NOT NULL,
  `u_wallet` double NOT NULL,
  `u_status` enum('Active','Deactive') NOT NULL,
  `u_cdate` datetime NOT NULL,
  `u_udate` datetime NOT NULL,
  PRIMARY KEY (`u_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `user_tb`
--

INSERT INTO `user_tb` (`u_id`, `u_name`, `u_contact`, `u_address`, `u_image`, `u_password`, `u_smartcard`, `u_wallet`, `u_status`, `u_cdate`, `u_udate`) VALUES
(1, 'Khushbu Patel', 9537433214, 'kudasan,Gandhinagar', 'Desert_LGjf4gk.jpg', '12345', '0002399863', 140, 'Active', '2024-01-11 15:35:04', '2024-01-11 15:55:51');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
