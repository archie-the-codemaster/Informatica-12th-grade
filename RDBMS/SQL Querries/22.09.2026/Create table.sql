
CREATE DATABASE IF NOT EXISTS schooldb;
USE schooldb;

CREATE TABLE Discipline (
    ID_Discipline INT AUTO_INCREMENT PRIMARY KEY,
    Denumire      VARCHAR(100) NOT NULL
);

CREATE TABLE Trepre_profiluri (
    ID_Trepte INT AUTO_INCREMENT PRIMARY KEY,
    Denumire  VARCHAR(100) NOT NULL
);

CREATE TABLE Profesori (
    ID_Prof             INT AUTO_INCREMENT PRIMARY KEY,
    Nume                VARCHAR(100) NOT NULL,
    Prenume             VARCHAR(100) NOT NULL,
    Data_nasterii       DATE,
    Gen                 VARCHAR(10),
    Studii              VARCHAR(150),
    Statut              VARCHAR(50),
    Data_inc_act_munca  DATE,
    Telefon             VARCHAR(20),
    Email               VARCHAR(150),
    Foto                BLOB
);

CREATE TABLE Clase (
    ID_Clase   INT AUTO_INCREMENT PRIMARY KEY,
    Denumire   VARCHAR(50) NOT NULL,
    ID_tr_profil INT,
    FOREIGN KEY (ID_tr_profil) REFERENCES Trepre_profiluri(ID_Trepte)
);

CREATE TABLE Elevi (
    ID_Elev          INT AUTO_INCREMENT PRIMARY KEY,
    Nume             VARCHAR(100) NOT NULL,
    Prenume          VARCHAR(100) NOT NULL,
    Data_nasterii    DATE,
    Gen              VARCHAR(10),
    Limba_de_instruire VARCHAR(50),
    Id_clasa         INT,
    Statut           VARCHAR(50),
    Adresa           VARCHAR(255),
    Telefon          VARCHAR(20),
    Email            VARCHAR(150),
    Foto             BLOB,
    FOREIGN KEY (Id_clasa) REFERENCES Clase(ID_Clase)
);

CREATE TABLE Variante_predare (
    ID_Variante   INT AUTO_INCREMENT PRIMARY KEY,
    ID_Prof       INT,
    ID_Disciplina INT,
    FOREIGN KEY (ID_Prof) REFERENCES Profesori(ID_Prof),
    FOREIGN KEY (ID_Disciplina) REFERENCES Discipline(ID_Discipline)
);

CREATE TABLE Orar (
    ID_Lectii            INT AUTO_INCREMENT PRIMARY KEY,
    ID_Clasa             INT,
    Ziua                 VARCHAR(20),
    Nr_Lectiei           INT,
    ID_Varianta_predare  INT,
    FOREIGN KEY (ID_Clasa) REFERENCES Clase(ID_Clase),
    FOREIGN KEY (ID_Varianta_predare) REFERENCES Variante_predare(ID_Variante)
);

CREATE TABLE Absente (
    ID_Abs   INT AUTO_INCREMENT PRIMARY KEY,
    ID_Elev  INT,
    Data     DATE,
    Nr_Abs   INT,
    Motiv    VARCHAR(255),
    FOREIGN KEY (ID_Elev) REFERENCES Elevi(ID_Elev)
);

CREATE TABLE Note (
    ID_Note       INT AUTO_INCREMENT PRIMARY KEY,
    ID_Elev       INT,
    ID_Var_predare INT,
    Data          DATE,
    Valoare       DECIMAL(3,1),
    FOREIGN KEY (ID_Elev) REFERENCES Elevi(ID_Elev),
    FOREIGN KEY (ID_Var_predare) REFERENCES Variante_predare(ID_Variante)
);