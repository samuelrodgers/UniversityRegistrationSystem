-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: university_registration
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `college`
--

LOCK TABLES `college` WRITE;
/*!40000 ALTER TABLE `college` DISABLE KEYS */;
INSERT INTO `college` VALUES (1,'College of Engineering'),(2,'College of Mathematics'),(3,'College of Science'),(4,'College of Arts'),(5,'Technology');
/*!40000 ALTER TABLE `college` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES ('BIO111',4,'General Biology I','Cell structure, metabolism, and basic genetics.',5),('BIO230',3,'Ecology','Study of ecosystems, population dynamics, and environmental interactions.',5),('CHEM101',4,'General Chemistry I','Atomic structure, chemical bonding, and stoichiometry.',6),('CHEM210',3,'Organic Chemistry I','Structure and reactions of carbon-based molecules.',6),('CPE101',3,'Digital Logic Design','Introduction to digital systems, logic gates, and combinational circuits.',1),('CPE201',4,'Microprocessors','Study of microprocessor architecture and assembly programming.',1),('CS101',3,'Intro to Programming','Foundational programming concepts using Python.',9),('CS210',3,'Data Structures','Study of lists, trees, graphs, and algorithmic efficiency.',9),('CYB200',3,'Fundamentals of Cybersecurity','Threats, vulnerabilities, and protection mechanisms.',10),('CYB320',3,'Network Security','Security principles for wired and wireless networks.',10),('EE110',3,'Circuits I','Analysis of DC/AC circuits including resistive networks.',2),('EE220',3,'Electromagnetics','Fundamentals of electromagnetic fields and wave propagation.',2),('LIT100',3,'Intro to Literature','Study of fiction, poetry, and drama across cultures.',7),('LIT205',3,'American Literature','Survey of major authors and movements in American literature.',7),('MUS101',2,'Music Theory I','Fundamentals of notation, harmony, and rhythm.',8),('MUS150',1,'Choir Ensemble','Performance-based vocal ensemble course.',8),('PHY101',4,'General Physics I','Newtonian mechanics, motion, energy, and momentum.',3),('PHY202',4,'Modern Physics','Introduction to relativity, quantum mechanics, and atomic structure.',3),('STAT200',3,'Intro to Statistics','Descriptive statistics, probability, and hypothesis testing.',4),('STAT310',3,'Regression Analysis','Linear and multiple regression modeling techniques.',4);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES ('Computer Engineering',1,1),('Electrical Engineering',2,1),('Physics',3,2),('Statistics',4,2),('Biology',5,3),('Chemistry',6,3),('Literature',7,4),('Music',8,4),('Computer Science',9,5),('Cyber Security',10,5);
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `enrollment`
--

LOCK TABLES `enrollment` WRITE;
/*!40000 ALTER TABLE `enrollment` DISABLE KEYS */;
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `grade`
--

LOCK TABLES `grade` WRITE;
/*!40000 ALTER TABLE `grade` DISABLE KEYS */;
/*!40000 ALTER TABLE `grade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `prerequisite`
--

LOCK TABLES `prerequisite` WRITE;
/*!40000 ALTER TABLE `prerequisite` DISABLE KEYS */;
/*!40000 ALTER TABLE `prerequisite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `professor`
--

LOCK TABLES `professor` WRITE;
/*!40000 ALTER TABLE `professor` DISABLE KEYS */;
/*!40000 ALTER TABLE `professor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `section`
--

LOCK TABLES `section` WRITE;
/*!40000 ALTER TABLE `section` DISABLE KEYS */;
/*!40000 ALTER TABLE `section` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-24 22:43:08
