create database factory;

use factory;

create table employees(
id int primary key,
name varchar(50),
salary int,
city varchar(50)
);


insert into employees
values(1,'jebaraj', 40000, 'chennai'),
(2,'arun',35000, 'chennai'),
(3, 'vinoth', 500000, 'bangalore'),
(4, 'harish', 45000, 'mumbai');

select * from employees;

select * from employees
where salary > 450000;

update employees
set salary = 50000
where id = 3;

alter table employees
add column email varchar(50);

update employees
set email = 'jebarajgmail.com'
where id = 1;

update employees
set email = 'arungmail.com'
where id = 2;

update employees
set email = 'vinothgmail.com'
where id = 3;

update employees
set email = 'harishgmail.com'
where id = 4;

select name from employees
where city in ('chennai' , 'bangalore')
and salary between 30000 and 60000;

select name, salary from employees
order by salary;

select name, salary from employees
order by salary desc;

select name, salary from employees
order by salary limit 2;

select distinct city from employees;

select distinct name , city from employees;

select * from employees;

select * from employees
where city is null;

select * from employees
where city is not null;

alter table employees
add column manager_id int;

select * from employees;

select id , coalesce(manager_id,0) from employees
where manager_id is null;

select * from employees;

UPDATE employees

SET manager_id = 0
WHERE manager_id IS NULL;


SET SQL_SAFE_UPDATES = 0;

SELECT COUNT(*), AVG(salary), MAX(salary)
FROM employees;

select count(*) from employees;

select max(salary) from employees;

select city , count(*)
from employees
group by city
having count(*) > 1;

insert into employees
value(5, 'kamesh' , 60000 , 'hyderabad' , 'kameshgmail.com', 0);

use factory;

select * from employees;

delete from employees
where id = 5;

create table employees_department(
id int primary key,
name varchar(50),
department varchar(50) default 'IT'
);

insert into employees_department(id,name)
values(1 , 'jeba'),
(2, 'arun'),
(3, 'vinoth'),
(4, 'harish');

select * from employees_department;










