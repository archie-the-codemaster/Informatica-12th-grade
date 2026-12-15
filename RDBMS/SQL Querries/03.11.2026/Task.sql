Use `school`;

DELIMITER //

Create procedure `sp_adauga_trei_discipline`(
    in p_disciplina_1 Varchar(100),
    in p_disciplina_2 Varchar(100),
    in p_disciplina_3 Varchar(100)
)
begin
    insert into `Discipline` (`Denumire`)
    Values
        (p_disciplina_1),
        (p_disciplina_2),
        (p_disciplina_3);
end//

Create procedure `sp_actualizeaza_note_elev`(
    in p_id_elev int,
    in p_id_disciplina int,
    in p_prag DECIMAL(3,1),
    in p_nota_noua DECIMAL(3,1)
)
begin
    Update `Note` n
    inner join `Varianta_predare` vp
        on n.`ID_Var_predare` = vp.`ID_Varianta`
    set n.`Valoare` = p_nota_noua
    where n.`ID_Elev` = p_id_elev
      and vp.`ID_Disciplina` = p_id_disciplina
      and n.`Valoare` < p_prag;
end//


Create procedure `sp_sterge_elevi_cu_note_sub_5`()
begin


    delete a
    from `Absente` a
    inner join `tmp_elevi_de_sters` t
        on a.`ID_Elev` = t.`ID_Elev`;


    delete n
    from `Note` n
    inner join `tmp_elevi_de_sters` t
        on n.`ID_Elev` = t.`ID_Elev`;


    delete e
    from `Elevi` e
    inner join `tmp_elevi_de_sters` t
        on e.`ID_Elev` = t.`ID_Elev`;
end//

Create procedure `sp_afiseaza_profesori_clasa_a_10a`()
begin
    Select distinct
        p.`Nume`,
        p.`Prenume`
    from `Profesori` p
    inner join `Varianta_predare` vp
        on p.`ID_Prof` = vp.`ID_Prof`
    inner join `Orar` o
        on vp.`ID_Varianta` = o.`ID_Varianta_predare`
    inner join `Clase` c
        on o.`ID_Clasa` = c.`ID_Clase`
    where c.`Denumire` like '10-%'
    Order by p.`Nume`, p.`Prenume`;
end//

DELIMITER ;

 Call sp_adauga_trei_discipline(
     'Chimie',
     'Educație civică',
     'Educație muzicală'
 );

 Call sp_actualizeaza_note_elev(
     1,      
     2,  
     5.0,    
     6.0     
 );

Call sp_sterge_elevi_cu_note_sub_5();

Call sp_afiseaza_profesori_clasa_a_10a();


