Use animale;
-- Task 1
Select * from date_generale_animale
	inner join date_specifice_animal
		on (date_generale_animale.ID = date_specifice_animal.CNP)
    where Prezenta_blana = True;
    
-- Task 2
Select * from date_generale_animale
	where CNP is Null;
    
-- Task 3
Select * from date_generale_animale 
	where Prenume like "C%";