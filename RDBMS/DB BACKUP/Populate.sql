-- Fictional seed data for the `school` database.
-- MySQL 8.4+
-- Run AFTER school_database.sql.
-- This script is intended for a fresh/empty school database and should be run once.
-- All names and contact details are fictional; example.test is a reserved example domain.

USE `school`;
SET NAMES utf8mb4;

START TRANSACTION;

-- Educational levels / profiles
INSERT INTO `Trepte_profiluri` (`ID_Trepte`, `Denumire`) VALUES
(1, 'Gimnazial'),
(2, 'Liceal - profil real'),
(3, 'Liceal - profil umanist');

-- Subjects
INSERT INTO `Discipline` (`ID_Discipline`, `Denumire`) VALUES
(1, 'Limba și literatura română'),
(2, 'Matematică'),
(3, 'Istorie'),
(4, 'Geografie'),
(5, 'Biologie'),
(6, 'Fizică'),
(7, 'Informatică'),
(8, 'Limba engleză');

-- Teachers
INSERT INTO `Profesori`
(`ID_Prof`, `Nume`, `Prenume`, `Data_nasterii`, `Gen`, `Studii`, `Statut`,
 `Data_inc_act_munca`, `Telefon`, `Email`) VALUES
(1, 'Popescu', 'Elena', '1982-04-12', 'Feminin', 'Limba și literatura română', 'Titular', '2007-09-01', '+37360000001', 'elena.popescu@example.test'),
(2, 'Rusu', 'Mihai', '1978-11-03', 'Masculin', 'Matematică', 'Titular', '2002-09-01', '+37360000002', 'mihai.rusu@example.test'),
(3, 'Ceban', 'Irina', '1987-02-19', 'Feminin', 'Istorie', 'Titular', '2011-09-01', '+37360000003', 'irina.ceban@example.test'),
(4, 'Munteanu', 'Andrei', '1985-07-25', 'Masculin', 'Geografie și științe ale mediului', 'Titular', '2010-09-01', '+37360000004', 'andrei.munteanu@example.test'),
(5, 'Rotaru', 'Natalia', '1990-01-08', 'Feminin', 'Informatică', 'Titular', '2015-09-01', '+37360000005', 'natalia.rotaru@example.test'),
(6, 'Lupu', 'Victor', '1980-09-14', 'Masculin', 'Fizică și astronomie', 'Titular', '2005-09-01', '+37360000006', 'victor.lupu@example.test');

-- Classes
INSERT INTO `Clase` (`ID_Clase`, `Denumire`, `ID_t_profil`) VALUES
(1, '7-A', 1),
(2, '8-B', 1),
(3, '10-A', 2),
(4, '11-B', 3);

-- Students
INSERT INTO `Elevi`
(`ID_Elev`, `Nume`, `Prenume`, `Data_nasterii`, `Gen`, `Limba_de_instruire`,
 `Id_clasa`, `Statut`, `Adresa`, `Telefon`, `Email`) VALUES
(1, 'Ionescu', 'Maria', '2012-03-14', 'Feminin', 'Română', 1, 'Activ', 'Chișinău', '+37361000001', 'maria.ionescu@example.test'),
(2, 'Ciobanu', 'David', '2012-06-22', 'Masculin', 'Română', 1, 'Activ', 'Chișinău', '+37361000002', 'david.ciobanu@example.test'),
(3, 'Moraru', 'Ana', '2012-09-05', 'Feminin', 'Română', 1, 'Activ', 'Durlești', '+37361000003', 'ana.moraru@example.test'),
(4, 'Dumitru', 'Radu', '2012-12-17', 'Masculin', 'Română', 1, 'Activ', 'Chișinău', '+37361000004', 'radu.dumitru@example.test'),

(5, 'Cojocaru', 'Sofia', '2011-01-29', 'Feminin', 'Română', 2, 'Activ', 'Chișinău', '+37361000005', 'sofia.cojocaru@example.test'),
(6, 'Muntean', 'Alexandru', '2011-04-11', 'Masculin', 'Română', 2, 'Activ', 'Codru', '+37361000006', 'alexandru.muntean@example.test'),
(7, 'Rusu', 'Irina', '2011-08-30', 'Feminin', 'Română', 2, 'Activ', 'Chișinău', '+37361000007', 'irina.rusu@example.test'),
(8, 'Balan', 'Matei', '2011-11-08', 'Masculin', 'Română', 2, 'Activ', 'Chișinău', '+37361000008', 'matei.balan@example.test'),

(9, 'Popa', 'Victor', '2009-02-13', 'Masculin', 'Română', 3, 'Activ', 'Chișinău', '+37361000009', 'victor.popa@example.test'),
(10, 'Grosu', 'Daria', '2009-05-26', 'Feminin', 'Română', 3, 'Activ', 'Stăuceni', '+37361000010', 'daria.grosu@example.test'),
(11, 'Sandu', 'Nicu', '2009-07-19', 'Masculin', 'Română', 3, 'Activ', 'Chișinău', '+37361000011', 'nicu.sandu@example.test'),
(12, 'Marin', 'Elisa', '2009-10-02', 'Feminin', 'Română', 3, 'Activ', 'Chișinău', '+37361000012', 'elisa.marin@example.test'),

(13, 'Plămădeală', 'Teodora', '2008-01-16', 'Feminin', 'Română', 4, 'Activ', 'Chișinău', '+37361000013', 'teodora.plamadeala@example.test'),
(14, 'Enache', 'Ștefan', '2008-04-07', 'Masculin', 'Română', 4, 'Activ', 'Durlești', '+37361000014', 'stefan.enache@example.test'),
(15, 'Frunză', 'Ioana', '2008-08-21', 'Feminin', 'Română', 4, 'Activ', 'Chișinău', '+37361000015', 'ioana.frunza@example.test'),
(16, 'Bucur', 'Cristian', '2008-11-12', 'Masculin', 'Română', 4, 'Activ', 'Chișinău', '+37361000016', 'cristian.bucur@example.test');

-- Teacher / subject assignments
INSERT INTO `Varianta_predare` (`ID_Varianta`, `ID_Prof`, `ID_Disciplina`) VALUES
(1, 1, 1),  -- Popescu: Romanian
(2, 2, 2),  -- Rusu: Mathematics
(3, 3, 3),  -- Ceban: History
(4, 4, 4),  -- Munteanu: Geography
(5, 5, 7),  -- Rotaru: Informatics
(6, 6, 6),  -- Lupu: Physics
(7, 1, 8),  -- Popescu: English (sample multi-subject assignment)
(8, 2, 5),  -- Rusu: Biology (sample multi-subject assignment)
(9, 3, 1),  -- Ceban: Romanian (additional assignment)
(10, 4, 3), -- Munteanu: History (additional assignment)
(11, 5, 2), -- Rotaru: Mathematics (additional assignment)
(12, 6, 4); -- Lupu: Geography (additional assignment)

-- Weekly timetable: day names are stored as Romanian text.
INSERT INTO `Orar` (`ID_Lectii`, `ID_Clasa`, `Ziua`, `Nr_Lectiei`, `ID_Varianta_predare`) VALUES
(1, 1, 'Luni', 1, 1),
(2, 1, 'Luni', 2, 2),
(3, 1, 'Luni', 3, 4),
(4, 1, 'Marți', 1, 3),
(5, 1, 'Marți', 2, 5),

(6, 2, 'Luni', 1, 2),
(7, 2, 'Luni', 2, 1),
(8, 2, 'Marți', 1, 4),
(9, 2, 'Marți', 2, 6),
(10, 2, 'Miercuri', 1, 5),

(11, 3, 'Luni', 1, 2),
(12, 3, 'Luni', 2, 6),
(13, 3, 'Marți', 1, 7),
(14, 3, 'Marți', 2, 5),
(15, 3, 'Miercuri', 1, 3),

(16, 4, 'Luni', 1, 1),
(17, 4, 'Luni', 2, 3),
(18, 4, 'Marți', 1, 8),
(19, 4, 'Marți', 2, 4),
(20, 4, 'Miercuri', 1, 7);

-- Grades (fictional values on a 1-10 scale).
INSERT INTO `Note` (`ID_Note`, `ID_Elev`, `ID_Var_predare`, `Data`, `Valoare`) VALUES
(1, 1, 1, '2026-09-15', 9.0),
(2, 1, 2, '2026-09-18', 8.5),
(3, 2, 1, '2026-09-15', 8.0),
(4, 2, 2, '2026-09-18', 7.0),
(5, 3, 1, '2026-09-16', 10.0),
(6, 3, 4, '2026-09-21', 9.0),
(7, 4, 2, '2026-09-18', 6.5),
(8, 4, 3, '2026-09-22', 8.0),

(9, 5, 1, '2026-09-16', 9.5),
(10, 5, 2, '2026-09-17', 10.0),
(11, 6, 2, '2026-09-17', 7.5),
(12, 6, 6, '2026-09-23', 8.0),
(13, 7, 3, '2026-09-22', 9.0),
(14, 7, 4, '2026-09-24', 8.5),
(15, 8, 1, '2026-09-16', 7.0),
(16, 8, 5, '2026-09-25', 9.0),

(17, 9, 2, '2026-09-17', 8.0),
(18, 9, 6, '2026-09-23', 9.0),
(19, 10, 7, '2026-09-22', 10.0),
(20, 10, 5, '2026-09-25', 9.5),
(21, 11, 3, '2026-09-22', 7.0),
(22, 12, 2, '2026-09-17', 9.0),
(23, 13, 1, '2026-09-16', 10.0),
(24, 14, 3, '2026-09-22', 8.5);

-- Absences (Nr_Abs is the number of lesson periods missed on that date).
INSERT INTO `Absente` (`ID_Abs`, `ID_Elev`, `Data`, `Nr_Abs`, `Motiv`) VALUES
(1, 2, '2026-09-14', 2, 'Motiv medical'),
(2, 4, '2026-09-18', 1, 'Motiv familial'),
(3, 5, '2026-09-21', 1, 'Motiv medical'),
(4, 7, '2026-09-23', 2, 'Motiv medical'),
(5, 9, '2026-09-24', 1, 'Motiv necunoscut'),
(6, 10, '2026-09-28', 3, 'Motiv familial'),
(7, 13, '2026-09-29', 1, 'Motiv medical'),
(8, 16, '2026-09-30', 2, 'Motiv medical');

COMMIT;

-- Quick sanity checks
SELECT 'Trepte_profiluri' AS tabel, COUNT(*) AS inregistrari FROM `Trepte_profiluri`
UNION ALL SELECT 'Discipline', COUNT(*) FROM `Discipline`
UNION ALL SELECT 'Profesori', COUNT(*) FROM `Profesori`
UNION ALL SELECT 'Clase', COUNT(*) FROM `Clase`
UNION ALL SELECT 'Elevi', COUNT(*) FROM `Elevi`
UNION ALL SELECT 'Varianta_predare', COUNT(*) FROM `Varianta_predare`
UNION ALL SELECT 'Orar', COUNT(*) FROM `Orar`
UNION ALL SELECT 'Note', COUNT(*) FROM `Note`
UNION ALL SELECT 'Absente', COUNT(*) FROM `Absente`;
