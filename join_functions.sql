use srsml;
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


insert into manage_emp_100626 values
(101,'karthikeya',2),
(102,'kavery',5),
(103,'vyshnavi',3),
(104,'praveen',1),
(105,'gowtham',8);
 select * from emp_hire_100626;


select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
left join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;

select e.emp_id,e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
right join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;

select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
left outer join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id
union
select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
right outer join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;

select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
left join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;

select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e,manage_emp_100626 m
where e.emp_id = m.emp_ndr_mngr_id;

select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
left outer join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;

select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
right outer join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;

select e.first_name, e.title, m.mngr_id, m.mngr_name, m.emp_ndr_mngr_id
from emp_hire_100626 e
inner join manage_emp_100626 m
on e.emp_id = m.emp_ndr_mngr_id;