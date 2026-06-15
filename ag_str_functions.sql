use srsml;
select * from emp_hire_100626;
select gender,count(*) from emp_hire_100626
group by gender;
select count(gender) from emp_hire_100626;
select title
from emp_hire_100626
group by title;

select min(age) from emp_hire_100626;

select max(salary) from emp_hire_100626;

select sum(salary) from emp_hire_100626;

select round(sum(salary),2) from emp_hire_100626;

select avg(salary) from emp_hire_100626;


select concat(first_name, last_name) from emp_hire_100626;

select trim(first_name) from emp_hire_100626;

select substr(title,2,6) from emp_hire_100626;