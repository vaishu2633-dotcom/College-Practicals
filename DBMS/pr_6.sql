create database roll;
use roll;

create table O_RollCall (rollno int PRIMARY KEY,name varchar(30),attendance int);
INSERT INTO O_RollCall VALUES(1, 'Vaishnavi', 85),(2, 'Sneha', 90),(3, 'Priya', 78),(4, 'Neha', 88),(5, 'Sakshi', 92);
select *from O_RollCall;

create table N_RollCall(rollno INT PRIMARY KEY, name VARCHAR(50),attendance INT);
insert into N_RollCall VALUES(1, 'Vaishnavi', 85),(3, 'Priya', 78);
select *from N_RollCAll;

DELIMITER //
create procedure n1(IN rno1 INT)
begin
    declare rno2 INT;
    declare exit_cond boolean default FALSE;
    declare c1 cursor for select rollno from O_RollCall where rollno > rno1;
    declare continue handler for NOT FOUND SET exit_cond = TRUE;
    OPEN c1;
    l1: LOOP
        fetch c1 INTO rno2;
        IF exit_cond THEN
            close c1;
            leave l1;
        end if;
        if not exists(select *from N_RollCall WHERE rollno = rno2) THEN
            insert INTO N_RollCall SELECT *FROM O_RollCall WHERE rollno = rno2;
        end if;
    end loop l1;
end //

DELIMITER ;

CALL n1(0);

SELECT * FROM N_RollCall;
