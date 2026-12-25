CREATE DATABASE  IF NOT EXISTS `onlinequizdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `onlinequizdb`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: onlinequizdb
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
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `QuestionID` int NOT NULL AUTO_INCREMENT,
  `QuizID` int DEFAULT NULL,
  `QuestionText` varchar(255) DEFAULT NULL,
  `OptionA` varchar(100) DEFAULT NULL,
  `OptionB` varchar(100) DEFAULT NULL,
  `OptionC` varchar(100) DEFAULT NULL,
  `OptionD` varchar(100) DEFAULT NULL,
  `CorrectAnswer` char(1) DEFAULT NULL,
  PRIMARY KEY (`QuestionID`),
  KEY `QuizID` (`QuizID`),
  CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`QuizID`) REFERENCES `quizzes` (`QuizID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,1,'What does CPU stand for?','Central Processing Unit','Computer Personal Unit','Central Program Utility','Control Processing User','A'),(2,1,'Which language is used to structure web pages?','Python','HTML','C++','Java','B'),(3,1,'Which is an input device?','Monitor','Printer','Keyboard','Speaker','C'),(4,1,'What does RAM stand for?','Read Access Memory','Random Access Memory','Run Active Memory','Ready Application Memory','B'),(5,1,'Which number system uses only 0 and 1?','Decimal','Hexadecimal','Octal','Binary','D');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quizzes`
--

DROP TABLE IF EXISTS `quizzes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quizzes` (
  `QuizID` int NOT NULL AUTO_INCREMENT,
  `QuizTitle` varchar(100) DEFAULT NULL,
  `TotalMarks` int DEFAULT NULL,
  PRIMARY KEY (`QuizID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quizzes`
--

LOCK TABLES `quizzes` WRITE;
/*!40000 ALTER TABLE `quizzes` DISABLE KEYS */;
INSERT INTO `quizzes` VALUES (1,'Computer Science Basics',5);
/*!40000 ALTER TABLE `quizzes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `results`
--

DROP TABLE IF EXISTS `results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `results` (
  `ResultID` int NOT NULL AUTO_INCREMENT,
  `StudentID` int DEFAULT NULL,
  `QuizID` int DEFAULT NULL,
  `Score` int DEFAULT NULL,
  PRIMARY KEY (`ResultID`),
  KEY `StudentID` (`StudentID`),
  KEY `QuizID` (`QuizID`),
  CONSTRAINT `results_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `students` (`StudentID`),
  CONSTRAINT `results_ibfk_2` FOREIGN KEY (`QuizID`) REFERENCES `quizzes` (`QuizID`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `results`
--

LOCK TABLES `results` WRITE;
/*!40000 ALTER TABLE `results` DISABLE KEYS */;
INSERT INTO `results` VALUES (1,1,1,4),(2,2,1,5),(3,3,1,2),(4,4,1,3),(8,6,1,5),(9,8,1,5),(10,8,1,5),(11,9,1,1),(12,10,1,2),(13,12,1,5),(14,13,1,5),(15,14,1,5),(16,15,1,5),(17,16,1,3),(18,19,1,5),(19,19,1,4),(20,19,1,4),(21,19,1,4),(22,19,1,4),(23,19,1,4),(24,20,1,5),(25,21,1,2),(26,22,1,1),(27,23,1,2),(28,24,1,2);
/*!40000 ALTER TABLE `results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `StudentID` int NOT NULL AUTO_INCREMENT,
  `StudentName` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`StudentID`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'Adnan','Adnan@gmail.com'),(2,'Student Two','student2@example.com'),(3,'Student Three','student3@example.com'),(4,'Student Four','student4@example.com'),(5,'demo','demo123@example.com'),(6,'demo','demo123@example.com'),(7,'demo','demo123@example.com'),(8,'demo','demo123@example.com'),(9,'demo','demo123@example.com'),(10,'demo','demo123@gmail.com'),(11,'demo','demo123@example.com'),(12,'demo','demo123@example.com'),(13,'demo','demo123@example.com'),(14,'demo','demo123@example.com'),(15,'demo','demo123@example.com'),(16,'demo','computer@gmail.com'),(17,'demo','demo123@example.com'),(18,'demo','demo123@example.com'),(19,'demo','demo123@gmail.com'),(20,'demo','demo123@example.com'),(21,'test','test@gmail.com'),(22,'test 2','test2@gmail.com'),(23,'test 3','test3@gmail.com'),(24,'test 4','test4@gmail.com');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-25 16:47:17
