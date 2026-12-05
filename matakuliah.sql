-- Nama : Muhammad Alfa Risqi
-- NIM  : 252520014
-- Kelas: TI.B

-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Des 2026 pada 09.54
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_praktikum`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `matakuliah`
--

CREATE TABLE `matakuliah` (
  `kode_mk` varchar(10) NOT NULL COMMENT 'contoh IF101',
  `nama_mk` varchar(100) NOT NULL COMMENT 'Nama mata kuliah',
  `sks` int(4) NOT NULL COMMENT 'bernilai 1-4',
  `semester` int(8) NOT NULL COMMENT 'bernilai 1-8',
  `jenis` enum('wajib','pilihan') NOT NULL COMMENT 'Jenis mata kuliah',
  `dosen_pengampu` varchar(50) NOT NULL COMMENT 'Nama dosen'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `matakuliah`
--

INSERT INTO `matakuliah` (`kode_mk`, `nama_mk`, `sks`, `semester`, `jenis`, `dosen_pengampu`) VALUES
('IF101', 'Algoritma dan Pemrograman', 3, 1, 'wajib', 'Pak Rudi'),
('IF102', 'Matematika Diskrit', 3, 1, 'wajib', 'Bu Sari'),
('IF103', 'Pengantar Teknologi Informasi', 2, 1, 'pilihan', 'Pak Hadi'),
('IF201', 'Struktur Data', 3, 2, 'wajib', 'Pak Rudi'),
('IF202', 'Basis Data', 4, 2, 'wajib', 'Bu Dewi'),
('IF203', 'Desain Web', 2, 2, 'pilihan', 'Pak Hadi'),
('IF301', 'Pemrograman Web', 3, 3, 'wajib', 'Bu Dewi'),
('IF302', 'Jaringan Komputer', 3, 3, 'wajib', 'Pak Budi');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`kode_mk`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;