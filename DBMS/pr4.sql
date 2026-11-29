create database library;
use library;
create table borrower(r_id int primary key,name varchar(20),d_issue date not null ,n_book varchar(20),status char(1) not null);
create table fine(r_id int,d_return date not null,amt int,foreign key(r_id)references borrower(r_id));
desc borrower;
desc fine;
insert into borrower values(1,'Amruta','2026-08-01','MySQL','I');
insert into borrower values(2,'Sid','2026-07-20','Computer','I');
insert into borrower values(3,'Swarali','2026-08-25','Operating','I');
insert into borrower values(4,'Bhavesh','2026-07-15','Comp Design','I');
insert into borrower values(5,'Chaitali','2026-08-20','IOT','I');
select *from borrower;

DELIMITER //
create procedure A(in rollno1 int, in name1 varchar(50))
begin
	declare i_date date;
	declare diff int;
    declare fine_amt int ;
    declare exit handler for sqlexception
    
    begin
		select 'An error occured!' as message;
	end;
    select d_issue into i_date from borrower where r_id=rollno1 and n_book = name1;
    if diff >=15 and diff<=30 then 
		set fine_amt =diff * 5;
		insert into fine  values(rollno1,curdate(),fine_amt);
	elseif diff > 30 then
		set fine_amt=(30*5)+((diff - 30) * 50);
        insert into fine  values(rollno1,curdate(),fine_amt);
	end if;
    
    update borrower set status='R' where r_id=rollno1 and n_book=name1;
    select concat('Book returned successfully . Fine: Rs. ' ,fine_amt)as result;
end //
DELIMITER ;


select *from borrower;
select *from fine;