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


CREATE TABLE Employee_Audit(
	audit_id INT AUTO_INCREMENT PRIMARY KEY,
	emp_id INT,
	action_type VARCHAR(20),
	old_salary DECIMAL(10,2),
	new_salary DECIMAL(10,2),
	action_time DATETIME
);

select*from employees;
select*from employee_audit;

-- triggers
-- before insert
DELIMITER //
CREATE TRIGGER TRG_BEFORE_INSERT_SALARY
BEFORE INSERT
ON EMPLOYEES
FOR EACH ROW
BEGIN
IF NEW.SALARY < 20000 THEN
SIGNAL SQLSTATE'45000'
SET MESSAGE_TEXT='SALARY CANNOT BE LESS THAN 20000';
END IF;
END //
DELIMITER ;

INSERT INTO EMPLOYEES VALUES('106','SAI','IT',19000,2,'VIZAG'); -- TRIGGER WORKED

INSERT INTO EMPLOYEES VALUES('106','SAI','IT',29000,2,'VIZAG');
select*from employees;

-- BEFORE UPDATE
DELIMITER //
CREATE TRIGGER TRG_BEFORE_UPDATE_SALARY
BEFORE UPDATE
ON EMPLOYEES
FOR EACH ROW
BEGIN
IF NEW.SALARY<OLD.SALARY THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='SALARY CANNOT BE LESS THEN OLD SALARY';
END IF ;
END //
DELIMITER ;

UPDATE EMPLOYEES SET SALARY=60000 WHERE EMP_ID=101; -- TRIGER WORKED
UPDATE EMPLOYEES SET SALARY=90000 WHERE EMP_ID=101;
USE DA9;

-- BEFORE DELETE
DELIMITER //
CREATE TRIGGER TRG_BEFORE_DELETE
BEFORE DELETE
ON EMPLOYEES
FOR EACH ROW
BEGIN
IF OLD.DEPARTMENT='IT'
THEN SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='YOU CANNOT DELETE IT EMPLOYEES';
END IF ;
END //
DELIMITER ;
SET SQL_SAFE_UPDATES=0;
DELETE FROM EMPLOYEES WHERE DEPARTMENT='IT'; -- TRIGGER WORKED
 
DELETE FROM EMPLOYEES WHERE DEPARTMENT='HR';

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
