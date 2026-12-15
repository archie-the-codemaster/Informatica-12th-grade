USE animale;

INSERT INTO date_proprietar (Nume, Prenume, Gen, Varsta) VALUES
('Popescu', 'Ion', 'Masculin', 34),
('Rusu', 'Maria', 'Feminin', 28),
('Ceban', 'Andrei', 'Masculin', 45),
('Munteanu', 'Elena', 'Feminin', 52);

INSERT INTO date_generale_animale (CNP, Nume, Prenume, ID_Proprietar) VALUES
(100124,'Popescu', 'Rex', 1),
(NULL,'Popescu', 'Mia', 1),
(20, 'Rusu', 'Luna', 2),
(3467,'Ceban', 'Coco', 3),
(NULL,'Munteanu', 'Max', 4);

INSERT INTO date_specifice_animal
    (CNP, Specie, Gen, Prezenta_blana, Culoare_blana, Culoare_ochi, Varsta) VALUES
(1, 'Câine', 'Masculin', TRUE,  'Maro',  'Căprui', 5),
(2, 'Pisică', 'Feminin', TRUE,  'Gri',   'Verzi',  3),
(3, 'Pisică', 'Feminin', TRUE,  'Alb',   'Albaștri', 2),
(4, 'Papagal', 'Masculin', FALSE, NULL,  'Negri',  4),
(5, 'Câine', 'Masculin', TRUE,  'Negru', 'Căprui', 7);