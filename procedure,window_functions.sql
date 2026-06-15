show databases;
use srsml;
show tables;
select * from emp_hire_100626;
select * from manage_emp_100626;
select * from working_emp_10626;

select first_name as fname, age, title as job_role, salary
from emp_hire_100626
order by salary desc limit 11;

delimiter &&
create procedure order_emp_hire_130626(in num int)
begin
select first_name as fname, age, title as job_role, salary
from emp_hire_100626
order by salary desc limit 11;
end &&
delimiter ;

call order_emp_hire_130626(1);


set SQL_SAFE_UPDATEs=0;

update emp_hire_100626 set salary= 35000 where emp_id=2;

delimiter //
create procedure update_emp_hire_100626_1(in num int , in fname varchar(30))
begin
update emp_hire_100626 set salary=num where fname=first_name;
end //
delimiter ;

call update_emp_hire_100626_1(35000,'lavanya');


delimiter //
create procedure upd_emp_hire_100626(in num int , in id int)
begin
update emp_hire_100626 set salary=num where id=emp_id;
end //
delimiter ;

call upd_emp_hire_100626(4000,3);


delimiter //
create procedure e_h_1(in var varchar(25),out t_w int)
begin
select count(*) from emp_hire_100626 where last_name=var into t_w;
end //
delimiter ;
call e_h_1('kapu',@total_count);
select @total_count as e_h_1;



use college;
show tables;

select * from data_science_job_posts_2025;

select * from student_marks;

create table std_m as
select sum(Marks),number_courses from student_marks group by number_courses;
select * from std_m;


select a.time_study,a.*,avg(marks)
over (partition by number_courses) 
from student_marks a;


select a.time_study,a.*,sum(marks)
over (partition by number_courses) 
from student_marks a;

select row_number() over (order by Marks)
as row_num,number_courses from student_marks
order by Marks;

select row_number() over (order by time_study)
as row_num,Marks from student_marks
order by time_study;


select Marks, rank() 
over( order by Marks desc ) as test_result
from student_marks;

select *,first_value(number_courses) 
over (order by time_study desc) as bright_study 
from student_marks;