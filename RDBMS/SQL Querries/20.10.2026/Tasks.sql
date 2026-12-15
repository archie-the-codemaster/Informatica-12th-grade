Use schooldb;
-- 1. Sarcina 1. Viziunea „ListaElevilor”
Create view lista_elevi_view as
	Select * from Elevi
		Where Id_clasa = 1
			Order by Nume, Prenume;
            
Select * from lista_elevi_view;

-- 2. Sarcina 2. Viziunea „ListaClaselor”
Create view lista_claselor_view as
	Select Denumire, ID_tr_profil from Clase 
		Inner join Variante_predare 
			on Clase.ID_tr_profil = Variante_predare.ID_Variante;	-- An de studiu nu exista in table, dar se adauga usor 

Select * from lista_claselor_view;
-- 3. Sarcina 3. Viziunea „ListaProfesorilor” creați o viziune cu numele, prenumele și specialitatea profesorilor.
Create view lista_prof_view as
	Select Nume, Prenume from Profesori -- Disciplina tot ar trebui sa fie selectata
			Order by Nume asc;

Select * from lista_prof_view;
	-- Where disciplina = x (Nu am disciplina in tabel, so this should pull it)
    
-- 4. Sarcina 4. Viziunea „EleviClase” - creați o viziune care afișează numele și prenumele elevului, denumirea clasei, profilul și anul de studiu.
Create view elevi_clase_view as
	Select * from Elevi 
		Inner join Clase  on
			Elevi.id_clasa = Clase.ID_Clase;
	

Select Nume, Prenume, Denumire from elevi_clase_view;
Select * from elevi_clase_view
	Where ID_tr_profil = 2;
Select Nume, Prenume, Denumire from elevi_clase_view;

-- 6.  Sarcina 6. Viziunea „StatisticaClaselor” - creați o viziune care calculează numărul de elevi pentru fiecare clasă.
Create view stat_clas_view as
	Select c.ID_Clase, c.Denumire as Clasa, COUNT(e.ID_Elev) as Nr_elevi
		From Clase c
			Left join Elevi e on e.Id_clasa = c.ID_Clase
				Group by c.ID_Clase, c.Denumire;

Select * from stat_clas_view;		


