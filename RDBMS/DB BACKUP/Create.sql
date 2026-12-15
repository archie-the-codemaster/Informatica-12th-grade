-- School database reconstructed from the supplied EER diagram.
-- Target: MySQL 8.4+
-- Notes:
--   * Discipline.Denumire is VARCHAR(100); its length was clipped in the image.
--   * Foreign keys use RESTRICT on delete to avoid accidental loss of school records.
--   * Grade-scale and timetable uniqueness rules are intentionally not guessed.

CREATE DATABASE IF NOT EXISTS `school`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE `school`;

CREATE TABLE IF NOT EXISTS `Discipline` (
  `ID_Discipline` INT NOT NULL AUTO_INCREMENT,
  `Denumire` VARCHAR(100),
  PRIMARY KEY (`ID_Discipline`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Trepte_profiluri` (
  `ID_Trepte` INT NOT NULL AUTO_INCREMENT,
  `Denumire` VARCHAR(100),
  PRIMARY KEY (`ID_Trepte`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Profesori` (
  `ID_Prof` INT NOT NULL AUTO_INCREMENT,
  `Nume` VARCHAR(100),
  `Prenume` VARCHAR(100),
  `Data_nasterii` DATE,
  `Gen` VARCHAR(10),
  `Studii` VARCHAR(150),
  `Statut` VARCHAR(50),
  `Data_inc_act_munca` DATE,
  `Telefon` VARCHAR(20),
  `Email` VARCHAR(150),
  `Foto` BLOB,
  PRIMARY KEY (`ID_Prof`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Clase` (
  `ID_Clase` INT NOT NULL AUTO_INCREMENT,
  `Denumire` VARCHAR(50),
  `ID_t_profil` INT,
  PRIMARY KEY (`ID_Clase`),
  KEY `idx_Clase_ID_t_profil` (`ID_t_profil`),
  CONSTRAINT `fk_Clase_Trepte_profiluri`
    FOREIGN KEY (`ID_t_profil`)
    REFERENCES `Trepte_profiluri` (`ID_Trepte`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Elevi` (
  `ID_Elev` INT NOT NULL AUTO_INCREMENT,
  `Nume` VARCHAR(100),
  `Prenume` VARCHAR(100),
  `Data_nasterii` DATE,
  `Gen` VARCHAR(10),
  `Limba_de_instruire` VARCHAR(50),
  `Id_clasa` INT,
  `Statut` VARCHAR(50),
  `Adresa` VARCHAR(255),
  `Telefon` VARCHAR(20),
  `Email` VARCHAR(150),
  `Foto` BLOB,
  PRIMARY KEY (`ID_Elev`),
  KEY `idx_Elevi_Id_clasa` (`Id_clasa`),
  CONSTRAINT `fk_Elevi_Clase`
    FOREIGN KEY (`Id_clasa`)
    REFERENCES `Clase` (`ID_Clase`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Varianta_predare` (
  `ID_Varianta` INT NOT NULL AUTO_INCREMENT,
  `ID_Prof` INT,
  `ID_Disciplina` INT,
  PRIMARY KEY (`ID_Varianta`),
  KEY `idx_Varianta_predare_ID_Prof` (`ID_Prof`),
  KEY `idx_Varianta_predare_ID_Disciplina` (`ID_Disciplina`),
  CONSTRAINT `fk_Varianta_predare_Profesori`
    FOREIGN KEY (`ID_Prof`)
    REFERENCES `Profesori` (`ID_Prof`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_Varianta_predare_Discipline`
    FOREIGN KEY (`ID_Disciplina`)
    REFERENCES `Discipline` (`ID_Discipline`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Orar` (
  `ID_Lectii` INT NOT NULL AUTO_INCREMENT,
  `ID_Clasa` INT,
  `Ziua` VARCHAR(20),
  `Nr_Lectiei` INT,
  `ID_Varianta_predare` INT,
  PRIMARY KEY (`ID_Lectii`),
  KEY `idx_Orar_ID_Clasa` (`ID_Clasa`),
  KEY `idx_Orar_ID_Varianta_predare` (`ID_Varianta_predare`),
  CONSTRAINT `fk_Orar_Clase`
    FOREIGN KEY (`ID_Clasa`)
    REFERENCES `Clase` (`ID_Clase`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_Orar_Varianta_predare`
    FOREIGN KEY (`ID_Varianta_predare`)
    REFERENCES `Varianta_predare` (`ID_Varianta`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Note` (
  `ID_Note` INT NOT NULL AUTO_INCREMENT,
  `ID_Elev` INT,
  `ID_Var_predare` INT,
  `Data` DATE,
  `Valoare` DECIMAL(3,1),
  PRIMARY KEY (`ID_Note`),
  KEY `idx_Note_ID_Elev` (`ID_Elev`),
  KEY `idx_Note_ID_Var_predare` (`ID_Var_predare`),
  CONSTRAINT `fk_Note_Elevi`
    FOREIGN KEY (`ID_Elev`)
    REFERENCES `Elevi` (`ID_Elev`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_Note_Varianta_predare`
    FOREIGN KEY (`ID_Var_predare`)
    REFERENCES `Varianta_predare` (`ID_Varianta`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `Absente` (
  `ID_Abs` INT NOT NULL AUTO_INCREMENT,
  `ID_Elev` INT,
  `Data` DATE,
  `Nr_Abs` INT,
  `Motiv` VARCHAR(255),
  PRIMARY KEY (`ID_Abs`),
  KEY `idx_Absente_ID_Elev` (`ID_Elev`),
  CONSTRAINT `fk_Absente_Elevi`
    FOREIGN KEY (`ID_Elev`)
    REFERENCES `Elevi` (`ID_Elev`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
