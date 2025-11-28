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
INSERT INTO `enrollment` VALUES (20250901,1001,5001),(20250901,1001,5009),(20250901,1001,5011),(20250901,1002,5005),(20250901,1002,5006),(20250901,1003,5003),(20250901,1003,5009),(20250901,1004,5006),(20250901,1005,5004),(20250901,1006,5008),(20250901,1006,5011),(20250901,1007,5003);
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `grade`
--

LOCK TABLES `grade` WRITE;
/*!40000 ALTER TABLE `grade` DISABLE KEYS */;
INSERT INTO `grade` VALUES ('Midterm','A',1,1001,5001,100),('Final','B',2,1001,5001,90),('Project','A',3,1001,5009,100),('Midterm','B',4,1002,5005,90),('Final','A',5,1002,5005,100),('Lab','B',6,1002,5006,90),('Midterm','C',7,1003,5003,80),('Final','B',8,1003,5003,90),('Project','A',9,1003,5009,100),('Final','B',10,1004,5006,90),('Homework','F',11,1003,5003,60);
/*!40000 ALTER TABLE `grade` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_grade_consistency` BEFORE INSERT ON `grade` FOR EACH ROW BEGIN
    IF NOT (
      (NEW.LetterGrade = 'A' AND NEW.GradeValue = 100) OR
      (NEW.LetterGrade = 'B' AND NEW.GradeValue = 90)  OR
      (NEW.LetterGrade = 'C' AND NEW.GradeValue = 80)  OR
      (NEW.LetterGrade = 'D' AND NEW.GradeValue = 70)  OR
      (NEW.LetterGrade = 'F' AND NEW.GradeValue = 60)
      ) 
    THEN SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Invalid LetterGrade/GradeValue combination.';
END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `add_to_probation_after_failing` AFTER INSERT ON `grade` FOR EACH ROW BEGIN
    IF NEW.LetterGrade = 'F' THEN
        INSERT INTO Probation (StudentID, GradeID)
        VALUES (NEW.StudentID, NEW.GradeID);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping data for table `prerequisite`
--

LOCK TABLES `prerequisite` WRITE;
/*!40000 ALTER TABLE `prerequisite` DISABLE KEYS */;
INSERT INTO `prerequisite` VALUES ('CHEM210','CHEM101'),('CPE201','CPE101'),('CS210','CS101'),('CYB320','CYB200'),('PHY202','PHY101'),('STAT310','STAT200');
/*!40000 ALTER TABLE `prerequisite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `probation`
--

LOCK TABLES `probation` WRITE;
/*!40000 ALTER TABLE `probation` DISABLE KEYS */;
INSERT INTO `probation` VALUES (1003,11);
/*!40000 ALTER TABLE `probation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `professor`
--

LOCK TABLES `professor` WRITE;
/*!40000 ALTER TABLE `professor` DISABLE KEYS */;
INSERT INTO `professor` VALUES (1,'Dr. Alice Johnson','alice.johnson@cnu.edu','Room 101',1),(2,'Dr. Bob Smith','bob.smith@cnu.edu','Room 102',2),(3,'Dr. Carol Lee','carol.lee@cnu.edu','Room 201',3),(4,'Dr. David Kim','david.kim@cnu.edu','Room 202',4),(5,'Dr. Emily Chen','emily.chen@cnu.edu','Lab 301',5),(6,'Dr. Frank White','frank.white@cnu.edu','Lab 302',6),(7,'Dr. Grace Liu','grace.liu@cnu.edu','Room 401',7),(8,'Dr. Henry Adams','henry.adams@cnu.edu','Room 402',8),(9,'Dr. Ian Parker','ian.parker@cnu.edu','Lab 501',9),(10,'Dr. Jane Foster','jane.foster@cnu.edu','Lab 502',10);
/*!40000 ALTER TABLE `professor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `section`
--

LOCK TABLES `section` WRITE;
/*!40000 ALTER TABLE `section` DISABLE KEYS */;
INSERT INTO `section` VALUES (1,30,101,'Fall',2025,5001,'CPE101',1),(2,25,102,'Fall',2025,5002,'EE110',2),(1,20,201,'Spring',2026,5003,'PHY101',3),(1,25,202,'Fall',2025,5004,'STAT200',4),(1,30,301,'Fall',2025,5005,'BIO111',5),(2,25,302,'Fall',2025,5006,'CHEM101',6),(1,20,401,'Spring',2026,5007,'LIT100',7),(2,15,402,'Spring',2026,5008,'MUS101',8),(1,30,501,'Fall',2025,5009,'CS101',9),(2,25,502,'Fall',2025,5010,'CYB200',10),(2,25,202,'Fall',2025,5011,'STAT200',4);
/*!40000 ALTER TABLE `section` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1001,'john.doe@cnu.edu','Computer Engineering','John Doe','2001-03-15'),(1002,'jane.smith@cnu.edu','Biology','Jane Smith','2000-07-22'),(1003,'michael.brown@cnu.edu','Computer Science','Michael Brown','2002-01-10'),(1004,'emily.davis@cnu.edu','Chemistry','Emily Davis','2001-11-05'),(1005,'daniel.wilson@cnu.edu','Statistics','Daniel Wilson','2000-06-30'),(1006,'sophia.martinez@cnu.edu','Music','Sophia Martinez','2002-09-12'),(1007,'james.taylor@cnu.edu','Physics','James Taylor','2001-12-02');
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

-- Dump completed on 2025-11-28 16:47:38
