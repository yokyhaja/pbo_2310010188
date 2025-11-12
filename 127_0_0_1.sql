-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 12, 2025 at 04:49 PM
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
-- Database: `buku0188`
--
CREATE DATABASE IF NOT EXISTS `buku0188` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `buku0188`;

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

CREATE TABLE `buku` (
  `buku_isbn` varchar(20) NOT NULL,
  `buku_judul` varchar(255) DEFAULT NULL,
  `buku_tglterbit` date DEFAULT NULL,
  `buku_jmlhalaman` int(11) DEFAULT NULL,
  `buku_deskripsi` varchar(255) DEFAULT NULL,
  `buku_harga` int(11) DEFAULT NULL,
  `penerbit_id` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`buku_isbn`, `buku_judul`, `buku_tglterbit`, `buku_jmlhalaman`, `buku_deskripsi`, `buku_harga`, `penerbit_id`) VALUES
('222-34222-0', 'Panduan Corel Draw', '2020-03-15', 400, 'null', 55000, 'PB02'),
('222-34222-1', 'Belajar Photoshop', '2019-07-02', 400, 'null', 42000, 'PB01'),
('666-96771-0', 'Panduan Membangun Jaringan TCP/IP', '2016-08-02', 200, 'null', 60000, 'PB08'),
('666-96771-1', 'Implementasi TCP/IP di Linux', '2018-11-21', 230, 'null', 35000, 'PB08'),
('777-76723-0', 'Belajar PHP 8', '2020-05-02', 600, 'null', 95000, 'PB07'),
('777-76723-1', 'Aplikasi Web dan Python', '2019-08-01', 180, 'null', 38000, 'PB07'),
('777-76723-2', 'Internet Marketing', '2017-01-24', 150, 'null', 38500, 'PB07'),
('777-76723-3', 'Panduan Menjadi Youtuber', '2017-01-24', 243, 'null', 38500, 'PB07'),
('888-96771-3-0', 'Pemrograman Pascal', '2014-11-01', 350, 'null', 50000, 'PB06'),
('888-96771-3-1', 'Pemrograman Java', '2017-01-23', 450, 'null', 72000, 'PB06'),
('888-96771-3-2', 'Pemrograman C untuk Hardware', '2016-12-25', 398, 'null', 47000, 'PB05'),
('888-96771-3-3', 'Panduan C++', '2015-07-15', 490, 'null', 65000, 'PB06'),
('888-96771-3-4', 'Belajar Delphi', '2018-08-11', 328, 'null', 50000, 'PB05'),
('888-96771-3-5', 'Visual Basic', '2017-10-14', 250, 'null', 58000, 'PB02'),
('979-9646-9-0', 'Belajar SQL', '2019-10-12', 346, 'null', 45000, 'PB06'),
('979-9646-9-1', 'Panduan basis data', '2017-03-02', 257, 'null', 37000, 'PB01'),
('979-9646-9-2', 'Perancangan Sistem', '2017-09-20', 403, 'null', 37000, 'PB03'),
('979-9646-9-3', 'Membuat database dengan Microsoft Access', '2016-07-13', 480, 'null', 48500, 'PB06'),
('999-11555-2-0', 'Teknik Presentasi', '2018-11-23', 300, 'null', 57500, 'PB06'),
('999-11555-2-1', 'Tuntunan Praktis Menggunakan Microsoft Word 2010', '2019-12-01', 270, 'null', 60000, 'PB02');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `kategori_id` int(11) NOT NULL,
  `kategori_nama` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`kategori_id`, `kategori_nama`) VALUES
(1, 'Basis Data'),
(2, 'Desain Grafis'),
(3, 'Jaringan Komputer'),
(4, 'Pemrograman'),
(5, 'Web dan Internet'),
(6, 'Office Application');

-- --------------------------------------------------------

--
-- Table structure for table `linkkategori`
--

CREATE TABLE `linkkategori` (
  `buku_isbn` char(13) NOT NULL,
  `kategori_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `linkkategori`
--

INSERT INTO `linkkategori` (`buku_isbn`, `kategori_id`) VALUES
('222-34222-0', 2),
('222-34222-1', 2),
('666-96771-0', 3),
('666-96771-1', 3),
('777-76723-0', 4),
('777-76723-1', 4),
('777-76723-2', 5),
('777-76723-5-3', 5),
('888-96771-3-0', 4),
('888-96771-3-1', 4),
('888-96771-3-2', 4),
('888-96771-3-3', 4),
('888-96771-3-4', 4),
('888-96771-3-5', 4),
('979-96446-9-0', 1),
('979-96446-9-1', 1),
('979-96446-9-2', 1),
('979-96446-9-3', 1),
('999-11555-2-0', 6),
('999-11555-2-1', 6);

-- --------------------------------------------------------

--
-- Table structure for table `linkpengarang`
--

CREATE TABLE `linkpengarang` (
  `buku_isbn` char(13) NOT NULL,
  `pengarang_id` char(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `linkpengarang`
--

INSERT INTO `linkpengarang` (`buku_isbn`, `pengarang_id`) VALUES
('222-34222-0', 'ASW'),
('222-34222-1', 'DAR'),
('666-96771-0', 'DAR'),
('666-96771-1', 'DAR'),
('777-76723-0', 'ERD'),
('777-76723-1', 'HND'),
('777-76723-2', 'TTK'),
('777-76723-5-3', 'GZL'),
('888-96771-3-0', 'ERD'),
('888-96771-3-1', 'BRH'),
('888-96771-3-2', 'ERK'),
('888-96771-3-3', 'BRH'),
('888-96771-3-4', 'GZL'),
('888-96771-3-5', 'BRH'),
('979-96446-9-0', 'HNF'),
('979-96446-9-1', 'FDY'),
('979-96446-9-2', 'IHR'),
('979-96446-9-3', 'IGN'),
('999-11555-2-0', 'TTK'),
('999-11555-2-1', 'HND');

-- --------------------------------------------------------

--
-- Table structure for table `penerbit`
--

CREATE TABLE `penerbit` (
  `penerbit_id` char(4) NOT NULL,
  `penerbit_nama` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penerbit`
--

INSERT INTO `penerbit` (`penerbit_id`, `penerbit_nama`) VALUES
('PB01', 'Angkasa Raya'),
('PB02', 'Cahaya Ilmu Persada'),
('PB03', 'Sinar Ilmu Perkasa'),
('PB04', 'Intan'),
('PB05', 'Sinar Jaya'),
('PB06', 'Informatika Bandung'),
('PB07', 'Tiga Sekawan'),
('PB08', 'Cipta Ilmu');

-- --------------------------------------------------------

--
-- Table structure for table `pengarang`
--

CREATE TABLE `pengarang` (
  `pengarang_id` char(3) NOT NULL,
  `pengarang_nama` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengarang`
--

INSERT INTO `pengarang` (`pengarang_id`, `pengarang_nama`) VALUES
('ASW', 'Andi Setiawan'),
('BRH', 'Budi Raharjo'),
('BTO', 'Beni Tito'),
('DAR', 'Dewi Aulia Raharjo'),
('ERD', 'Erik Rusdianto'),
('ERK', 'E Rosdiana K'),
('FDY', 'Fredi Hidayat'),
('GZL', 'Abdul Ghozali'),
('HND', 'Hasanudin'),
('HNF', 'Ahmad Hanafi'),
('IGN', 'Iwan Gunardi'),
('IHR', 'Imam Herianti'),
('TTK', 'Totok Triwibowo');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`buku_isbn`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`kategori_id`);

--
-- Indexes for table `linkkategori`
--
ALTER TABLE `linkkategori`
  ADD PRIMARY KEY (`buku_isbn`,`kategori_id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Indexes for table `linkpengarang`
--
ALTER TABLE `linkpengarang`
  ADD PRIMARY KEY (`buku_isbn`,`pengarang_id`),
  ADD KEY `pengarang_id` (`pengarang_id`);

--
-- Indexes for table `penerbit`
--
ALTER TABLE `penerbit`
  ADD PRIMARY KEY (`penerbit_id`);

--
-- Indexes for table `pengarang`
--
ALTER TABLE `pengarang`
  ADD PRIMARY KEY (`pengarang_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `linkkategori`
--
ALTER TABLE `linkkategori`
  ADD CONSTRAINT `linkkategori_ibfk_1` FOREIGN KEY (`buku_isbn`) REFERENCES `buku0188` (`buku_isbn`),
  ADD CONSTRAINT `linkkategori_ibfk_2` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`kategori_id`);

--
-- Constraints for table `linkpengarang`
--
ALTER TABLE `linkpengarang`
  ADD CONSTRAINT `linkpengarang_ibfk_1` FOREIGN KEY (`buku_isbn`) REFERENCES `buku0188` (`buku_isbn`),
  ADD CONSTRAINT `linkpengarang_ibfk_2` FOREIGN KEY (`pengarang_id`) REFERENCES `pengarang` (`pengarang_id`);
--
-- Database: `buku0231`
--
CREATE DATABASE IF NOT EXISTS `buku0231` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `buku0231`;
--
-- Database: `data_mahasiswa`
--
CREATE DATABASE IF NOT EXISTS `data_mahasiswa` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `data_mahasiswa`;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int(11) NOT NULL,
  `npm` varchar(15) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `nama_panggilan` varchar(50) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `kelas` varchar(50) DEFAULT NULL,
  `mata_kuliah` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `npm`, `nama_lengkap`, `nama_panggilan`, `telepon`, `alamat`, `email`, `kelas`, `mata_kuliah`) VALUES
(11, '2310010188', 'Roky', 'oky', '082154613271', 'Jln.Adyaksa', 'rokisikan30@gmail.com', '4E', 'Teknik Informatika'),
(12, '2310072272', 'Siti Nazwa', 'Tina', '082452154354', 'Jln.Adyaksa', 'tina@gmail.com', '2D', 'Hukum'),
(13, '2310076534', 'Wahyu Fikriansyah', 'Wahyu', '08265242332', 'Jln.Adyaksa', 'wahyu@gmail.com', '4E', 'Tiknik Informatika'),
(14, '2318182928', 'Dhani', 'Paba', '081626262534', 'Jln.Adyaksa', 'dhani@gmail.com', '4E', 'Teknik Informatika'),
(15, '2319191828', 'SalsaNoverita', 'Salsa', '08252424232', 'Jln.Adyaksa', 'Salsa@gmail.com', '4A', 'Sistem Informasi');

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id` int(11) NOT NULL,
  `npm` varchar(15) NOT NULL,
  `nilai_harian` varchar(5) NOT NULL,
  `nilai_tugas` varchar(5) NOT NULL,
  `nilai_uts` varchar(5) NOT NULL,
  `nilai_uas` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id`, `npm`, `nilai_harian`, `nilai_tugas`, `nilai_uts`, `nilai_uas`) VALUES
(8, '2310010188', '85', '80', '87', '88'),
(9, '2310072272', '86', '85', '90', '91'),
(10, '2310076534', '79', '86', '85', '85'),
(11, '2318182928', '87', '87', '90', '89'),
(12, '2319191828', '75', '77', '87', '87');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `npm` (`npm`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_npm` (`npm`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `fk_npm_mahasiswa` FOREIGN KEY (`npm`) REFERENCES `mahasiswa` (`npm`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `db_latihan`
--
CREATE DATABASE IF NOT EXISTS `db_latihan` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_latihan`;

-- --------------------------------------------------------

--
-- Table structure for table `mhs`
--

CREATE TABLE `mhs` (
  `Nama` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Jurusan` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mhs`
--

INSERT INTO `mhs` (`Nama`, `Jurusan`) VALUES
('Roky', 'Ti');
--
-- Database: `db_mahasiswa`
--
CREATE DATABASE IF NOT EXISTS `db_mahasiswa` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_mahasiswa`;
--
-- Database: `db_pembangunan`
--
CREATE DATABASE IF NOT EXISTS `db_pembangunan` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_pembangunan`;
--
-- Database: `kepeg_0188`
--
CREATE DATABASE IF NOT EXISTS `kepeg_0188` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `kepeg_0188`;

-- --------------------------------------------------------

--
-- Table structure for table `biaya`
--

CREATE TABLE `biaya` (
  `nip` char(6) NOT NULL,
  `nama` varchar(40) DEFAULT NULL,
  `alamat` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `divisi`
--

CREATE TABLE `divisi` (
  `iddiv` char(3) NOT NULL,
  `nama` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `biaya`
--
ALTER TABLE `biaya`
  ADD PRIMARY KEY (`nip`);

--
-- Indexes for table `divisi`
--
ALTER TABLE `divisi`
  ADD PRIMARY KEY (`iddiv`);
--
-- Database: `mhsdb`
--
CREATE DATABASE IF NOT EXISTS `mhsdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `mhsdb`;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int(11) NOT NULL,
  `npm` varchar(15) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `nama_panggilan` varchar(50) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `kelas` varchar(50) DEFAULT NULL,
  `mata_kuliah` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `npm`, `nama_lengkap`, `nama_panggilan`, `telepon`, `alamat`, `email`, `kelas`, `mata_kuliah`) VALUES
(2, '2310010212', 'SUCI PERMATA INDAH', 'SUCI', '082102394857', 'Jl.Adyaksa No.2', 'SUCI_INDAH@gmail.com', '4E REG BANJARMASIN', 'PEMROGRAMAN VISUAL 2 PYTHON'),
(4, '2310010393', 'AZKYA RYZKINA', 'AZKYA', '082131313131', '24630001', 'azkya@gmail.com', '4D BANJARBARU', 'PEMROGRAMAN VISUAL 2 PYTHON'),
(6, '2310010231', 'Muhammad FADMO WIJAYA', 'WIJAYA', '083124568934', 'Jl.Adyaksa No.2', 'wijaya@gmail.com', '4E REG BANJARMASIN', 'PEMROGRAMAN VISUAL 2 PYTHON'),
(7, '2310010931', 'MUHAMMAD ANDI PRATAMA', 'ANDI', '083173268345', 'Jl. Salak N0.44', 'andipratama@gmail.com', '4A BANJARBARU', 'PERANCANGAN DATABASE'),
(9, '2310019211', 'FATMI WIDIYANTI', 'WIDIYA', '087715152556', 'Jl. Adyaksa No.2', 'Widiya_fatmi@gmail.com', '4B BANJAMASIN', 'JARINGAN KOMPUTER 2');

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id` int(11) NOT NULL,
  `npm` varchar(15) NOT NULL,
  `nilai_harian` varchar(5) NOT NULL,
  `nilai_tugas` varchar(5) NOT NULL,
  `nilai_uts` varchar(5) NOT NULL,
  `nilai_uas` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id`, `npm`, `nilai_harian`, `nilai_tugas`, `nilai_uts`, `nilai_uas`) VALUES
(1, '2310010212', '90', '85', '90', '95'),
(2, '2310010231', '90', '85', '90', '90'),
(3, '2310010393', '95', '90', '90', '90'),
(4, '2310010931', '98', '97', '80', '89'),
(5, '2310019211', '90', '80', '80', '90');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `npm` (`npm`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_npm` (`npm`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `fk_npm_mahasiswa` FOREIGN KEY (`npm`) REFERENCES `mahasiswa` (`npm`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `mhs_db`
--
CREATE DATABASE IF NOT EXISTS `mhs_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `mhs_db`;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiwa`
--

CREATE TABLE `mahasiwa` (
  `id` int(15) NOT NULL,
  `npm` varchar(25) NOT NULL,
  `nama_lengkap` varchar(25) NOT NULL,
  `nama_panggilan` varchar(20) NOT NULL,
  `telepon` varchar(20) NOT NULL,
  `alamat` varchar(25) NOT NULL,
  `email` varchar(25) NOT NULL,
  `kelas` varchar(25) NOT NULL,
  `mata_kuliah` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id` int(15) NOT NULL,
  `npm` varchar(20) NOT NULL,
  `nilai_harian` varchar(20) NOT NULL,
  `nilai_tugas` varchar(20) NOT NULL,
  `nilai_uts` varchar(20) NOT NULL,
  `nilai_uas` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mahasiwa`
--
ALTER TABLE `mahasiwa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id`);
--
-- Database: `pbo_2310010188`
--
CREATE DATABASE IF NOT EXISTS `pbo_2310010188` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pbo_2310010188`;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_pembangunan`
--

CREATE TABLE `jenis_pembangunan` (
  `id` int(10) NOT NULL,
  `kode_jenis` varchar(10) DEFAULT NULL,
  `nama_jenis` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` int(10) NOT NULL,
  `nm_kategori` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `program`
--

CREATE TABLE `program` (
  `id` int(10) NOT NULL,
  `nama_prog` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rencana_pembangunan`
--

CREATE TABLE `rencana_pembangunan` (
  `id` int(10) NOT NULL,
  `program_id` int(10) DEFAULT NULL,
  `jenis_id` int(10) DEFAULT NULL,
  `kategori_id` int(10) DEFAULT NULL,
  `lokasi` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `remember_token`) VALUES
(1, 'roky', 'roky2gmail.com', '123', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `rencana_pembangunan`
--
ALTER TABLE `rencana_pembangunan`
  ADD KEY `fk_program` (`program_id`),
  ADD KEY `fk_jenis` (`jenis_id`),
  ADD KEY `fk_kategori` (`kategori_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `rencana_pembangunan`
--
ALTER TABLE `rencana_pembangunan`
  ADD CONSTRAINT `fk_jenis` FOREIGN KEY (`jenis_id`) REFERENCES `jenis_pembangunan` (`id`),
  ADD CONSTRAINT `fk_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `fk_program` FOREIGN KEY (`program_id`) REFERENCES `program` (`id`);
--
-- Database: `perpustakaan`
--
CREATE DATABASE IF NOT EXISTS `perpustakaan` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `perpustakaan`;

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `cover` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `borrowed_count` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author`, `category`, `cover`, `description`, `borrowed_count`, `created_at`) VALUES
(1, 'HENSEL and GRENTEL', 'Andrea Hirata', 'Fiksi', 'assets/img1.jpg', 'Novel inspiratif dongeng', 120, '2025-10-27 04:20:47'),
(2, 'Menenti Restu Langit', 'Pramoedya Ananta Toer', 'Fiksi', 'assets/img2.jpg', 'Menanti Kehidupan ', 98, '2025-10-27 04:20:47'),
(3, 'Tere Liye Pergi', 'Rinaldi Munir', 'Fiksi', 'assets/img3.jpg', 'Pergi Dengan Tidak Pasti', 65, '2025-10-27 04:20:47'),
(4, 'Animasi Komputer', 'Halliday & Resnick', 'Teknologi', 'assets/img4.jpg', 'Dasar-dasar Animasi Komputer untuk mahasiswa', 47, '2025-10-27 04:20:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `alamat`, `created_at`) VALUES
(1, 'Roky', 'Roky@gmail.com', '$2y$10$ZgK46R1EAQZiEkIcBL4/ceGjKlswTspOIauR8D0QWVY087vab0WyS', 'suldam', '2025-10-27 05:05:31'),
(4, 'jamal', 'jamal@gmail.com', '$2y$10$d/tGQnO6HJ9WjvMSPSF2c.eFDPCNyEHUYxFH42DSQrEtirSqcZLfm', 'ayak ding', '2025-11-05 07:40:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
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
('root', '[{\"db\":\"db_latihan\",\"table\":\"mhs\"},{\"db\":\"uniska\",\"table\":\"jadwal\"},{\"db\":\"uniska\",\"table\":\"ukm_band\"},{\"db\":\"uniska\",\"table\":\"pramuka\"},{\"db\":\"uniska\",\"table\":\"pendaftaran_pkl\"},{\"db\":\"uniska\",\"table\":\"pendaftaran\"},{\"db\":\"uniska\",\"table\":\"jurusan\"}]');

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
('root', '2025-07-03 07:49:14', '{\"Console\\/Mode\":\"collapse\"}');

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
-- Database: `projekpbo2`
--
CREATE DATABASE IF NOT EXISTS `projekpbo2` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `projekpbo2`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `username` varchar(10) NOT NULL,
  `password` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `anggota`
--

CREATE TABLE `anggota` (
  `IDAnggota` varchar(5) NOT NULL,
  `Nama` varchar(40) NOT NULL,
  `status` varchar(20) NOT NULL,
  `telp` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anggota`
--

INSERT INTO `anggota` (`IDAnggota`, `Nama`, `status`, `telp`) VALUES
('ID01', 'Mokhamad Ramdhani Raharjo', 'OK', '10000'),
('ID091', 'Hendra Sanjaya', 'Mahasiswa', '08999990000'),
('ID092', 'Hendra', 'Mahasiswa', '08999990000');

-- --------------------------------------------------------

--
-- Table structure for table `dvd`
--

CREATE TABLE `dvd` (
  `KodeDVD` varchar(5) NOT NULL,
  `Judul` varchar(20) NOT NULL,
  `genre` varchar(15) NOT NULL,
  `stok` int(2) NOT NULL,
  `tahun` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dvd`
--

INSERT INTO `dvd` (`KodeDVD`, `Judul`, `genre`, `stok`, `tahun`) VALUES
('001', 'Data', 'sdfsdfsdf', 34, '123'),
('002', 'Doraemon IX', 'Anime 3D', 10, '2021'),
('K01', 'AADC2', 'Romance', 2018, '10'),
('K02', 'AADC1', 'Romance', 2005, '10'),
('K03', 'Disini Ada Setan', 'Horor', 20, '2019'),
('K10', 'Naruto', 'Anime', 10, '2007'),
('K11', 'Jin dan Jun', 'COmedy', 10, '2003'),
('K12', 'Cinta Fitri', 'Romantis', 10, '2004'),
('K13', 'Disini Ada Setan', 'Horor', 10, '2002'),
('P01', 'Pelangi', 'Romantis', 100, '2019');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `anggota`
--
ALTER TABLE `anggota`
  ADD PRIMARY KEY (`IDAnggota`);

--
-- Indexes for table `dvd`
--
ALTER TABLE `dvd`
  ADD PRIMARY KEY (`KodeDVD`);
--
-- Database: `roky`
--
CREATE DATABASE IF NOT EXISTS `roky` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `roky`;

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `barang` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`);
--
-- Database: `sisjur`
--
CREATE DATABASE IF NOT EXISTS `sisjur` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `sisjur`;

-- --------------------------------------------------------

--
-- Table structure for table `sisjur_lomba`
--

CREATE TABLE `sisjur_lomba` (
  `id_lomba` int(11) NOT NULL,
  `nm_lomba` varchar(200) NOT NULL,
  `instansi` varchar(200) NOT NULL,
  `tahun` year(4) NOT NULL,
  `poster` varchar(100) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sisjur_lomba`
--

INSERT INTO `sisjur_lomba` (`id_lomba`, `nm_lomba`, `instansi`, `tahun`, `poster`, `status`) VALUES
(123, 'balap karung', '133', '2025', '0literasi', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sisjur_penilaian`
--

CREATE TABLE `sisjur_penilaian` (
  `id_penilaian` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_lomba` int(11) NOT NULL,
  `kriteria1` int(11) NOT NULL,
  `kriteria2` int(11) NOT NULL,
  `kriteria3` int(11) NOT NULL,
  `kriteria4` int(11) NOT NULL,
  `kriteria5` int(11) NOT NULL,
  `kriteria6` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sisjur_penilaian`
--

INSERT INTO `sisjur_penilaian` (`id_penilaian`, `id_user`, `id_lomba`, `kriteria1`, `kriteria2`, `kriteria3`, `kriteria4`, `kriteria5`, `kriteria6`, `jumlah`) VALUES
(1, 123, 123, 1, 1, 12345, 123456, 1234567, 12345678, 123456789);

-- --------------------------------------------------------

--
-- Table structure for table `sisjur_user`
--

CREATE TABLE `sisjur_user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `nm_user` varchar(200) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `password` varchar(200) NOT NULL,
  `level` int(11) NOT NULL,
  `id_lomba` int(11) DEFAULT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sisjur_user`
--

INSERT INTO `sisjur_user` (`id_user`, `username`, `nm_user`, `foto`, `password`, `level`, `id_lomba`, `status`) VALUES
(1, '1', '1', 'nini', '1', 1, 123, 1),
(2, 'Roki', 'Roki', 'nih', '12', 1, 123, 1),
(3, 'juri', 'juri', 'juri', 'juri', 1, 123, 1),
(12, '12', '12', 'avatar-9.png', '12', 2, 123, 1),
(123, 'Roky', 'Rokyhaja', 'avatar-5.png', '123', 1, 123, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sisjur_lomba`
--
ALTER TABLE `sisjur_lomba`
  ADD PRIMARY KEY (`id_lomba`);

--
-- Indexes for table `sisjur_penilaian`
--
ALTER TABLE `sisjur_penilaian`
  ADD PRIMARY KEY (`id_penilaian`),
  ADD KEY `idx_pen_user` (`id_user`),
  ADD KEY `idx_pen_lomba` (`id_lomba`);

--
-- Indexes for table `sisjur_user`
--
ALTER TABLE `sisjur_user`
  ADD PRIMARY KEY (`id_user`),
  ADD KEY `idx_user_lomba` (`id_lomba`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sisjur_lomba`
--
ALTER TABLE `sisjur_lomba`
  MODIFY `id_lomba` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

--
-- AUTO_INCREMENT for table `sisjur_penilaian`
--
ALTER TABLE `sisjur_penilaian`
  MODIFY `id_penilaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sisjur_user`
--
ALTER TABLE `sisjur_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sisjur_penilaian`
--
ALTER TABLE `sisjur_penilaian`
  ADD CONSTRAINT `fk_pen_lomba` FOREIGN KEY (`id_lomba`) REFERENCES `sisjur_lomba` (`id_lomba`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pen_user` FOREIGN KEY (`id_user`) REFERENCES `sisjur_user` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sisjur_user`
--
ALTER TABLE `sisjur_user`
  ADD CONSTRAINT `fk_user_lomba` FOREIGN KEY (`id_lomba`) REFERENCES `sisjur_lomba` (`id_lomba`) ON DELETE SET NULL ON UPDATE CASCADE;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `uniska`
--
CREATE DATABASE IF NOT EXISTS `uniska` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `uniska`;

-- --------------------------------------------------------

--
-- Table structure for table `jadwal`
--

CREATE TABLE `jadwal` (
  `matkul` varchar(30) NOT NULL,
  `pengajar` varchar(30) NOT NULL,
  `jam` varchar(30) NOT NULL,
  `ruangan` varchar(30) NOT NULL,
  `gedung` varchar(30) NOT NULL,
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal`
--

INSERT INTO `jadwal` (`matkul`, `pengajar`, `jam`, `ruangan`, `gedung`, `id`) VALUES
('hsi', 'samsudin', '12', '3', 'nyek', 1);

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` int(11) NOT NULL,
  `nama_jurusan` varchar(30) NOT NULL,
  `kaprog` varchar(30) NOT NULL,
  `ruangan` varchar(30) NOT NULL,
  `kode_jurusan` varchar(30) NOT NULL,
  `keterangan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `nama_jurusan`, `kaprog`, `ruangan`, `kode_jurusan`, `keterangan`) VALUES
(1, 'ti', 'dosen', '3', '12', 'pengajar');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `nama` varchar(30) NOT NULL,
  `alamat` varchar(30) NOT NULL,
  `nilai` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `telpon` varchar(30) NOT NULL,
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`nama`, `alamat`, `nilai`, `email`, `telpon`, `id`) VALUES
('Roky', 'Jl.Trans Kalimantan.Komplek Bt', '100', 'rokisikan30@gmail.com', '082154613271', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran_pkl`
--

CREATE TABLE `pendaftaran_pkl` (
  `id` int(11) NOT NULL,
  `npm` varchar(30) NOT NULL,
  `jurusan` varchar(30) NOT NULL,
  `instansi_tujuan` varchar(30) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `kelas` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pendaftaran_pkl`
--

INSERT INTO `pendaftaran_pkl` (`id`, `npm`, `jurusan`, `instansi_tujuan`, `nama`, `kelas`) VALUES
(1, '2310010188', 'ti', 'band', 'Roky', '4e');

-- --------------------------------------------------------

--
-- Table structure for table `pramuka`
--

CREATE TABLE `pramuka` (
  `id` int(11) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `npm` varchar(30) NOT NULL,
  `fakultas` varchar(30) NOT NULL,
  `no_telpon` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pramuka`
--

INSERT INTO `pramuka` (`id`, `nama`, `npm`, `fakultas`, `no_telpon`, `email`) VALUES
(1, 'Roky', '2310010188', 'TI', '8028273241', 'rokisikan30@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `ukm_band`
--

CREATE TABLE `ukm_band` (
  `id` int(11) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `npm` varchar(30) NOT NULL,
  `fakultas` varchar(30) NOT NULL,
  `no_telpon` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ukm_band`
--

INSERT INTO `ukm_band` (`id`, `nama`, `npm`, `fakultas`, `no_telpon`, `email`) VALUES
(1, 'wahyu kadeo', '2310010188', 'TI', '8028273241', 'wahyu@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pendaftaran_pkl`
--
ALTER TABLE `pendaftaran_pkl`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pramuka`
--
ALTER TABLE `pramuka`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ukm_band`
--
ALTER TABLE `ukm_band`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jadwal`
--
ALTER TABLE `jadwal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pendaftaran_pkl`
--
ALTER TABLE `pendaftaran_pkl`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pramuka`
--
ALTER TABLE `pramuka`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ukm_band`
--
ALTER TABLE `ukm_band`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
