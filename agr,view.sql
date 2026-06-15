create database college;
use college;
show tables;
select * from studentgradesandprograms;
select * from student_marks;

select substr("-----",5,6) as extractstring;

select count(*) from studentgradesandprograms where student_ID regexp '^1';

select count(*) from studentgradesandprograms where schoolName regexp 'i';

select count(*) from studentgradesandprograms where schoolName regexp '%i';

select count(schoolName) from studentgradesandprograms where schoolName regexp 'ior';

select avg(gradePercentage) from studentgradesandprograms where classType regexp 'ENG';

select count(*) from studentgradesandprograms where schoolName like '[i]' or '[h]';

use SRSML;

select * from emp_hire_100626;

select * from manage_emp_100626;

select * from working_emp_10626;

insert into working_emp_10626 values
('karthik','reddy',109,26,'tirupati','ap');

insert into working_emp_10626 values
('kiran','kumar',110,30,'mpl','ap');

select first_name
from emp_hire_100626
where
salary> (select avg(salary) from emp_hire_100626);

select *
from emp_hire_100626
where
salary> (select salary from emp_hire_100626 where emp_id=3);

select max(salary)
from emp_hire_100626;

select *
from emp_hire_100626
where 
salary = (select max(salary) from emp_hire_100626);

select max(salary) as s_h_s
from emp_hire_100626
where 
salary <(select max(salary) from emp_hire_100626);

select *
from emp_hire_100626
where 

salary = (select max(salary) from emp_hire_100626
where
salary < (select max(salary) from emp_hire_100626));

select *
from emp_hire_100626
where 
salary = (select max(salary) from emp_hire_100626
where
salary < (select max(salary) from emp_hire_100626
where 
salary < (select max(salary)from emp_hire_100626)));


create view oldemp as
select * from emp_hire_100626
where age > 23;
select * from oldemp;


create view emp_F as
select first_name,age,title,gender
from emp_hire_100626
where gender='female';
select * from emp_F;


create view old_emp_data as
select first_name, last_name, age
from emp_hire_100626
where age IN (select age from working_emp_10626 where age > 25);
select * from old_emp_data;
