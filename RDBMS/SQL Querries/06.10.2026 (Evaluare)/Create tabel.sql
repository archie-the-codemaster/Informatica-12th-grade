USE animale;

CREATE TABLE date_proprietar (
    IDNP BIGINT AUTO_INCREMENT PRIMARY KEY,
    Nume VARCHAR(30) NOT NULL,
    Prenume VARCHAR(30) NOT NULL,
    Gen VARCHAR(10) NOT NULL,
    Varsta TINYINT NOT NULL
);

CREATE TABLE date_generale_animale (
	ID INT AUTO_INCREMENT PRIMARY KEY,
    CNP INT,
    Nume VARCHAR(30),
    Prenume VARCHAR(30) NOT NULL,
    ID_Proprietar BIGINT NOT NULL,
    FOREIGN KEY (ID_Proprietar) REFERENCES date_proprietar(IDNP)
);

CREATE TABLE date_specifice_animal (
    CNP INT PRIMARY KEY,
    Specie VARCHAR(40) NOT NULL,
    Gen VARCHAR(10) NOT NULL,
    Prezenta_blana BOOL NOT NULL,
    Culoare_blana VARCHAR(30),
    Culoare_ochi VARCHAR(30) NOT NULL,
    Varsta TINYINT,
    FOREIGN KEY (CNP) REFERENCES date_generale_animale(ID)
);
