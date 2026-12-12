CREATE DATABASE  IF NOT EXISTS `cinema_booking_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cinema_booking_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (arm64)
--
-- Host: localhost    Database: cinema_booking_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `Booking`
--

DROP TABLE IF EXISTS `Booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Booking` (
  `BookingID` int NOT NULL AUTO_INCREMENT,
  `CustomerID` int NOT NULL,
  `ScreeningID` int NOT NULL,
  `SeatID` int NOT NULL,
  `BookingDate` date DEFAULT (curdate()),
  PRIMARY KEY (`BookingID`),
  UNIQUE KEY `UC_Screening_Seat` (`ScreeningID`,`SeatID`),
  KEY `CustomerID` (`CustomerID`),
  KEY `SeatID` (`SeatID`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`ScreeningID`) REFERENCES `Screening` (`ScreeningID`),
  CONSTRAINT `booking_ibfk_3` FOREIGN KEY (`SeatID`) REFERENCES `Seat` (`SeatID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Booking`
--

LOCK TABLES `Booking` WRITE;
/*!40000 ALTER TABLE `Booking` DISABLE KEYS */;
INSERT INTO `Booking` VALUES (1,1,1,1,'2026-12-13'),(2,2,2,2,'2026-12-13');
/*!40000 ALTER TABLE `Booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `bookingdetails`
--

DROP TABLE IF EXISTS `bookingdetails`;
/*!50001 DROP VIEW IF EXISTS `bookingdetails`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `bookingdetails` AS SELECT 
 1 AS `BookingID`,
 1 AS `FirstName`,
 1 AS `LastName`,
 1 AS `Title`,
 1 AS `ScreeningDate`,
 1 AS `SeatNumber`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `CinemaHall`
--

DROP TABLE IF EXISTS `CinemaHall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CinemaHall` (
  `HallID` int NOT NULL AUTO_INCREMENT,
  `HallName` varchar(50) NOT NULL,
  `Capacity` int DEFAULT NULL,
  PRIMARY KEY (`HallID`),
  CONSTRAINT `cinemahall_chk_1` CHECK ((`Capacity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CinemaHall`
--

LOCK TABLES `CinemaHall` WRITE;
/*!40000 ALTER TABLE `CinemaHall` DISABLE KEYS */;
INSERT INTO `CinemaHall` VALUES (1,'Hall A',100),(2,'Hall B',80),(3,'Hall C',30),(4,'Hall D',50);
/*!40000 ALTER TABLE `CinemaHall` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Customer`
--

DROP TABLE IF EXISTS `Customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Customer` (
  `CustomerID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`CustomerID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Customer`
--

LOCK TABLES `Customer` WRITE;
/*!40000 ALTER TABLE `Customer` DISABLE KEYS */;
INSERT INTO `Customer` VALUES (1,'Emma','Brown','emma@example.com','5550100001'),(2,'James','Smith','james@example.com','5550100002'),(3,'Lucy','Hill','lucy@example.com','5550100003'),(4,'Alex','Wick','alex@example.com','5550100004');
/*!40000 ALTER TABLE `Customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Movie`
--

DROP TABLE IF EXISTS `Movie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Movie` (
  `MovieID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(100) NOT NULL,
  `Genre` varchar(50) DEFAULT NULL,
  `Duration` int DEFAULT NULL,
  PRIMARY KEY (`MovieID`),
  KEY `idx_movie_title` (`Title`),
  CONSTRAINT `movie_chk_1` CHECK ((`Duration` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Movie`
--

LOCK TABLES `Movie` WRITE;
/*!40000 ALTER TABLE `Movie` DISABLE KEYS */;
INSERT INTO `Movie` VALUES (1,'Star Wars','Action',150),(2,'Inception','Sci-Fi',145),(3,'Harry Potter','Fantastic',180),(4,'Interstellar','Sci-Fi',160);
/*!40000 ALTER TABLE `Movie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payment`
--

DROP TABLE IF EXISTS `Payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payment` (
  `PaymentID` int NOT NULL AUTO_INCREMENT,
  `BookingID` int NOT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `PaymentMethod` varchar(50) DEFAULT NULL,
  `PaymentStatus` varchar(20) DEFAULT 'Paid',
  PRIMARY KEY (`PaymentID`),
  UNIQUE KEY `BookingID` (`BookingID`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `Booking` (`BookingID`),
  CONSTRAINT `payment_chk_1` CHECK ((`Amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payment`
--

LOCK TABLES `Payment` WRITE;
/*!40000 ALTER TABLE `Payment` DISABLE KEYS */;
INSERT INTO `Payment` VALUES (1,1,120.00,'Credit Card','Paid'),(2,2,120.00,'Cash','Paid');
/*!40000 ALTER TABLE `Payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Screening`
--

DROP TABLE IF EXISTS `Screening`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Screening` (
  `ScreeningID` int NOT NULL AUTO_INCREMENT,
  `MovieID` int NOT NULL,
  `HallID` int NOT NULL,
  `ScreeningDate` date NOT NULL,
  `ScreeningTime` time NOT NULL,
  PRIMARY KEY (`ScreeningID`),
  KEY `MovieID` (`MovieID`),
  KEY `HallID` (`HallID`),
  CONSTRAINT `screening_ibfk_1` FOREIGN KEY (`MovieID`) REFERENCES `Movie` (`MovieID`),
  CONSTRAINT `screening_ibfk_2` FOREIGN KEY (`HallID`) REFERENCES `CinemaHall` (`HallID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Screening`
--

LOCK TABLES `Screening` WRITE;
/*!40000 ALTER TABLE `Screening` DISABLE KEYS */;
INSERT INTO `Screening` VALUES (1,1,1,'2027-01-06','18:00:00'),(2,2,2,'2027-02-06','13:00:00'),(3,3,3,'2027-03-06','11:00:00'),(4,4,4,'2027-04-06','09:00:00');
/*!40000 ALTER TABLE `Screening` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Seat`
--

DROP TABLE IF EXISTS `Seat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Seat` (
  `SeatID` int NOT NULL AUTO_INCREMENT,
  `HallID` int NOT NULL,
  `SeatNumber` varchar(10) NOT NULL,
  PRIMARY KEY (`SeatID`),
  KEY `HallID` (`HallID`),
  CONSTRAINT `seat_ibfk_1` FOREIGN KEY (`HallID`) REFERENCES `CinemaHall` (`HallID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Seat`
--

LOCK TABLES `Seat` WRITE;
/*!40000 ALTER TABLE `Seat` DISABLE KEYS */;
INSERT INTO `Seat` VALUES (1,1,'A2'),(2,2,'D2'),(3,3,'H5'),(4,4,'G8');
/*!40000 ALTER TABLE `Seat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `bookingdetails`
--

/*!50001 DROP VIEW IF EXISTS `bookingdetails`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY INVOKER */
/*!50001 VIEW `bookingdetails` AS select `booking`.`BookingID` AS `BookingID`,`customer`.`FirstName` AS `FirstName`,`customer`.`LastName` AS `LastName`,`movie`.`Title` AS `Title`,`screening`.`ScreeningDate` AS `ScreeningDate`,`seat`.`SeatNumber` AS `SeatNumber` from ((((`booking` join `customer` on((`booking`.`CustomerID` = `customer`.`CustomerID`))) join `screening` on((`booking`.`ScreeningID` = `screening`.`ScreeningID`))) join `movie` on((`screening`.`MovieID` = `movie`.`MovieID`))) join `seat` on((`booking`.`SeatID` = `seat`.`SeatID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13  1:02:52
