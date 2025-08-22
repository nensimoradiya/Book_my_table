-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 11, 2024 at 12:24 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fosdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `ID` int(11) NOT NULL,
  `AdminName` varchar(45) DEFAULT NULL,
  `UserName` varchar(45) DEFAULT NULL,
  `MobileNumber` bigint(11) DEFAULT NULL,
  `Email` varchar(120) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `UserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`) VALUES
(1, 'Harsh Desai', 'Chirag', 1234567890, 'jagatiyachirag786@gmail.com', '4297f44b13955235245b2497399d7a93', '2021-03-06 07:16:39');

-- --------------------------------------------------------

--
-- Table structure for table `tblcategory`
--

CREATE TABLE `tblcategory` (
  `ID` int(5) NOT NULL,
  `CategoryName` varchar(120) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcategory`
--

INSERT INTO `tblcategory` (`ID`, `CategoryName`, `CreationDate`) VALUES
(19, 'Classic Grill', '2024-01-01 11:56:37'),
(20, 'Premium Grill', '2024-01-01 11:58:08'),
(21, 'Flavors Grill', '2024-01-01 11:58:24'),
(22, 'Square Sandwiches', '2024-01-01 11:59:58'),
(23, 'Quesadilla', '2024-01-01 12:00:16'),
(24, 'Garlic Bread', '2024-01-01 12:00:53'),
(25, 'Premium Burger', '2024-01-01 12:01:20'),
(26, 'French Fry', '2024-01-01 12:01:32'),
(27, 'Shots', '2024-01-01 12:01:52'),
(28, 'Mojito`s', '2024-01-01 12:02:03'),
(29, 'Chocolate Shake', '2024-01-01 12:02:21'),
(30, 'Unique Mocktails', '2024-01-01 12:02:43'),
(31, 'Fruit Shake', '2024-01-01 12:03:00'),
(32, 'Fruit Juice', '2024-01-01 12:03:15'),
(33, '3 Layer Fruit Drink', '2024-01-01 12:03:35'),
(34, 'Hot', '2024-01-01 12:03:40'),
(35, 'Cold', '2024-01-01 12:03:44'),
(36, 'Beverages', '2024-01-01 12:03:56');

-- --------------------------------------------------------

--
-- Table structure for table `tblfood`
--

CREATE TABLE `tblfood` (
  `ID` int(10) NOT NULL,
  `CategoryName` varchar(120) DEFAULT NULL,
  `ItemName` varchar(120) DEFAULT NULL,
  `ItemPrice` varchar(120) DEFAULT NULL,
  `ItemDes` varchar(500) DEFAULT NULL,
  `Image` varchar(120) DEFAULT NULL,
  `ItemQty` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblfood`
--

INSERT INTO `tblfood` (`ID`, `CategoryName`, `ItemName`, `ItemPrice`, `ItemDes`, `Image`, `ItemQty`) VALUES
(23, 'Classic Grill', 'Veg. Cheese Grill', '199.00', '(3 Layer)                    	', '997cff09ffb3fc26aab9f7f1d7f42b60.jpg', '50'),
(24, 'Classic Grill', 'Sp. Bombay Grill', '199.00', '(3 Layer)                        	', 'a14270c878d935d98c89fe84e34552a2.jpg', '50'),
(25, 'Classic Grill', 'Veg. Paneer Grill', '199.00', '(3 Layer)                        	                  	', '4637acb54d561c988ddbd4cc3ff9f9c6.jpg', '50'),
(26, 'Classic Grill', 'Veg. Club Grill', '199.00', '                                                 	', 'e73d76f1c3107b472a51cf76d59c8c5fjpeg', '50'),
(27, 'Flavors Grill', 'Paneer Tandoori', '199.00', '(3 Layer)                         	', '69dae48a64976ca7483e1e9d50ee7f13.jpg', '50'),
(28, 'Flavors Grill', 'Paneer Makhni', '199.00', '                                  (3 Layer)               	', '1d5247e8857917622d22ad28d0cefc3ejpeg', '50');

-- --------------------------------------------------------

--
-- Table structure for table `tblfoodtracking`
--

CREATE TABLE `tblfoodtracking` (
  `ID` int(10) NOT NULL,
  `OrderId` char(50) DEFAULT NULL,
  `remark` varchar(200) DEFAULT NULL,
  `status` char(50) DEFAULT NULL,
  `StatusDate` timestamp NULL DEFAULT current_timestamp(),
  `OrderCanclledByUser` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblfoodtracking`
--

INSERT INTO `tblfoodtracking` (`ID`, `OrderId`, `remark`, `status`, `StatusDate`, `OrderCanclledByUser`) VALUES
(13, '441555481', 'i am sure, this order is cancal.', 'Order Cancelled', '2021-05-19 19:02:25', 1),
(15, '441555481', '!!', 'Order Cancelled', '2021-05-19 19:03:22', 1),
(21, '173339331', 'test', 'Order Confirmed', '2021-05-22 12:12:08', NULL),
(22, '230967559', 'test', 'Order Confirmed', '2021-05-22 12:15:11', NULL),
(23, '699466969', 'Food Being Prepared', 'Food being Prepared', '2023-12-14 11:12:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblorderaddresses`
--

CREATE TABLE `tblorderaddresses` (
  `ID` int(11) NOT NULL,
  `UserId` char(100) DEFAULT NULL,
  `Ordernumber` char(100) DEFAULT NULL,
  `Flatnobuldngno` varchar(255) DEFAULT NULL,
  `StreetName` varchar(255) DEFAULT NULL,
  `Area` varchar(255) DEFAULT NULL,
  `Landmark` varchar(255) DEFAULT NULL,
  `City` varchar(255) DEFAULT NULL,
  `OrderTime` timestamp NOT NULL DEFAULT current_timestamp(),
  `OrderFinalStatus` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblorderaddresses`
--

INSERT INTO `tblorderaddresses` (`ID`, `UserId`, `Ordernumber`, `Flatnobuldngno`, `StreetName`, `Area`, `Landmark`, `City`, `OrderTime`, `OrderFinalStatus`) VALUES
(5, '6', '441555481', 'B-908,', 'Test App,', 'Old Kosad,', 'near Demo Road,', 'Surat', '2021-05-19 18:58:45', 'Order Cancelled'),
(6, '7', '699466969', '789, demo App,', 'demo,', 'puna,', 'test road,', 'Mumbai', '2021-05-20 14:57:49', 'Food being Prepared'),
(7, '8', '651539244', '654, Mamta', 'Park soc,', 'dharmanagar', 'raod', 'Puna', '2021-05-20 15:07:23', 'Food being Prepared'),
(8, '9', '647546853', '985-demo App,', 'steet-g', 'demotest', '', 'Surat', '2021-05-20 15:53:40', 'Food Pickup'),
(9, '6', '512142442', '987-test App,', 'demo.', 'ring road', '', 'Surat', '2021-05-20 16:41:06', 'Food Delivered'),
(10, '6', '947142953', '987-test App,', 'demo,', 'ring road', '', 'Surat', '2021-05-20 17:12:07', 'Food Pickup'),
(12, '6', '314977436', '654-test', 'demo', 'testdemo', '', 'Surat', '2021-05-22 11:47:23', NULL),
(13, '6', '173339331', '101-test', 'demo', 'test', '', 'surat', '2021-05-22 12:10:19', 'Order Confirmed'),
(14, '6', '230967559', 'test', 'test', 'test', '', 'surat', '2021-05-22 12:14:33', 'Order Confirmed'),
(15, '11', '619237557', 'xyz', 'xyz', 'xyz', 'yx', 'sdv', '2024-01-01 11:42:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblorders`
--

CREATE TABLE `tblorders` (
  `ID` int(11) NOT NULL,
  `UserId` char(10) DEFAULT NULL,
  `FoodId` char(10) DEFAULT NULL,
  `IsOrderPlaced` int(11) DEFAULT NULL,
  `OrderNumber` char(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblorders`
--

INSERT INTO `tblorders` (`ID`, `UserId`, `FoodId`, `IsOrderPlaced`, `OrderNumber`) VALUES
(9, '6', '17', 1, '441555481'),
(10, '7', '4', 1, '699466969'),
(11, '8', '21', 1, '651539244'),
(12, '9', '8', 1, '647546853'),
(13, '6', '22', 1, '512142442'),
(14, '6', '7', 1, '512142442'),
(15, '6', '19', 1, '512142442'),
(16, '6', '21', 1, '512142442'),
(17, '6', '13', 1, '512142442'),
(18, '6', '20', 1, '947142953'),
(19, '6', '22', 1, '947142953'),
(20, '6', '1', 1, '227140703'),
(24, '6', '15', 1, '173339331'),
(25, '6', '2', 1, '230967559'),
(26, '11', '21', 1, '619237557');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `ID` int(10) NOT NULL,
  `FirstName` varchar(45) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Email` varchar(120) DEFAULT NULL,
  `MobileNumber` bigint(11) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `RegDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `FirstName`, `LastName`, `Email`, `MobileNumber`, `Password`, `RegDate`) VALUES
(6, 'Test', 'User', 'testuser1@gmail.com', 9876543210, '41da76f0fc3ec62a6939e634bfb6a342', '2021-05-19 16:05:14'),
(7, 'test1', 'user1', 'test1user1@gmail.com', 6549873210, '165b2023b1d710fa52f09675e9e721a4', '2021-05-20 14:55:31'),
(8, 'test2', 'user2', 'test2user2@gmail.com', 9854975132, '05d5be1c4748d10220c7d62a46ac8ea8', '2021-05-20 15:05:50'),
(9, 'test3', 'user3', 'test3user3@gmail.com', 9879561321, 'f3baeae46897699368a3ae8370749132', '2021-05-20 15:31:24'),
(10, 'demo', 'test', 'demotest@gmail.com', 6543219870, '4297f44b13955235245b2497399d7a93', '2021-05-21 14:21:57'),
(11, 'Test', 'Test', 'test@gmail.com', 8787878787, '4297f44b13955235245b2497399d7a93', '2024-01-01 11:23:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblcategory`
--
ALTER TABLE `tblcategory`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblfood`
--
ALTER TABLE `tblfood`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblfoodtracking`
--
ALTER TABLE `tblfoodtracking`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblorderaddresses`
--
ALTER TABLE `tblorderaddresses`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `UserId` (`UserId`,`Ordernumber`);

--
-- Indexes for table `tblorders`
--
ALTER TABLE `tblorders`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `UserId` (`UserId`,`FoodId`,`OrderNumber`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblcategory`
--
ALTER TABLE `tblcategory`
  MODIFY `ID` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `tblfood`
--
ALTER TABLE `tblfood`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `tblfoodtracking`
--
ALTER TABLE `tblfoodtracking`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tblorderaddresses`
--
ALTER TABLE `tblorderaddresses`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tblorders`
--
ALTER TABLE `tblorders`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
