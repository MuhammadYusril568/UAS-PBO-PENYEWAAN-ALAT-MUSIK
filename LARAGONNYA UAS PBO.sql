-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for penyewaan_alat_musik
CREATE DATABASE IF NOT EXISTS `penyewaan_alat_musik` /*!40100 DEFAULT CHARACTER SET armscii8 COLLATE armscii8_bin */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `penyewaan_alat_musik`;

-- Dumping structure for table penyewaan_alat_musik.alat_musik
CREATE TABLE IF NOT EXISTS `alat_musik` (
  `id_alat` int NOT NULL AUTO_INCREMENT,
  `id_kategori` int DEFAULT NULL,
  `nama_alat` varchar(100) COLLATE armscii8_bin DEFAULT NULL,
  `merek` varchar(100) COLLATE armscii8_bin DEFAULT NULL,
  `kondisi` varchar(50) COLLATE armscii8_bin DEFAULT NULL,
  `stok` int DEFAULT NULL,
  `harga_sewa` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_alat`),
  KEY `id_kategori` (`id_kategori`),
  CONSTRAINT `alat_musik_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_alat` (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Dumping data for table penyewaan_alat_musik.alat_musik: ~0 rows (approximately)

-- Dumping structure for table penyewaan_alat_musik.kategori_alat
CREATE TABLE IF NOT EXISTS `kategori_alat` (
  `id_kategori` int NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(100) COLLATE armscii8_bin DEFAULT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Dumping data for table penyewaan_alat_musik.kategori_alat: ~3 rows (approximately)
INSERT INTO `kategori_alat` (`id_kategori`, `nama_kategori`) VALUES
	(4, 'gitar'),
	(5, 'keyboard'),
	(6, 'drum');

-- Dumping structure for table penyewaan_alat_musik.penyewaan
CREATE TABLE IF NOT EXISTS `penyewaan` (
  `id_sewa` int NOT NULL AUTO_INCREMENT,
  `id_alat` int DEFAULT NULL,
  `nama_penyewa` varchar(100) COLLATE armscii8_bin DEFAULT NULL,
  `no_hp` varchar(20) COLLATE armscii8_bin DEFAULT NULL,
  `tanggal_sewa` date DEFAULT NULL,
  `lama_sewa` int DEFAULT NULL,
  `total_bayar` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_sewa`),
  KEY `id_alat` (`id_alat`),
  CONSTRAINT `penyewaan_ibfk_1` FOREIGN KEY (`id_alat`) REFERENCES `alat_musik` (`id_alat`)
) ENGINE=InnoDB DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Dumping data for table penyewaan_alat_musik.penyewaan: ~0 rows (approximately)

-- Dumping structure for table penyewaan_alat_musik.users
CREATE TABLE IF NOT EXISTS `users` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE armscii8_bin DEFAULT NULL,
  `password` varchar(100) COLLATE armscii8_bin DEFAULT NULL,
  `nama` varchar(100) COLLATE armscii8_bin DEFAULT NULL,
  `role` varchar(20) COLLATE armscii8_bin DEFAULT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=armscii8 COLLATE=armscii8_bin;

-- Dumping data for table penyewaan_alat_musik.users: ~1 rows (approximately)
INSERT INTO `users` (`id_user`, `username`, `password`, `nama`, `role`) VALUES
	(1, 'admin', 'admin123', 'Administrator', 'admin');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
