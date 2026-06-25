-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 25, 2026 at 09:10 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_simulasi_pbo_trpl1a_naella`
--

-- --------------------------------------------------------

--
-- Table structure for table `tabel_perawatan`
--

CREATE TABLE `tabel_perawatan` (
  `id_rawat` int NOT NULL,
  `nama_pasien` varchar(100) NOT NULL,
  `asal_rujukan` varchar(100) NOT NULL,
  `durasi_hari` int NOT NULL,
  `biaya_kamar_dasar` decimal(10,2) NOT NULL,
  `kategori_pasien` enum('Umum','BPJS','AsuransiSwasta') NOT NULL,
  `pilihan_kelas` varchar(20) DEFAULT NULL,
  `lokasi_bangsal` varchar(50) DEFAULT NULL,
  `no_peserta_bpjs` varchar(30) DEFAULT NULL,
  `faskes_tingkat_1` varchar(100) DEFAULT NULL,
  `no_polis_swasta` varchar(30) DEFAULT NULL,
  `nama_provider` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tabel_perawatan`
--

INSERT INTO `tabel_perawatan` (`id_rawat`, `nama_pasien`, `asal_rujukan`, `durasi_hari`, `biaya_kamar_dasar`, `kategori_pasien`, `pilihan_kelas`, `lokasi_bangsal`, `no_peserta_bpjs`, `faskes_tingkat_1`, `no_polis_swasta`, `nama_provider`) VALUES
(1, 'Budi Santoso', 'Puskesmas Cilacap Utara', 5, 200000.00, 'Umum', 'Kelas 1', 'Bangsal Mawar', NULL, NULL, NULL, NULL),
(2, 'Siti Aminah', 'Klinik Pratama Sehat', 3, 150000.00, 'Umum', 'Kelas 2', 'Bangsal Melati', NULL, NULL, NULL, NULL),
(3, 'Joko Widodo', 'Mandiri / Datang Sendiri', 7, 350000.00, 'Umum', 'VIP', 'Paviliun Garuda', NULL, NULL, NULL, NULL),
(4, 'Rini Astuti', 'Puskesmas Jeruklegi', 4, 200000.00, 'Umum', 'Kelas 1', 'Bangsal Mawar', NULL, NULL, NULL, NULL),
(5, 'Dewi Lestari', 'Klinik Utama Medika', 2, 150000.00, 'Umum', 'Kelas 2', 'Bangsal Melati', NULL, NULL, NULL, NULL),
(6, 'Ahmad Fauzi', 'Mandiri / Datang Sendiri', 6, 350000.00, 'Umum', 'VIP', 'Paviliun Garuda', NULL, NULL, NULL, NULL),
(7, 'Slamet Riyadi', 'Puskesmas Kesugihan', 4, 100000.00, 'Umum', 'Kelas 3', 'Bangsal Dahlia', NULL, NULL, NULL, NULL),
(8, 'Andi Wijaya', 'Puskesmas Cilacap Tengah', 4, 150000.00, 'BPJS', NULL, NULL, '0001234567890', 'Puskesmas Cilacap Tengah', NULL, NULL),
(9, 'Sri Wahyuni', 'Klinik Asy-Syifa', 5, 150000.00, 'BPJS', NULL, NULL, '0001234567891', 'Klinik Asy-Syifa', NULL, NULL),
(10, 'Eko Prasetyo', 'Puskesmas Adipala', 3, 100000.00, 'BPJS', NULL, NULL, '0001234567892', 'Puskesmas Adipala', NULL, NULL),
(11, 'Siti Fatimah', 'Klinik Muhammadiyah', 6, 200000.00, 'BPJS', NULL, NULL, '0001234567893', 'Klinik Muhammadiyah', NULL, NULL),
(12, 'Bambang Hermawan', 'Puskesmas Maos', 7, 100000.00, 'BPJS', NULL, NULL, '0001234567894', 'Puskesmas Maos', NULL, NULL),
(13, 'Rina Diana', 'Klinik Sehat Sentosa', 3, 150000.00, 'BPJS', NULL, NULL, '0001234567895', 'Klinik Sehat Sentosa', NULL, NULL),
(14, 'Hendra Wijaya', 'Puskesmas Sampang', 5, 200000.00, 'BPJS', NULL, NULL, '0001234567896', 'Puskesmas Sampang', NULL, NULL),
(15, 'Michael Chandra', 'RS Hermina', 3, 500000.00, 'AsuransiSwasta', NULL, NULL, NULL, NULL, 'POL-9988771', 'Prudential'),
(16, 'Jessica Amelia', 'Klinik Internasional', 4, 500000.00, 'AsuransiSwasta', NULL, NULL, NULL, NULL, 'POL-9988772', 'Allianz'),
(17, 'David Sitorus', 'Mandiri / Datang Sendiri', 5, 750000.00, 'AsuransiSwasta', NULL, NULL, NULL, NULL, 'POL-9988773', 'AIA Insurance'),
(18, 'Diana Putri', 'RS Siloam', 2, 500000.00, 'AsuransiSwasta', NULL, NULL, NULL, NULL, 'POL-9988774', 'Prudential'),
(19, 'Kevin Sanjaya', 'Klinik Utama Medika', 6, 750000.00, 'AsuransiSwasta', NULL, NULL, NULL, NULL, 'POL-9988775', 'AXA Mandiri'),
(20, 'Citra Kirana', 'RS Elisabeth', 4, 500000.00, 'AsuransiSwasta', NULL, NULL, NULL, NULL, 'POL-9988776', 'Allianz');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tabel_perawatan`
--
ALTER TABLE `tabel_perawatan`
  ADD PRIMARY KEY (`id_rawat`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tabel_perawatan`
--
ALTER TABLE `tabel_perawatan`
  MODIFY `id_rawat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
