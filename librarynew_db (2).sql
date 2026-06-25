-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 25, 2026 at 08:53 AM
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
-- Database: `librarynew_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `adminID` varchar(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`adminID`, `username`, `password`) VALUES
('ADM-0001', 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `bookID` varchar(10) NOT NULL,
  `isbn` varchar(20) NOT NULL,
  `title` varchar(100) NOT NULL,
  `author` varchar(100) NOT NULL,
  `publisher` varchar(100) NOT NULL,
  `genre` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` varchar(20) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`bookID`, `isbn`, `title`, `author`, `publisher`, `genre`, `price`, `status`) VALUES
('BK-0002', '978-0-20-131650-3', 'The Pragmatic Programmer', 'David Thomas', 'Addison-Wesley', 'Technology', 89.90, 'Available'),
('BK-0003', '978-0-06-112008-4', 'To Kill a Mockingbird', 'Harper Lee', 'HarperCollins', 'Fiction', 35.00, 'Available'),
('BK-0004', '9764435672', 'KOREAN STUDY 01', 'Han byeok', 'Khybe', 'Education', 30.00, 'Available'),
('BK-0005', '1234857438291', 'Arkitek jalanan', 'teme', 'lestari', 'Non-Fiction', 38.00, 'Available'),
('BK-0006', '344-459-4567-9-9', 'Roses', 'anjell', 'Sinuraz Enterprise', 'Fiction', 40.00, 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `book_loan`
--

CREATE TABLE `book_loan` (
  `loanID` varchar(10) NOT NULL,
  `bookID` varchar(10) NOT NULL,
  `borrowerID` varchar(10) NOT NULL,
  `borrowDate` date NOT NULL,
  `dueDate` date NOT NULL,
  `returnDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_loan`
--

INSERT INTO `book_loan` (`loanID`, `bookID`, `borrowerID`, `borrowDate`, `dueDate`, `returnDate`) VALUES
('LN-0005', 'BK-0002', 'USR-0003', '2026-06-14', '2026-06-17', '2026-06-14'),
('LN-0006', 'BK-0005', 'USR-0004', '2026-06-15', '2026-06-16', '2026-06-30'),
('LN-0008', 'BK-0002', 'USR-0002', '2026-06-23', '2026-06-25', '2026-06-23'),
('LN-0009', 'BK-0004', 'USR-0004', '2026-06-23', '2026-06-24', '2026-06-23'),
('LN-0010', 'BK-0004', 'USR-0003', '2026-06-23', '2026-07-15', '2026-06-23'),
('LN-0011', 'BK-0005', 'USR-0003', '2026-06-23', '2026-06-24', '2026-07-03');

-- --------------------------------------------------------

--
-- Table structure for table `borrower`
--

CREATE TABLE `borrower` (
  `borrowerID` varchar(10) NOT NULL,
  `borrowerName` varchar(100) NOT NULL,
  `ic` varchar(20) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `borrower`
--

INSERT INTO `borrower` (`borrowerID`, `borrowerName`, `ic`, `phone`, `address`) VALUES
('USR-0002', 'Siti Nurhaliza', '020202-14-5678', '0198765432', 'No 5, Jalan Melati, Kemaman'),
('USR-0003', 'Aini', '098237123', '12345654321', 'Kajang'),
('USR-0004', 'Erra', '0319349201', '01927391391', 'Pahang');

-- --------------------------------------------------------

--
-- Table structure for table `penalty`
--

CREATE TABLE `penalty` (
  `penaltyID` varchar(10) NOT NULL,
  `loanID` varchar(10) NOT NULL,
  `penaltyType` varchar(30) NOT NULL,
  `penaltySubType` varchar(50) DEFAULT NULL,
  `daysLate` int(11) DEFAULT 0,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(20) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penalty`
--

INSERT INTO `penalty` (`penaltyID`, `loanID`, `penaltyType`, `penaltySubType`, `daysLate`, `amount`, `status`) VALUES
('PN-0004', 'LN-0005', 'Buku Hilang', 'Buku Hilang', 0, 89.90, 'Paid'),
('PN-0008', 'LN-0008', 'Buku Rosak', 'Rosak Teruk', 0, 10.00, 'Pending'),
('PN-0009', 'LN-0009', 'Buku Hilang', 'Buku Hilang', 0, 30.00, 'Pending'),
('PN-0010', 'LN-0010', 'Buku Rosak', 'Buku Hilang', 0, 30.00, 'Paid'),
('PN-0011', 'LN-0011', 'Lewat Pulang', '9 hari lewat', 9, 9.00, 'Pending'),
('PN-0012', 'LN-0011', 'Buku Rosak', 'Rosak Sederhana', 0, 5.00, 'Pending');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`adminID`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`bookID`);

--
-- Indexes for table `book_loan`
--
ALTER TABLE `book_loan`
  ADD PRIMARY KEY (`loanID`),
  ADD KEY `bookID` (`bookID`),
  ADD KEY `borrowerID` (`borrowerID`);

--
-- Indexes for table `borrower`
--
ALTER TABLE `borrower`
  ADD PRIMARY KEY (`borrowerID`);

--
-- Indexes for table `penalty`
--
ALTER TABLE `penalty`
  ADD PRIMARY KEY (`penaltyID`),
  ADD KEY `loanID` (`loanID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `book_loan`
--
ALTER TABLE `book_loan`
  ADD CONSTRAINT `book_loan_ibfk_1` FOREIGN KEY (`bookID`) REFERENCES `book` (`bookID`),
  ADD CONSTRAINT `book_loan_ibfk_2` FOREIGN KEY (`borrowerID`) REFERENCES `borrower` (`borrowerID`);

--
-- Constraints for table `penalty`
--
ALTER TABLE `penalty`
  ADD CONSTRAINT `penalty_ibfk_1` FOREIGN KEY (`loanID`) REFERENCES `book_loan` (`loanID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
