-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 14 Des 2024 pada 18.11
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kai`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `admin_nama` varchar(255) NOT NULL,
  `admin_username` varchar(255) NOT NULL,
  `admin_password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`admin_id`, `admin_nama`, `admin_username`, `admin_password`) VALUES
(1, 'Widya', 'wiwid', 'wiwid123');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwalkai`
--

CREATE TABLE `jadwalkai` (
  `id_berangkat` int(11) NOT NULL,
  `stasiunasal` varchar(50) NOT NULL,
  `stasiuntujuan` varchar(50) NOT NULL,
  `kelas` varchar(50) NOT NULL,
  `namakereta` varchar(50) NOT NULL,
  `berangkat` varchar(50) NOT NULL,
  `harga` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jadwalkai`
--

INSERT INTO `jadwalkai` (`id_berangkat`, `stasiunasal`, `stasiuntujuan`, `kelas`, `namakereta`, `berangkat`, `harga`) VALUES
(1, 'TEBING TINGGI', 'BANDAR TINGGI', 'U68 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '08:00', 5000),
(2, 'TEBING TINGGI', 'TANJUNG GADING', 'U68 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '08:00', 5000),
(3, 'TEBING TINGGI', 'LALANG', 'U68 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '08:00', 5000),
(4, 'BANDAR TINGGI', 'TANJUNG GADING', 'U68 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '08:24', 5000),
(5, 'BANDAR TINGGI', 'LALANG', 'U68 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '08:24', 5000),
(6, 'TANJUNG GADING', 'LALANG', 'U68 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '08:41', 5000),
(7, 'LALANG', 'TANJUNG GADING', 'U67 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '10:05', 5000),
(8, 'LALANG', 'BANDAR TINGGI', 'U67 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '10:05', 5000),
(9, 'LALANG', 'TEBING TINGGI', 'U67 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '10:05', 5000),
(10, 'TANJUNG GADING', 'BANDAR TINGGI', 'U67 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '10:31', 5000),
(11, 'TANJUNG GADING', 'TEBING TINGGI', 'U67 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '10:31', 5000),
(12, 'BANDAR TINGGI', 'TEBING TINGGI', 'U67 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '10:49', 5000),
(13, 'TEBING TINGGI', 'BANDAR TINGGI', 'U70 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '11:45', 5000),
(14, 'TEBING TINGGI', 'TANJUNG GADING', 'U70 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '11:45', 5000),
(15, 'TEBING TINGGI', 'LALANG', 'U70 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '11:45', 5000),
(16, 'BANDAR TINGGI', 'TANJUNG GADING', 'U70 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '12:09', 5000),
(17, 'BANDAR TINGGI', 'LALANG', 'U70 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '12:09', 5000),
(18, 'TANJUNG GADING', 'LALANG', 'U70 Relasi Tebing Tinggi – Lalang', 'Datuk Belambangan', '12:26', 5000),
(19, 'LALANG', 'TANJUNG GADING', 'U69 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '13:05', 5000),
(20, 'LALANG', 'BANDAR TINGGI', 'U69 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '13:05', 5000),
(21, 'LALANG', 'TEBING TINGGI', 'U69 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '13:05', 5000),
(22, 'TANJUNG GADING', 'BANDAR TINGGI', 'U69 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '13:31', 5000),
(23, 'TANJUNG GADING', 'TEBING TINGGI', 'U69 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '13:31', 5000),
(24, 'BANDAR TINGGI', 'TEBING TINGGI', 'U69 Relasi Lalang – Tebing Tinggi', 'Datuk Belambangan', '13:48', 5000),
(25, 'SIANTAR', 'DOLOK MERANGIR', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(26, 'SIANTAR', 'BAJA LINGGEI', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(27, 'SIANTAR', 'TEBING TINGGI', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(28, 'SIANTAR', 'RAMPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(29, 'SIANTAR', 'LIDAH TANAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(30, 'SIANTAR', 'PERBAUNGAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(31, 'SIANTAR', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(32, 'SIANTAR', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(33, 'SIANTAR', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(34, 'SIANTAR', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(35, 'SIANTAR', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:10', 22000),
(36, 'DOLOK MERANGIR', 'BAJAJ LINGGIE', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(37, 'DOLOK MERANGIR', 'TEBING TINGGI', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(38, 'DOLOK MERANGIR', 'RAMPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(39, 'DOLOK MERANGIR', 'LIDAH TANAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(40, 'DOLOK MERANGIR', 'PERBAUNGAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(41, 'DOLOK MERANGIR', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(42, 'DOLOK MERANGIR', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(43, 'DOLOK MERANGIR', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(44, 'DOLOK MERANGIR', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(45, 'DOLOK MERANGIR', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:33', 22000),
(46, 'BAJA LINGGIE', 'TEBING TINGGI', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(47, 'BAJA LINGGIE', 'RAMPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(48, 'BAJA LINGGIE', 'LIDAH TANAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(49, 'BAJA LINGGIE', 'PERBAUNGAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(50, 'BAJA LINGGIE', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(51, 'BAJA LINGGIE', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(52, 'BAJA LINGGIE', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(53, 'BAJA LINGGIE', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(54, 'BAJA LINGGIE', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '15:49', 22000),
(55, 'TEBING TINGGI', 'RAMPPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(56, 'TEBING TINGGI', 'LIDAH TANAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(57, 'TEBING TINGGI', 'PERBAUNGAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(58, 'TEBING TINGGI', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(59, 'TEBING TINGGI', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(60, 'TEBING TINGGI', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(61, 'TEBING TINGGI', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(62, 'TEBING TINGGI', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:09', 22000),
(63, 'RAMPAH', 'LIDAH TANAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(64, 'RAMPAH', 'PERBAUNGAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(65, 'RAMPAH', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(66, 'RAMPAH', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(67, 'RAMPAH', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(68, 'RAMPAH', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(69, 'RAMPAH', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '16:19', 22000),
(70, 'LIDAH TANAH', 'PERBAUNGAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:03', 22000),
(71, 'LIDAH TANAH', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:03', 22000),
(72, 'LIDAH TANAH', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:03', 22000),
(73, 'LIDAH TANAH', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:03', 22000),
(74, 'LIDAH TANAH', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:03', 22000),
(75, 'LIDAH TANAH', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:03', 22000),
(76, 'PERBAUNGAN', 'LUBUK PAKAM', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:17', 22000),
(77, 'PERBAUNGAN', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:17', 22000),
(78, 'PERBAUNGAN', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:17', 22000),
(79, 'PERBAUNGAN', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:17', 22000),
(80, 'PERBAUNGAN', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:17', 22000),
(81, 'LUBUK PAKAM', 'ARASKABU', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:35', 22000),
(82, 'LUBUK PAKAM', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:35', 22000),
(83, 'LUBUK PAKAM', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:35', 22000),
(84, 'LUBUK PAKAM', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:35', 22000),
(85, 'ARASKABU', 'BATANG KUIS', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:50', 22000),
(86, 'ARASKABU', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:50', 22000),
(87, 'ARASKABU', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:50', 22000),
(88, 'BATANG KUIS', 'BANDAR KALIPAH', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:59', 22000),
(89, 'BATANG KUIS', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '17:59', 22000),
(90, 'BANDAR KALIPAH', 'MEDAN', 'U79 Relasi Siantar – Medan', 'Siantar Ekspres', '18:10', 22000),
(91, 'MEDAN', 'BANDAR KALIPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(92, 'MEDAN', 'BATANG KUIS', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(93, 'MEDAN', 'ARASKABU', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(94, 'MEDAN', 'LUBUK PAKAM', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(95, 'MEDAN', 'PERBAUNGAN', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(96, 'MEDAN', 'RAMPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(97, 'MEDAN', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(98, 'MEDAN', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(99, 'MEDAN', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(100, 'MEDAN', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(101, 'BANDAR KALIPAH', 'BATANG KUIS', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(102, 'BANDAR KALIPAH', 'ARASKABU', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(103, 'BANDAR KALIPAH', 'LUBUK PAKAM', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(104, 'BANDAR KALIPAH', 'PERBAUNGAN', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(105, 'BANDAR KALIPAH', 'RAMPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(106, 'BANDAR KALIPAH', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(107, 'BANDAR KALIPAH', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(108, 'BANDAR KALIPAH', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(109, 'BANDAR KALIPAH', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(110, 'BATANG KUIS', 'ARASKABU', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(111, 'BATANG KUIS', 'LUBUK PAKAM', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(112, 'BATANG KUIS', 'PERBAUNGAN', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(113, 'BATANG KUIS', 'RAMPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(114, 'BATANG KUIS', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(115, 'BATANG KUIS', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(116, 'BATANG KUIS', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(117, 'BATANG KUIS', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(118, 'ARASKABU', 'LUBUK PAKAM', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(119, 'ARASKABU', 'PERBAUNGAN', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(120, 'ARASKABU', 'RAMPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(121, 'ARASKABU', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(122, 'ARASKABU', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(123, 'ARASKABU', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(124, 'ARASKABU', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(125, 'LUBUK PAKAM', 'PERBAUNGAN', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(126, 'LUBUK PAKAM', 'RAMPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(127, 'LUBUK PAKAM', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(128, 'LUBUK PAKAM', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(129, 'LUBUK PAKAM', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(130, 'LUBUK PAKAM', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(131, 'PERBAUNGAN', 'RAMPAH', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(132, 'PERBAUNGAN', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(133, 'PERBAUNGAN', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(134, 'PERBAUNGAN', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(135, 'PERBAUNGAN', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(136, 'RAMPAH', 'TEBING TINGGI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(137, 'RAMPAH', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(138, 'RAMPAH', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(139, 'RAMPAH', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(140, 'TEBING TINGGI', 'BAJA LINGGEI', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:23', 22000),
(141, 'TEBING TINGGI', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:23', 22000),
(142, 'TEBING TINGGI', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:23', 22000),
(143, 'BAJA LINGGEI', 'DOLOK MERANGIR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:46', 22000),
(144, 'BAJA LINGGEI', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:46', 22000),
(145, 'DOLOK MERANGIR', 'SIANTAR', 'U80 Relasi Medan – Siantar', 'Siantar Ekspres', '22:56', 22000),
(146, 'SIANTAR', 'DOLOK MERANGIR', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(147, 'SIANTAR', 'BAJA LINGGEI', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(148, 'SIANTAR', 'TEBING TINGGI', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(149, 'SIANTAR', 'RAMPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(150, 'SIANTAR', 'LIDAH TANAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(151, 'SIANTAR', 'PERBAUNGAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(152, 'SIANTAR', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(153, 'SIANTAR', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(154, 'SIANTAR', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(155, 'SIANTAR', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(156, 'SIANTAR', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '06:40', 22000),
(157, 'DOLOK MERANGIR', 'BAJAJ LINGGIE', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(158, 'DOLOK MERANGIR', 'TEBING TINGGI', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(159, 'DOLOK MERANGIR', 'RAMPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(160, 'DOLOK MERANGIR', 'LIDAH TANAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(161, 'DOLOK MERANGIR', 'PERBAUNGAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(162, 'DOLOK MERANGIR', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(163, 'DOLOK MERANGIR', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(164, 'DOLOK MERANGIR', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(165, 'DOLOK MERANGIR', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(166, 'DOLOK MERANGIR', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:03', 22000),
(167, 'BAJA LINGGIE', 'TEBING TINGGI', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(168, 'BAJA LINGGIE', 'RAMPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(169, 'BAJA LINGGIE', 'LIDAH TANAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(170, 'BAJA LINGGIE', 'PERBAUNGAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(171, 'BAJA LINGGIE', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(172, 'BAJA LINGGIE', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(173, 'BAJA LINGGIE', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(174, 'BAJA LINGGIE', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(175, 'BAJA LINGGIE', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:13', 22000),
(176, 'TEBING TINGGI', 'RAMPPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(177, 'TEBING TINGGI', 'LIDAH TANAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(178, 'TEBING TINGGI', 'PERBAUNGAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(179, 'TEBING TINGGI', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(180, 'TEBING TINGGI', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(181, 'TEBING TINGGI', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(182, 'TEBING TINGGI', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(183, 'TEBING TINGGI', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:38', 22000),
(184, 'RAMPPAH', 'LIDAH TANAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(185, 'RAMPPAH', 'PERBAUNGAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(186, 'RAMPPAH', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(187, 'RAMPPAH', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(188, 'RAMPPAH', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(189, 'RAMPPAH', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(190, 'RAMPPAH', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '07:59', 22000),
(191, 'LIDAH TANAH', 'PERBAUNGAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:24', 22000),
(192, 'LIDAH TANAH', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:24', 22000),
(193, 'LIDAH TANAH', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:24', 22000),
(194, 'LIDAH TANAH', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:24', 22000),
(195, 'LIDAH TANAH', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:24', 22000),
(196, 'LIDAH TANAH', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:24', 22000),
(197, 'PERBAUNGAN', 'LUBUK PAKAM', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:36', 22000),
(198, 'PERBAUNGAN', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:36', 22000),
(199, 'PERBAUNGAN', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:36', 22000),
(200, 'PERBAUNGAN', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:36', 22000),
(201, 'PERBAUNGAN', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:36', 22000),
(202, 'LUBUK PAKAM', 'ARASKABU', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:49', 22000),
(203, 'LUBUK PAKAM', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:49', 22000),
(204, 'LUBUK PAKAM', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:49', 22000),
(205, 'LUBUK PAKAM', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:49', 22000),
(206, 'ARASKABU', 'BATANG KUIS', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:59', 22000),
(207, 'ARASKABU', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:59', 22000),
(208, 'ARASKABU', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '08:59', 22000),
(209, 'BATANG KUIS', 'BANDAR KALIPAH', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '09:18', 22000),
(210, 'BATANG KUIS', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '09:18', 22000),
(211, 'BANDAR KALIPAH', 'MEDAN', 'U77 Relasi Siantar – Medan', 'Siantar Ekspres', '09:28', 22000),
(212, 'MEDAN', 'BANDAR KALIPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(213, 'MEDAN', 'BATANG KUIS', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(214, 'MEDAN', 'ARASKABU', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(215, 'MEDAN', 'LUBUK PAKAM', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(216, 'MEDAN', 'PERBAUNGAN', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(217, 'MEDAN', 'RAMPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(218, 'MEDAN', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(219, 'MEDAN', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(220, 'MEDAN', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(221, 'MEDAN', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:35', 22000),
(222, 'BANDAR KALIPAH', 'BATANG KUIS', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(223, 'BANDAR KALIPAH', 'ARASKABU', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(224, 'BANDAR KALIPAH', 'LUBUK PAKAM', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(225, 'BANDAR KALIPAH', 'PERBAUNGAN', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(226, 'BANDAR KALIPAH', 'RAMPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(227, 'BANDAR KALIPAH', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(228, 'BANDAR KALIPAH', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(229, 'BANDAR KALIPAH', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(230, 'BANDAR KALIPAH', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '20:50', 22000),
(231, 'BATANG KUIS', 'ARASKABU', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(232, 'BATANG KUIS', 'LUBUK PAKAM', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(233, 'BATANG KUIS', 'PERBAUNGAN', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(234, 'BATANG KUIS', 'RAMPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(235, 'BATANG KUIS', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(236, 'BATANG KUIS', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(237, 'BATANG KUIS', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(238, 'BATANG KUIS', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:00', 22000),
(239, 'ARASKABU', 'LUBUK PAKAM', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(240, 'ARASKABU', 'PERBAUNGAN', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(241, 'ARASKABU', 'RAMPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(242, 'ARASKABU', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(243, 'ARASKABU', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(244, 'ARASKABU', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(245, 'ARASKABU', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:11', 22000),
(246, 'LUBUK PAKAM', 'PERBAUNGAN', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(247, 'LUBUK PAKAM', 'RAMPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(248, 'LUBUK PAKAM', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(249, 'LUBUK PAKAM', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(250, 'LUBUK PAKAM', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(251, 'LUBUK PAKAM', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:22', 22000),
(252, 'PERBAUNGAN', 'RAMPAH', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(253, 'PERBAUNGAN', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(254, 'PERBAUNGAN', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(255, 'PERBAUNGAN', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(256, 'PERBAUNGAN', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '21:34', 22000),
(257, 'RAMPAH', 'TEBING TINGGI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(258, 'RAMPAH', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(259, 'RAMPAH', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(260, 'RAMPAH', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:00', 22000),
(261, 'TEBING TINGGI', 'BAJA LINGGEI', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:23', 22000),
(262, 'TEBING TINGGI', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:23', 22000),
(263, 'TEBING TINGGI', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:23', 22000),
(264, 'BAJA LINGGEI', 'DOLOK MERANGIR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:46', 22000),
(265, 'BAJA LINGGEI', 'SIANTAR', 'U78 Relasi Medan – Siantar', 'Siantar Ekspres', '22:46', 22000),
(266, 'DOLOK MERANGIR	', 'SIANTAR	', 'U78 Relasi Medan – Siantar	', 'Siantar Ekspres	', '22:56	', 22000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pemesanan`
--

CREATE TABLE `pemesanan` (
  `pemesanan_id` int(11) NOT NULL,
  `stasiunasal` varchar(50) NOT NULL,
  `stasiuntujuan` varchar(50) NOT NULL,
  `kelas` varchar(50) NOT NULL,
  `namakereta` varchar(50) NOT NULL,
  `berangkat` varchar(50) NOT NULL,
  `harga` varchar(50) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nomor` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Widya Wulandari', 'widyawulandari341@gmail.com', '$2y$10$nZYZTzcP7wiAIYOjtMX1QOEbUQ2PSmeLmuWX2qWyeqwRAxF6E9okC', '2024-12-14 13:12:07'),
(2, 'Azzahra Safitri', 'azzahrasaf1911@gmail.com', '$2y$10$3z9xyvP2UHkQw3wIuJjHdecLjQXQ70NBToVVyhFMry9REFsp47e9q', '2024-12-14 16:15:36'),
(5, 'Natasha Septi', 'natsep65@gmail.com', '$2y$10$aBXUwx42kkxaVWIvons3eeHDbQIkkw1AbsN7OK3rPdMLVFXYbCQua', '2024-12-14 16:28:47');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indeks untuk tabel `jadwalkai`
--
ALTER TABLE `jadwalkai`
  ADD PRIMARY KEY (`id_berangkat`);

--
-- Indeks untuk tabel `pemesanan`
--
ALTER TABLE `pemesanan`
  ADD PRIMARY KEY (`pemesanan_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `pemesanan`
--
ALTER TABLE `pemesanan`
  MODIFY `pemesanan_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
