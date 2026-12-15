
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
DROP TABLE IF EXISTS `Absente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Absente` (
  `ID_Abs` int NOT NULL AUTO_INCREMENT,
  `ID_Elev` int DEFAULT NULL,
  `Data` date DEFAULT NULL,
  `Nr_Abs` int DEFAULT NULL,
  `Motiv` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_Abs`),
  KEY `idx_Absente_ID_Elev` (`ID_Elev`),
  CONSTRAINT `fk_Absente_Elevi` FOREIGN KEY (`ID_Elev`) REFERENCES `Elevi` (`ID_Elev`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Absente` WRITE;
/*!40000 ALTER TABLE `Absente` DISABLE KEYS */;
INSERT INTO `Absente` VALUES (1,2,'2026-09-14',2,'Motiv medical'),(2,4,'2026-09-18',1,'Motiv familial'),(3,5,'2026-09-21',1,'Motiv medical'),(4,7,'2026-09-23',2,'Motiv medical'),(5,9,'2026-09-24',1,'Motiv necunoscut'),(6,10,'2026-09-28',3,'Motiv familial'),(7,13,'2026-09-29',1,'Motiv medical'),(8,16,'2026-09-30',2,'Motiv medical');
/*!40000 ALTER TABLE `Absente` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Clase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Clase` (
  `ID_Clase` int NOT NULL AUTO_INCREMENT,
  `Denumire` varchar(50) DEFAULT NULL,
  `ID_t_profil` int DEFAULT NULL,
  PRIMARY KEY (`ID_Clase`),
  KEY `idx_Clase_ID_t_profil` (`ID_t_profil`),
  CONSTRAINT `fk_Clase_Trepte_profiluri` FOREIGN KEY (`ID_t_profil`) REFERENCES `Trepte_profiluri` (`ID_Trepte`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Clase` WRITE;
/*!40000 ALTER TABLE `Clase` DISABLE KEYS */;
INSERT INTO `Clase` VALUES (1,'7-A',1),(2,'8-B',1),(3,'10-A',2),(4,'11-B',3);
/*!40000 ALTER TABLE `Clase` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Discipline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Discipline` (
  `ID_Discipline` int NOT NULL AUTO_INCREMENT,
  `Denumire` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_Discipline`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Discipline` WRITE;
/*!40000 ALTER TABLE `Discipline` DISABLE KEYS */;
INSERT INTO `Discipline` VALUES (1,'Limba și literatura română'),(2,'Matematică'),(3,'Istorie'),(4,'Geografie'),(5,'Biologie'),(6,'Fizică'),(7,'Informatică'),(8,'Limba engleză');
/*!40000 ALTER TABLE `Discipline` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Elevi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Elevi` (
  `ID_Elev` int NOT NULL AUTO_INCREMENT,
  `Nume` varchar(100) DEFAULT NULL,
  `Prenume` varchar(100) DEFAULT NULL,
  `Data_nasterii` date DEFAULT NULL,
  `Gen` varchar(10) DEFAULT NULL,
  `Limba_de_instruire` varchar(50) DEFAULT NULL,
  `Id_clasa` int DEFAULT NULL,
  `Statut` varchar(50) DEFAULT NULL,
  `Adresa` varchar(255) DEFAULT NULL,
  `Telefon` varchar(20) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `Foto` blob,
  PRIMARY KEY (`ID_Elev`),
  KEY `idx_Elevi_Id_clasa` (`Id_clasa`),
  CONSTRAINT `fk_Elevi_Clase` FOREIGN KEY (`Id_clasa`) REFERENCES `Clase` (`ID_Clase`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Elevi` WRITE;
/*!40000 ALTER TABLE `Elevi` DISABLE KEYS */;
INSERT INTO `Elevi` VALUES (1,'Ionescu','Maria','2012-03-14','Feminin','Română',1,'Activ','Chișinău','+37361000001','maria.ionescu@example.test',NULL),(2,'Ciobanu','David','2012-06-22','Masculin','Română',1,'Activ','Chișinău','+37361000002','david.ciobanu@example.test',NULL),(3,'Moraru','Ana','2012-09-05','Feminin','Română',1,'Activ','Durlești','+37361000003','ana.moraru@example.test',NULL),(4,'Dumitru','Radu','2012-12-17','Masculin','Română',1,'Activ','Chișinău','+37361000004','radu.dumitru@example.test',NULL),(5,'Cojocaru','Sofia','2011-01-29','Feminin','Română',2,'Activ','Chișinău','+37361000005','sofia.cojocaru@example.test',NULL),(6,'Muntean','Alexandru','2011-04-11','Masculin','Română',2,'Activ','Codru','+37361000006','alexandru.muntean@example.test',NULL),(7,'Rusu','Irina','2011-08-30','Feminin','Română',2,'Activ','Chișinău','+37361000007','irina.rusu@example.test',NULL),(8,'Balan','Matei','2011-11-08','Masculin','Română',2,'Activ','Chișinău','+37361000008','matei.balan@example.test',NULL),(9,'Popa','Victor','2009-02-13','Masculin','Română',3,'Activ','Chișinău','+37361000009','victor.popa@example.test',NULL),(10,'Grosu','Daria','2009-05-26','Feminin','Română',3,'Activ','Stăuceni','+37361000010','daria.grosu@example.test',NULL),(11,'Sandu','Nicu','2009-07-19','Masculin','Română',3,'Activ','Chișinău','+37361000011','nicu.sandu@example.test',NULL),(12,'Marin','Elisa','2009-10-02','Feminin','Română',3,'Activ','Chișinău','+37361000012','elisa.marin@example.test',NULL),(13,'Plămădeală','Teodora','2008-01-16','Feminin','Română',4,'Activ','Chișinău','+37361000013','teodora.plamadeala@example.test',NULL),(14,'Enache','Ștefan','2008-04-07','Masculin','Română',4,'Activ','Durlești','+37361000014','stefan.enache@example.test',NULL),(15,'Frunză','Ioana','2008-08-21','Feminin','Română',4,'Activ','Chișinău','+37361000015','ioana.frunza@example.test',NULL),(16,'Bucur','Cristian','2008-11-12','Masculin','Română',4,'Activ','Chișinău','+37361000016','cristian.bucur@example.test',NULL);
/*!40000 ALTER TABLE `Elevi` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Note`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Note` (
  `ID_Note` int NOT NULL AUTO_INCREMENT,
  `ID_Elev` int DEFAULT NULL,
  `ID_Var_predare` int DEFAULT NULL,
  `Data` date DEFAULT NULL,
  `Valoare` decimal(3,1) DEFAULT NULL,
  PRIMARY KEY (`ID_Note`),
  KEY `idx_Note_ID_Elev` (`ID_Elev`),
  KEY `idx_Note_ID_Var_predare` (`ID_Var_predare`),
  CONSTRAINT `fk_Note_Elevi` FOREIGN KEY (`ID_Elev`) REFERENCES `Elevi` (`ID_Elev`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Note_Varianta_predare` FOREIGN KEY (`ID_Var_predare`) REFERENCES `Varianta_predare` (`ID_Varianta`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Note` WRITE;
/*!40000 ALTER TABLE `Note` DISABLE KEYS */;
INSERT INTO `Note` VALUES (1,1,1,'2026-09-15',9.0),(2,1,2,'2026-09-18',8.5),(3,2,1,'2026-09-15',8.0),(4,2,2,'2026-09-18',7.0),(5,3,1,'2026-09-16',10.0),(6,3,4,'2026-09-21',9.0),(7,4,2,'2026-09-18',6.5),(8,4,3,'2026-09-22',8.0),(9,5,1,'2026-09-16',9.5),(10,5,2,'2026-09-17',10.0),(11,6,2,'2026-09-17',7.5),(12,6,6,'2026-09-23',8.0),(13,7,3,'2026-09-22',9.0),(14,7,4,'2026-09-24',8.5),(15,8,1,'2026-09-16',7.0),(16,8,5,'2026-09-25',9.0),(17,9,2,'2026-09-17',8.0),(18,9,6,'2026-09-23',9.0),(19,10,7,'2026-09-22',10.0),(20,10,5,'2026-09-25',9.5),(21,11,3,'2026-09-22',7.0),(22,12,2,'2026-09-17',9.0),(23,13,1,'2026-09-16',10.0),(24,14,3,'2026-09-22',8.5);
/*!40000 ALTER TABLE `Note` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Orar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Orar` (
  `ID_Lectii` int NOT NULL AUTO_INCREMENT,
  `ID_Clasa` int DEFAULT NULL,
  `Ziua` varchar(20) DEFAULT NULL,
  `Nr_Lectiei` int DEFAULT NULL,
  `ID_Varianta_predare` int DEFAULT NULL,
  PRIMARY KEY (`ID_Lectii`),
  KEY `idx_Orar_ID_Clasa` (`ID_Clasa`),
  KEY `idx_Orar_ID_Varianta_predare` (`ID_Varianta_predare`),
  CONSTRAINT `fk_Orar_Clase` FOREIGN KEY (`ID_Clasa`) REFERENCES `Clase` (`ID_Clase`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Orar_Varianta_predare` FOREIGN KEY (`ID_Varianta_predare`) REFERENCES `Varianta_predare` (`ID_Varianta`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Orar` WRITE;
/*!40000 ALTER TABLE `Orar` DISABLE KEYS */;
INSERT INTO `Orar` VALUES (1,1,'Luni',1,1),(2,1,'Luni',2,2),(3,1,'Luni',3,4),(4,1,'Marți',1,3),(5,1,'Marți',2,5),(6,2,'Luni',1,2),(7,2,'Luni',2,1),(8,2,'Marți',1,4),(9,2,'Marți',2,6),(10,2,'Miercuri',1,5),(11,3,'Luni',1,2),(12,3,'Luni',2,6),(13,3,'Marți',1,7),(14,3,'Marți',2,5),(15,3,'Miercuri',1,3),(16,4,'Luni',1,1),(17,4,'Luni',2,3),(18,4,'Marți',1,8),(19,4,'Marți',2,4),(20,4,'Miercuri',1,7);
/*!40000 ALTER TABLE `Orar` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Profesori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Profesori` (
  `ID_Prof` int NOT NULL AUTO_INCREMENT,
  `Nume` varchar(100) DEFAULT NULL,
  `Prenume` varchar(100) DEFAULT NULL,
  `Data_nasterii` date DEFAULT NULL,
  `Gen` varchar(10) DEFAULT NULL,
  `Studii` varchar(150) DEFAULT NULL,
  `Statut` varchar(50) DEFAULT NULL,
  `Data_inc_act_munca` date DEFAULT NULL,
  `Telefon` varchar(20) DEFAULT NULL,
  `Email` varchar(150) DEFAULT NULL,
  `Foto` blob,
  PRIMARY KEY (`ID_Prof`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Profesori` WRITE;
/*!40000 ALTER TABLE `Profesori` DISABLE KEYS */;
INSERT INTO `Profesori` VALUES (1,'Popescu','Elena','1982-04-12','Feminin','Limba și literatura română','Titular','2007-09-01','+37360000001','elena.popescu@example.test',NULL),(2,'Rusu','Mihai','1978-11-03','Masculin','Matematică','Titular','2002-09-01','+37360000002','mihai.rusu@example.test',NULL),(3,'Ceban','Irina','1987-02-19','Feminin','Istorie','Titular','2011-09-01','+37360000003','irina.ceban@example.test',NULL),(4,'Munteanu','Andrei','1985-07-25','Masculin','Geografie și științe ale mediului','Titular','2010-09-01','+37360000004','andrei.munteanu@example.test',NULL),(5,'Rotaru','Natalia','1990-01-08','Feminin','Informatică','Titular','2015-09-01','+37360000005','natalia.rotaru@example.test',NULL),(6,'Lupu','Victor','1980-09-14','Masculin','Fizică și astronomie','Titular','2005-09-01','+37360000006','victor.lupu@example.test',NULL);
/*!40000 ALTER TABLE `Profesori` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Trepte_profiluri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Trepte_profiluri` (
  `ID_Trepte` int NOT NULL AUTO_INCREMENT,
  `Denumire` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_Trepte`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Trepte_profiluri` WRITE;
/*!40000 ALTER TABLE `Trepte_profiluri` DISABLE KEYS */;
INSERT INTO `Trepte_profiluri` VALUES (1,'Gimnazial'),(2,'Liceal - profil real'),(3,'Liceal - profil umanist');
/*!40000 ALTER TABLE `Trepte_profiluri` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `Varianta_predare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Varianta_predare` (
  `ID_Varianta` int NOT NULL AUTO_INCREMENT,
  `ID_Prof` int DEFAULT NULL,
  `ID_Disciplina` int DEFAULT NULL,
  PRIMARY KEY (`ID_Varianta`),
  KEY `idx_Varianta_predare_ID_Prof` (`ID_Prof`),
  KEY `idx_Varianta_predare_ID_Disciplina` (`ID_Disciplina`),
  CONSTRAINT `fk_Varianta_predare_Discipline` FOREIGN KEY (`ID_Disciplina`) REFERENCES `Discipline` (`ID_Discipline`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Varianta_predare_Profesori` FOREIGN KEY (`ID_Prof`) REFERENCES `Profesori` (`ID_Prof`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `Varianta_predare` WRITE;
/*!40000 ALTER TABLE `Varianta_predare` DISABLE KEYS */;
INSERT INTO `Varianta_predare` VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,7),(6,6,6),(7,1,8),(8,2,5),(9,3,1),(10,4,3),(11,5,2),(12,6,4);
/*!40000 ALTER TABLE `Varianta_predare` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

