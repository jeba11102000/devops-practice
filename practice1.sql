CREATE DATABASE sql_practice;

USE sql_practice;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT,
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50) DEFAULT 'Chennai',
    email VARCHAR(100) UNIQUE,
    manager_id INT
);

INSERT INTO employees
(id, name, age, department, salary, city, email, manager_id)
VALUES
(1, 'Jeba', 25, 'IT', 35000, 'Chennai', 'jeba@gmail.com', 101),
(2, 'Arun', 24, 'HR', 25000, 'Bangalore', 'arun@gmail.com', 102),
(3, 'Vinoth', 28, 'IT', 45000, 'Chennai', 'vinoth@gmail.com', 101),
(4, 'Harish', 26, 'Finance', 30000, 'Coimbatore', 'harish@gmail.com', 103),
(5, 'Sundar', 30, 'IT', 50000, 'Chennai', 'sundar@gmail.com', 101),
(6, 'Kumar', 23, 'HR', 28000, 'Madurai', 'kumar@gmail.com', 102),
(7, 'Ravi', 27, 'Finance', 40000, 'Bangalore', 'ravi@gmail.com', 103),
(8, 'Manoj', 29, 'IT', 55000, 'Hyderabad', 'manoj@gmail.com', 101),
(9, 'Ajay', 22, 'Sales', 22000, 'Chennai', 'ajay@gmail.com', NULL),
(10, 'Bala', 31, 'Sales', 32000, NULL, 'bala@gmail.com', NULL);

select * from employees;

select name , age , salary from employees;

select * from employees
where salary > 30000;

select * from employees
where department = 'IT';

select * from employees
where age between 25 and 30;

select * from employees
where department in ('IT' , 'HR');

select * from employees
where name like 'A%';

select distinct department from employees;

select * from employees
order by salary desc;

select * from employees
order by salary desc;

select * from employees
order by salary desc limit 3;

select count(*) from employees;

select max(salary) , min(salary) from employees;

select avg(salary) from employees;

select department , sum(salary) from employees
group by department;

select department, count(*) from employees
group by department having count(*) > 2;

select * from employees
where manager_id is null;

update employees
set salary = 30000
where id = 2;

update employees
set city = 'chennai'
where id = 4;

alter table employees
add column phone_number varchar(15);

delete from employees where id = 9;

select * from employees;








