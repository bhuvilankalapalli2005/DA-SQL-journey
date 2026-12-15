use da9;
show tables;
drop table projects;
drop table departments;
drop table employees;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);
 
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
 
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    emp_id INT
);
 
INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Human Resources'), (2, 'Engineering'), (3, 'Marketing'), (4, 'Finance'), (5, 'Operations'),(6,'HR');
 
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES
(101, 'Arjun', 1, 50000), (102, 'Bhavana', 2, 65000), (103, 'Charan', 2, 72000),
(104, 'Divya', 3, 45000), (105, 'Eswar', NULL, 40000), (106, 'Farhan', 4, 55000),
(107, 'Gowri', 2, 62000), (108, 'Harish', 5, 48000), (109, 'Ishita', NULL, 53000),
(110, 'Jagan', 3, 60000);
 
INSERT INTO Projects (project_id, project_name, emp_id) VALUES
(201, 'Website Redesign', 102), (202, 'Mobile Banking App', 103), (203, 'Marketing Campaign', 104),
(204, 'Payroll System', 106), (205, 'Backend Optimization', 107), (206, 'Cloud Migration', 102),
(207, 'Customer Analytics', 110), (208, 'Inventory System', NULL);

select*from employees;
select*from departments;
select*from projects;

-- get employees with dept
select e.emp_id,e.name,d.department_id
from employees e
inner join departments d
on e.department_id=d.department_id;
select*from employees;

-- which employees have projects
select e.emp_id,e.name,p.project_name
from employees e
inner join projects p
on e.emp_id=p.emp_id;

-- get all employees with their dept even if no dept
select e.emp_id,e.name,d.department_name
from employees e
left join departments d
on e.department_id=d.department_id;

-- all employees with projects
select e.emp_id,e.name,p.project_name
from employees e
left join projects p
on e.emp_id=p.emp_id;
select*from projects;
-- get projects with employees
select p.project_name,e.name
from projects p
left join employees e
on p.emp_id=e.emp_id;
select*from departments;

-- get all depts with employees
select d.department_name,e.name
from departments d
left join employees e
on d.department_id=e.department_id;

-- which emp didnt have no dept
select e.emp_id,e.name,d.department_name
from employees e
left join departments d
on e.department_id=d.department_id
where department_name is null;

select*from employees;
select*from projects;
-- employes dont have any project
select e.emp_id,e.name,p.project_name
from employees e
left join projects p
on e.emp_id=p.emp_id
where project_name is null;

select*from departments;
select*from employees;
-- which dept doesnt have emplo
select d.department_name,d.department_id,e.name
from departments d
left join employees e
on d.department_id=e.department_id
where department_id is not null;

select*from projects;
select*from employees;
-- ey project lo aithe emp lero aa projects
select e.emp_id,e.name,p.project_name
from projects p
left join employees e
on p.emp_id=e.emp_id
where project_name is null;

select*from departments;
-- dept wise total salary
select d.department_name,sum(salary) as total_salary
from departments d
left join employees e
on d.department_id=e.department_id
group by d.department_name;

select*from employees;
select*from projects;
-- which emp have how many projects
select e.name,count(project_name) as total_projects
from employees e
left join projects p
on p.emp_id=e.emp_id
group by e.name;