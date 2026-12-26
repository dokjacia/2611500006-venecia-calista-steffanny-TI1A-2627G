-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 14, 2026 at 01:31 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pwd_2611500006`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kontak_2611500006`
--

CREATE TABLE `tbl_kontak_2611500006` (
  `id` int NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `semester` tinyint NOT NULL,
  `tanggal` date NOT NULL,
  `jenis_pesan` varchar(20) NOT NULL,
  `minat` varchar(50) NOT NULL,
  `prodi` varchar(2) NOT NULL,
  `pesan` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_kontak_2611500006`
--

INSERT INTO `tbl_kontak_2611500006` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
(1, 'vicimika', 'mika@gmail.com', 4, '2026-11-22', 'saran', 'css', 'TI', 'mikaa my biniii'),
(2, 'budi', 'budi@gmail.com', 1, '2026-11-22', 'saran', 'css', 'TI', 'testt'),
(3, 'kim dokja', 'kimdokja550@gmail.com', 2, '2026-02-15', 'saran', 'CSS', 'TI', 'cerita sangat bagus tapi jangan koma lagi plis'),
(5, 'hatsune miku', 'mikuchan.dev39@gmail.com', 4, '2026-03-09', 'saran', 'CSS', 'TI', 'Jangan stres kalau kodingan masih error atau layout CSS-nya berantakan! Anggap saja lagi latihan vokal—kalau nadanya fals, tinggal di-tuning lagi pelan-pelan sampai harmonis.'),
(6, 'vicimika', 'mika@gmail.com', 4, '2026-11-22', 'pertanyaan', 'HTML', 'TI', 'mikaa my biniii'),
(7, 'khatina', 'tinatinut@gmail.com', 8, '2026-12-14', 'pertanyaan', 'HTML', 'TI', 'gacha'),
(8, 'andi', 'andi@gmail.com', 3, '2026-12-21', 'saran', 'HTML', 'SI', 'data tambahan P15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_kontak_2611500006`
--
ALTER TABLE `tbl_kontak_2611500006`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_kontak_2611500006`
--
ALTER TABLE `tbl_kontak_2611500006`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
