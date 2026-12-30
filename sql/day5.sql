create database school;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course_id INT
);

INSERT INTO students VALUES
(1, 'Jeba', 101),
(2, 'Arun', 102),
(3, 'Vinoth', 103),
(4, 'Harish', 101),
(5, 'Sundar', 104);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

INSERT INTO courses VALUES
(101, 'Python'),
(102, 'SQL'),
(103, 'Java'),
(105, 'Linux');

select * from students
inner join courses
on students.course_id = courses.course_id;

SELECT
    students.student_name,
    students.course_id,
    courses.course_name
FROM students
LEFT JOIN courses
ON students.course_id = courses.course_id;

select students.student_name,
courses.course_name
from students
inner join courses
on students.course_id = courses.course_id;

select students.student_name,
courses.course_name
from students
left join courses
on students.course_id = courses.course_id;


select students.student_name,
courses.course_name
from students
right join courses
on students.course_id = courses.course_id;

use factory;

show tables;

select * from employees
where salary > (select avg(salary) from employees);

select name , case when salary >= 40000 then 'high'
else 'standard' end as band 
from employees;

select upper(name) from employees;

select length(city) from employees;

create index idx_name on employees(name);

select * from employees where name = 'jebaraj';

create view it_name as 
select name, salary from employees
where city ='chennai';

select *
from it_name;









