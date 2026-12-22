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





















