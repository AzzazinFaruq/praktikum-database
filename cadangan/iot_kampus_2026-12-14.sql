/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.1.2-MariaDB, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: iot_kampus
-- ------------------------------------------------------
-- Server version	13.1.2-MariaDB

SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `kontrol_led`
--

DROP TABLE IF EXISTS `kontrol_led`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `kontrol_led` (
  `perangkat` varchar(30) NOT NULL,
  `nyala` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`perangkat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `kontrol_led`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `kontrol_led` WRITE;
ALTER TABLE `kontrol_led` DISABLE KEYS;
INSERT INTO `kontrol_led` VALUES
('LAB-01',1),
('LAB-02',0);
ALTER TABLE `kontrol_led` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pengukuran`
--

DROP TABLE IF EXISTS `pengukuran`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `pengukuran` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `perangkat` varchar(30) NOT NULL,
  `suhu` decimal(5,2) NOT NULL,
  `kelembapan` decimal(5,2) NOT NULL,
  `waktu` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `pengukuran`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pengukuran` WRITE;
ALTER TABLE `pengukuran` DISABLE KEYS;
INSERT INTO `pengukuran` VALUES
(1,'LAB-01',27.80,65.00,'2026-11-09 08:00:00'),
(2,'LAB-01',28.00,64.50,'2026-11-09 08:00:10'),
(3,'LAB-02',29.20,61.00,'2026-11-09 08:00:20'),
(5,'LAB-02',30.00,60.00,'2026-11-09 08:01:00'),
(6,'LAB-03',26.40,68.00,'2026-11-09 08:02:00'),
(7,'LAB-03',26.90,67.20,'2026-11-09 08:02:10'),
(8,'LAB-03',27.30,66.50,'2026-11-09 08:02:20'),
(9,'LAB-01',28.40,63.50,'2026-12-14 01:51:49');
ALTER TABLE `pengukuran` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
SET TIME_ZONE=@OLD_TIME_ZONE;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-14  1:51:56
