-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: courtcasemanagement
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
-- Table structure for table `cases`
--

DROP TABLE IF EXISTS `cases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cases` (
  `CaseID` int NOT NULL AUTO_INCREMENT,
  `CaseNumber` varchar(30) DEFAULT NULL,
  `CaseType` varchar(30) DEFAULT NULL,
  `FilingDate` date DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `JudgeID` int DEFAULT NULL,
  `CourtRoomID` int DEFAULT NULL,
  PRIMARY KEY (`CaseID`),
  UNIQUE KEY `CaseNumber` (`CaseNumber`),
  KEY `JudgeID` (`JudgeID`),
  KEY `CourtRoomID` (`CourtRoomID`),
  CONSTRAINT `cases_ibfk_1` FOREIGN KEY (`JudgeID`) REFERENCES `judges` (`JudgeID`),
  CONSTRAINT `cases_ibfk_2` FOREIGN KEY (`CourtRoomID`) REFERENCES `courtrooms` (`CourtRoomID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cases`
--

LOCK TABLES `cases` WRITE;
/*!40000 ALTER TABLE `cases` DISABLE KEYS */;
INSERT INTO `cases` VALUES (1,'JR/2026/001','Civil','2026-06-01','Closed',1,1),(2,'JR/2026/002','Criminal','2026-06-03','Closed',2,2),(5,'JR/2026/004','Civil','2026-07-01','Active',1,1);
/*!40000 ALTER TABLE `cases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courtrooms`
--

DROP TABLE IF EXISTS `courtrooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courtrooms` (
  `CourtRoomID` int NOT NULL AUTO_INCREMENT,
  `RoomName` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`CourtRoomID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courtrooms`
--

LOCK TABLES `courtrooms` WRITE;
/*!40000 ALTER TABLE `courtrooms` DISABLE KEYS */;
INSERT INTO `courtrooms` VALUES (1,'Court Room 1'),(2,'Court Room 2');
/*!40000 ALTER TABLE `courtrooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hearings`
--

DROP TABLE IF EXISTS `hearings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hearings` (
  `HearingID` int NOT NULL AUTO_INCREMENT,
  `CaseID` int DEFAULT NULL,
  `HearingDate` date DEFAULT NULL,
  `Outcome` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`HearingID`),
  KEY `CaseID` (`CaseID`),
  CONSTRAINT `hearings_ibfk_1` FOREIGN KEY (`CaseID`) REFERENCES `cases` (`CaseID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hearings`
--

LOCK TABLES `hearings` WRITE;
/*!40000 ALTER TABLE `hearings` DISABLE KEYS */;
INSERT INTO `hearings` VALUES (1,1,'2026-07-10','Adjourned'),(2,2,'2026-07-15','Scheduled');
/*!40000 ALTER TABLE `hearings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `judges`
--

DROP TABLE IF EXISTS `judges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `judges` (
  `JudgeID` int NOT NULL AUTO_INCREMENT,
  `JudgeName` varchar(100) NOT NULL,
  `CourtStation` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`JudgeID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `judges`
--

LOCK TABLES `judges` WRITE;
/*!40000 ALTER TABLE `judges` DISABLE KEYS */;
INSERT INTO `judges` VALUES (1,'Justice Mwangi','Nairobi'),(2,'Justice Wanjiku','Nakuru');
/*!40000 ALTER TABLE `judges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `litigants`
--

DROP TABLE IF EXISTS `litigants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `litigants` (
  `LitigantID` int NOT NULL AUTO_INCREMENT,
  `FullName` varchar(100) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `CaseID` int DEFAULT NULL,
  PRIMARY KEY (`LitigantID`),
  KEY `CaseID` (`CaseID`),
  CONSTRAINT `litigants_ibfk_1` FOREIGN KEY (`CaseID`) REFERENCES `cases` (`CaseID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `litigants`
--

LOCK TABLES `litigants` WRITE;
/*!40000 ALTER TABLE `litigants` DISABLE KEYS */;
INSERT INTO `litigants` VALUES (1,'John Kamau','0712345678',1),(2,'Mary Wanjiru','0723456789',2);
/*!40000 ALTER TABLE `litigants` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-04 21:57:34
