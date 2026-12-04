use da9;
show tables;
drop table employees;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT,
    age INT
);

INSERT INTO employees VALUES
(101,'Ravi','IT',65000,5,28),
(102,'Priya','HR',45000,2,24),
(103,'Amit','Finance',75000,8,35),
(104,'Sneha','IT',55000,3,27),
(105,'Rahul','Sales',40000,1,22),
(106,'Kiran','Finance',90000,12,40),
(107,'Anjali','HR',52000,4,29),
(108,'Suresh','Sales',68000,7,33);

SELECT*FROM EMPLOYEES;

select emp_name,salary,
case
when salary>=80000 then 'high salary'
when salary>=60000 then 'medium salary'
else 'low salary'
end as salary_category
from employees;

select emp_name,experience,
case 
when experience>=10 then'expert'
when experience>=5 then 'senior'
when experience>=2 then 'junior'
else 'fresher'
end as experience_category
from employees;

select*from employees where emp_name like '__a%';
select*from employees where emp_name like 'r%';
select*from employees where emp_name like '%r';
select*from employees where emp_name like '_____';
select*from employees where emp_name like '%a%';
select*from employees where emp_name like 'r%i';

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT,
    age INT
);

INSERT INTO employees VALUES
(101,'Ravi','IT',65000,5,28),
(102,'Priya','HR',45000,2,24),
(103,'Amit','Finance',75000,8,35),
(104,'Sneha','IT',55000,3,27),
(105,'Rahul','Sales',40000,1,22),
(106,'Kiran','Finance',90000,12,40),
(107,'Anjali','HR',52000,4,29),
(108,'Suresh','Sales',68000,7,33);

SELECT*FROM EMPLOYEES;

select count(*) as total_emp from employees;

select min(salary) as min_sal from employees;
select max(salary) as min_sal from employees;
select avg(salary) as min_sal from employees;
select sum(experience) as exp_total from employees;

-- diff b/w count(*) and count(column_name)
select count(*) from employees;
select count(emp_name) from employees;
drop table students;

CREATE TABLE STUDENTS (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT,
    City VARCHAR(30)
);


INSERT INTO STUDENTS (Name, Age, Department, Marks, City) VALUES
('Anil', 20, 'CSE', 85, 'Hyderabad'),
('Sneha', 22, 'ECE', 75, 'Mumbai'),
('Ravi', 20, 'CSE', NULL, 'Hyderabad'),
('Divya', 23, 'MECH', 65, NULL),
('Kiran', 22, 'ECE', 75, 'Pune'),
('Varun', 21, 'CSE', 92, 'Chennai'),
('Priya', 20, 'EEE', 88, 'Delhi'),
('John', 22, 'MECH', 55, 'Mumbai'),
('Rekha', 21, 'ECE', 75, 'Pune'),
('Ramesh', 23, 'EEE', NULL, 'Delhi');

select*from students;

-- where
-- display all students from cse
select*from students where department='cse';
select*from sudents where marks>80;
select*from students where age=20;
select*from students where city='mumbai';
select*from students where marks<70;
select*from students where marks>70 and marks<80;
select*from students where age!=20;
select*from students where department='cse' and marks>80;

select name,department,marks,
case 
when marks>=80 then 'grade A'
when marks>=70 then 'grade B'
else 'grade C'
end as garde from students;

-- group by
-- display total no.of students in each department
select department, count(*) as total_students from students group by department;
-- avg marks of each department
select department, avg(marks) as average_marks from students group by department;
-- display highest marks in each dept
select department,max(marks) as max_marks from students group by department;
-- lowest
select department,min(marks) as min_marks from students group by department;
-- total maks by each dept
select department,sum(marks) as total_marks from students group by department;
-- display the no.of students in each city
select city,count(*) as each_city from students group by city;

-- having
-- dept avg marks and >75
select department,avg(marks) as avg_marks from students group by department
having avg_marks>75;
select department,sum(marks) as sum_marks from students group by department
having sum_marks>150;
select department,max(marks) as max_marks from students group by department
having max_marks>90;
select department,min(marks) as min_marks from students group by department
having min_marks<90;
select department,count(*) as total_students from students group by department
having total_students=2;
select*from students;

-- order by
select*from students order by marks desc;
select*from students order by department;
select*from students order by name;