Use school;

DELIMITER //

CREATE FUNCTION fn_GetVarstaElev(p_data_nasterii DATE)
RETURNS INT
NOT DETERMINISTIC
NO SQL
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, p_data_nasterii, CURDATE());
END //

DELIMITER ;

SELECT ID_Elev, Nume, Prenume, Data_nasterii,
       fn_GetVarstaElev(Data_nasterii) AS Varsta
FROM Elevi;

-- 2.

DELIMITER //

CREATE FUNCTION fn_CalculeazaMediaElev(p_id_elev INT)
RETURNS DECIMAL(4,2)
READS SQL DATA
BEGIN
    DECLARE v_media DECIMAL(4,2);

    SELECT AVG(valoare) INTO v_media
    FROM Note
    WHERE id_elev = p_id_elev;

    RETURN IFNULL(v_media, 0.00);
END //

CREATE FUNCTION fn_GetStatusElev(p_id_elev INT)
RETURNS VARCHAR(15)
READS SQL DATA
BEGIN
    IF fn_CalculeazaMediaElev(p_id_elev) >= 5.00 THEN
        RETURN 'Promovat';
    END IF;
    RETURN 'Corigent';
END //

DELIMITER ;

SELECT Nume, Prenume,
       fn_CalculeazaMediaElev(id_elev) AS Media,
       fn_GetStatusElev(id_elev)       AS Status
FROM Elevi;
