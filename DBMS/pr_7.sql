create database LibraryDB;
USE LibraryDB;

CREATE TABLE Library (Book_ID int primary key , Book_Name varchar(100), Author varchar(100), Price decimal(10,2), Quantity int);

INSERT INTO Library VALUES (1, 'DBMS', 'A', 500.00, 10), (2, 'Operating System', 'B', 600.00, 8), (3, 'Computer Networks', 'Tane', 700.00, 5),(4, 'Python Programming', 'Lutz', 550.00, 12);
SELECT * FROM Library;

CREATE TABLE Library_Audit (Audit_ID int auto_increment primary key, Book_ID int, Book_Name varchar(100), Author varchar(100), price decimal(10,2),Quantity INT, Action_Type varchar(20), Action_Date datetime);

DELIMITER //

create trigger up_library
before update on Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit
    (Book_ID, Book_Name, Author, Price, Quantity, Action_Type, Action_Date)
    VALUES
    (old.Book_ID, old.Book_Name, old.Author, old.Price, old.Quantity,
     'UPDATE', NOW());
END //

DELIMITER ;

SELECT * FROM Library;

UPDATE Library SET Price = 600 WHERE Book_ID = 1;
SELECT * FROM Library_Audit;

DELIMITER //

create trigger tr_del_Library
before delete on Library
FOR EACH ROW
begin
    INSERT INTO Library_Audit
    VALUES
    (NULL, OLD.Book_ID, OLD.Book_Name, OLD.Author,
     OLD.Price, OLD.Quantity, 'DELETE', NOW());
END //

DELIMITER ;

delete from Library WHERE Book_ID = 2;
SELECT * FROM Library_Audit;
SELECT * FROM Library;