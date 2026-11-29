CREATE DATABASE stud;
USE stud;

CREATE TABLE Stud_Marks ( Roll INT PRIMARY KEY, Name VARCHAR(50), Total_Marks INT);
CREATE TABLE Result (Roll INT PRIMARY KEY,Name VARCHAR(50),Class VARCHAR(30));

INSERT INTO Stud_Marks VALUES(1, 'Ravi', 933),(2, 'Sagar', 450),(3, 'Sarita', 1300),(4, 'Avi', 250),(5, 'Raj', 675);


DELIMITER //

CREATE PROCEDURE proc_Grade()
BEGIN
    DECLARE r INT DEFAULT 0;
    DECLARE n VARCHAR(50);
    DECLARE m INT;
    DECLARE grade VARCHAR(30);
    DECLARE total INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    DELETE FROM Result;

    SELECT COUNT(*) INTO total FROM Stud_Marks;

    WHILE r < total DO

        SELECT Name, Total_Marks
        INTO n, m
        FROM Stud_Marks
        ORDER BY Roll
        LIMIT 1 OFFSET r;

        IF m BETWEEN 990 AND 1500 THEN
            SET grade = 'Distinction';
        ELSEIF m BETWEEN 900 AND 989 THEN
            SET grade = 'First Class';
        ELSEIF m BETWEEN 825 AND 899 THEN
            SET grade = 'Higher Second Class';
        ELSE
            SET grade = 'Pass Class';
        END IF;

        INSERT INTO Result (Roll, Name, Class)
        SELECT Roll, Name, grade
        FROM Stud_Marks
        ORDER BY Roll
        LIMIT 1 OFFSET r;

        SET r = r + 1;

    END WHILE;
END //

DELIMITER ;
SET SQL_SAFE_UPDATES = 0;
CALL proc_Grade();
SELECT * FROM Result;