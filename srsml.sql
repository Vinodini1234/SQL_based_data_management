create database SRSML;

use SRSML;

create table emp_hire_100626
(
emp_id int not null,
first_name varchar(30),
last_name varchar(20),
title varchar(40),
age int,
primary key(emp_id)
);

create table manage_emp_100626
(
mngr_id int not null,
mngr_name varchar(30),
emp_ndr_mngr_id int,
foreign key(emp_ndr_mngr_id) references emp_hire_100626(emp_id),
primary key(mngr_id)
);

create table working_emp_10626
(
first_name varchar(30),
last_name varchar(30),
id int unique not null,
age int,
city varchar(40),
state varchar(30),
primary key(id)
);

desc table emp_hire_100626;

desc emp_hire_100626;

alter table
emp_hire_100626
add salary int;

alter table
emp_hire_100626
modify salary float;

alter table
emp_hire_100626
add rand int;

alter table
emp_hire_100626
drop rand;

alter table 
emp_hire_100626
add gender varchar(6);

insert into emp_hire_100626 values
(01,'karthik','reddy','data analyst',26,30000,'male'),
(02,'kamal','shaik','data scientist',25,25000,'male'),
(03,'kavya','pujari','administrator',22,26000,'female'),
(04,'lavanya','kapu','assistent admin',21,16000,'female'),
(05,'mounika','shaka','developer',22,20000,'female'),
(06,'naveen','shaka','compounder',23,10000,'male'),
(07,'prathik','madela','data developer',29,40000,'male'),
(08,'pravalika','chowdary','tester',23,15000,'female'),
(09,'rayan','singh','manager',30,55000,'male'),
(10,'satya','sheti','assistent manager',25,30000,'female');



alter table
manage_emp_100626
modify mngr_name varchar(40);

desc manage_emp_100626;


desc working_emp_10626;

insert into working_emp_10626 values
('hari','krishna',101,23,'kadapa','ap'),
('gopi','laal',102,25,'rayachoty','ap'),
('priya','shakthi',103,24,'mpl','ap'),
('shankar','kumar',104,40,'hydarabad','tgl'),
('kavery','shaty',105,43,'chenni','tamilnadu'),
('krupa','shanthi',106,39,'bangaluru','karnataka'),
('praveen','kumar',107,42,'rayachoti','ap'),
('shantha','kumari',108,36,'rayachoti','ap');

select id,first_name as fname, age from working_emp_10626;
select count(*) from working_emp_10626;
select count(*) from emp_hire_100626;
select count(*) from manage_emp_100626;
select id,first_name as fname, age from working_emp_10626 where age>=30;
select id,last_name as lname, age, city, state from working_emp_10626 where age=40 or age=39;
select * from working_emp_10626 where age like 23;
select * from working_emp_10626 where first_name like '%p';
select * from working_emp_10626 where first_name like 'p%';
select * from working_emp_10626 where city like '%a%';
select * from working_emp_10626 where age>25 and age<40;
select * from working_emp_10626 where age<25 or age>40;


insert into emp_hire_100626 values
(11,'kana','karthi','programmer',26,35000.00,'male');

set SQL_SAFE_UPDATES=0;

update emp_hire_100626 set last_name='williams' where first_name='naveen';
update emp_hire_100626 set age=age+1 where first_name='kana';
update emp_hire_100626 set title='secretarie' where title='administrator';
update emp_hire_100626 set salary=salary+3500 where salary<30000;
update emp_hire_100626 set salary=salary+4500 where salary>33500;
update emp_hire_100626 set title='programmer 1' where title='programmer';
update emp_hire_100626 set title='sr.data developer' where title='data developer';


delete from emp_hire_100626 where title='compounder';


 select * from emp_hire_100626;

select * from manage_emp_100626;

select *from working_emp_10626;