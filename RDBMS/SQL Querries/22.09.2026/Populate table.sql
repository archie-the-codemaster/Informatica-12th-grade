USE schooldb;

-- Discipline (IDs 1-6)
INSERT INTO Discipline (Denumire) VALUES
('Matematica'),
('Limba Romana'),
('Informatica'),
('Fizica'),
('Chimie'),
('Istorie');

-- Trepre_profiluri (IDs 1-3)
INSERT INTO Trepre_profiluri (Denumire) VALUES
('Gimnaziu'),
('Liceu - Real'),
('Liceu - Uman');

-- Profesori (IDs 1-4)
INSERT INTO Profesori (Nume, Prenume, Data_nasterii, Gen, Studii, Statut, Data_inc_act_munca, Telefon, Email, Foto) VALUES
('Popescu', 'Ion', '1975-03-14', 'M', 'Universitatea Bucuresti - Matematica', 'Titular', '2000-09-01', '0722111222', 'ion.popescu@scoala.ro', NULL),
('Ionescu', 'Maria', '1982-07-22', 'F', 'Universitatea Iasi - Litere', 'Titular', '2008-09-01', '0733222333', 'maria.ionescu@scoala.ro', NULL),
('Georgescu', 'Andrei', '1990-01-10', 'M', 'Universitatea Cluj - Informatica', 'Debutant', '2018-09-01', '0744333444', 'andrei.georgescu@scoala.ro', NULL),
('Dumitrescu', 'Elena', '1978-11-05', 'F', 'Universitatea Bucuresti - Fizica', 'Titular', '2003-09-01', '0755444555', 'elena.dumitrescu@scoala.ro', NULL);

-- Clase (IDs 1-3)
INSERT INTO Clase (Denumire, ID_tr_profil) VALUES
('9A', 2),
('10B', 3),
('5C', 1);

-- Elevi (IDs 1-5)
INSERT INTO Elevi (Nume, Prenume, Data_nasterii, Gen, Limba_de_instruire, Id_clasa, Statut, Adresa, Telefon, Email, Foto) VALUES
('Stan', 'Vlad', '2009-05-12', 'M', 'Romana', 1, 'Activ', 'Str. Florilor 12, Chisinau', '0611111111', 'vlad.stan@elev.ro', NULL),
('Munteanu', 'Ana', '2009-08-03', 'F', 'Romana', 1, 'Activ', 'Str. Salcamilor 4, Chisinau', '0622222222', 'ana.munteanu@elev.ro', NULL),
('Radu', 'Mihai', '2008-02-19', 'M', 'Romana', 2, 'Activ', 'Str. Trandafirilor 7, Chisinau', '0633333333', 'mihai.radu@elev.ro', NULL),
('Constantin', 'Ioana', '2008-12-01', 'F', 'Romana', 2, 'Activ', 'Str. Teilor 9, Chisinau', '0644444444', 'ioana.constantin@elev.ro', NULL),
('Barbu', 'Alex', '2013-04-27', 'M', 'Romana', 3, 'Activ', 'Str. Nucilor 2, Chisinau', '0655555555', 'alex.barbu@elev.ro', NULL);

-- Variante_predare (IDs 1-4)
INSERT INTO Variante_predare (ID_Prof, ID_Disciplina) VALUES
(1, 1), -- Popescu -> Matematica
(2, 2), -- Ionescu -> Limba Romana
(3, 3), -- Georgescu -> Informatica
(4, 4); -- Dumitrescu -> Fizica

-- Orar (IDs 1-6)
INSERT INTO Orar (ID_Clasa, Ziua, Nr_Lectiei, ID_Varianta_predare) VALUES
(1, 'Luni', 1, 1),
(1, 'Luni', 2, 3),
(1, 'Marti', 1, 4),
(2, 'Luni', 1, 2),
(2, 'Marti', 2, 1),
(3, 'Miercuri', 1, 2);

-- Absente (IDs 1-4)
INSERT INTO Absente (ID_Elev, Data, Nr_Abs, Motiv) VALUES
(1, '2026-09-10', 2, 'Motivata - medical'),
(2, '2026-09-11', 1, 'Nemotivata'),
(3, '2026-09-12', 3, 'Motivata - familie'),
(5, '2026-09-15', 1, 'Nemotivata');

-- Note (IDs 1-6)
INSERT INTO Note (ID_Elev, ID_Var_predare, Data, Valoare) VALUES
(1, 1, '2026-09-20', 9.5),
(1, 3, '2026-09-21', 8.0),
(2, 2, '2026-09-20', 10.0),
(3, 4, '2026-09-22', 7.5),
(4, 1, '2026-09-22', 6.0),
(5, 2, '2026-09-23', 9.0);