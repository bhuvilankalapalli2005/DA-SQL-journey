drop database da9;
create database da9;
use da9;
create table employees(
EMP_ID INT PRIMARY KEY,
EMP_NAME VARCHAR(50),
SALARY DECIMAL(10,2));

START TRANSACTION;
INSERT INTO EMPLOYEES VALUES (101,'RAHUL',45000),(102,'PRIYA',50000);
COMMIT;
SELECT*FROM EMPLOYEES;

-- ROLLBACK
START TRANSACTION;
DELETE FROM EMPLOYEES WHERE EMP_ID=102;
SELECT*FROM EMPLOYEES;
ROLLBACK;

-- SAVE POINT
INSERT INTO EMPLOYEES VALUES(103,'SAI',40000);
SELECT*FROM EMPLOYEES;
SET SQL_SAFE_UPDATES=0;
UPDATE EMPLOYEES SET SALARY=80000 WHERE EMP_ID=101;
SELECT*FROM EMPLOYEES;

SAVEPOINT SAI;

DELETE FROM EMPLOYEES WHERE EMP_ID=102;
SELECT*FROM EMPLOYEES;

rollback to sai;

SELECT*FROM EMPLOYEES;

drop table employees;

CREATE TABLE departments (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
	dept_name VARCHAR(50),
	location VARCHAR(50)
);
 
CREATE TABLE employees (
	emp_id INT PRIMARY KEY AUTO_INCREMENT,
	emp_name VARCHAR(100),
	dept_id INT,
	designation VARCHAR(50),
	salary DECIMAL(10,2),
	join_date DATE,
	FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_name, location) VALUES
('IT','Hyderabad'), ('HR','Bangalore'), ('Finance','Chennai'), ('Sales','Mumbai');
 
INSERT INTO employees (emp_name, dept_id, designation, salary, join_date) VALUES
('Rahul',1,'Software Engineer',55000,'2021-06-15'),
('Anita',2,'HR Executive',38000,'2020-03-21'),
('Suresh',4,'Sales Manager',52000,'2019-08-10'),
('Priya',1,'Team Lead',65000,'2022-01-05'),
('Kiran',3,'Finance Analyst',48000,'2018-12-11'),
('Deepika',2,'HR Manager',60000,'2019-10-19');
select*from departments;
select*from employees;

select e.emp_id ,e.emp_name e,e.designation,d.dept_name ,d.location 
from employees e
join departments d
on e.dept_id=d.dept_id;

create view vw_employee_department as
select e.emp_id ,e.emp_name e,e.designation,d.dept_name ,d.location 
from employees e
join departments d
on e.dept_id=d.dept_id;

select*from vw_employee_department;

create view department_salary_summary as 
select d.dept_name,count(e.emp_id) as total_employees,
sum(e.salary) as total_salary,
avg(e.salary) as avg_salary
from employees e
join departments d
on e.dept_id=d.dept_id
group by d.dept_name;
select*from department_salary_summary;

create view vww_employee_annual_salary as
select emp_name,salary, salary*12 as annual_salary from employees;
select*from vww_employee_annual_salary;


create view vw_high_paying as 
select dept_name,avg_salary from department_salary_summary
where avg_salary>50000;
select*from  vw_high_paying ;

create view vw_it_employees as
select emp_name,salary  from employees where dept_id=1 ;
select*from vw_it_employees;

delimiter //
create procedure getemployeebyid(in eid int)
begin
     select*from employees where emp_id=eid;
end //
delimiter ;     

call getemployeebyid(1);

delimiter //
create procedure getemployeebydept(in did int)
begin
     select*from employees where dept_id=did;
end //
delimiter ;

call getemployeebydept(1);

delimiter //
create procedure getemployeesbysalary(in income decimal)
begin
select*from employees where salary>income;
end //
delimiter //
call getemployeesbysalary(60000);

drop table employees;
drop table departments;

CREATE TABLE Employees (
	emp_id INT PRIMARY KEY,
	emp_name VARCHAR(50),
	department VARCHAR(30),
	salary DECIMAL(10,2),
	experience INT,
	city VARCHAR(30)
);
 
INSERT INTO Employees VALUES
(101,'Rahul','IT',65000,5,'Hyderabad'),
(102,'Priya','HR',45000,3,'Chennai'),
(103,'Amit','Finance',70000,6,'Bangalore'),
(104,'Sneha','IT',80000,8,'Hyderabad'),
(105,'Kiran','Sales',40000,2,'Pune');

select*from employees;

delimiter //
create procedure totalemployees (out total int)
begin 
select count(*) into total from employees;
end //
delimiter ;
call totalemployees(@t);
select @t; 


delimiter //
create procedure minimumsalary (out income int)
begin 
select min(salary) into income from employees;
end //
delimiter ;
call minimumsalary(@b);
select @b;

delimiter //
create procedure averagesalary (out income int)
begin 
select avg(salary) into income from employees;
end //
delimiter ;
call averagesalary(@b);
select @b;

