use da9;
show tables;
drop table employees;

CREATE TABLE employees (
	emp_id INT PRIMARY KEY,
	first_name VARCHAR(30),
	last_name VARCHAR(30),
	email VARCHAR(60),
	phone_number VARCHAR(20),
	department VARCHAR(30),
	city VARCHAR(30),
	salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(101,'Rahul','Kumar','rahul.kumar@gmail.com','987-654-3210','IT','Hyderabad',45000),
(102,'Anita','Sharma','anita.sharma@yahoo.com','912-345-6789','HR','Bangalore',38000),
(103,'Suresh','Verma','suresh.verma@gmail.com','998-123-4567','Sales','Chennai',52000),
(104,'Priya','Singh','priya.singh@outlook.com','900-456-7890','Finance','Pune',47000),
(105,'Rahul','Joshi','rahul.joshi@gmail.com','955-888-1111','Testing','Delhi',41000),
(106,'Kiran','Reddy','kiran.reddy@gmail.com','901-222-3333','IT','Hyderabad',56000),
(107,'Deepika','Naidu','deepika.naidu@yahoo.com','944-111-2222','HR','Vizag',39000),
(108,'Mahesh','Patel','mahesh.patel@gmail.com','933-444-5555','Sales','Mumbai',62000),
(109,'Divya','Gupta','divya.gupta@gmail.com','955-777-8888','Finance','Delhi',49000),
(110,'Arjun','Rao','arjun.rao@gmail.com','988-999-7777','Developer','Hyderabad',68000);

select*from employees;


SELECT CONCAT(FIRST_NAME,LAST_NAME)AS FULL_NAME FROM EMPLOYEES;
SELECT UPPER(FIRST_NAME)AS UPPER_NAME FROM EMPLOYEES;
SELECT LOWER(FIRST_NAME)AS LOWER_NAME FROM EMPLOYEES;
SELECT LAST_NAME,LENGTH(LAST_NAME)AS NAME_LENGTH FROM EMPLOYEES;
SELECT PHONE_NUMBER,REPLACE(PHONE_NUMBER,'-','')AS CLEAN_PHONE FROM EMPLOYEES;
SELECT FIRST_NAME,POSITION('A' IN FIRST_NAME)AS POSITION_OF_A FROM EMPLOYEES;
SELECT LAST_NAME,LEFT(LAST_NAME,3)AS SHORT_NAME FROM EMPLOYEES;
SELECT LAST_NAME,RIGHT(LAST_NAME,3)AS END_NAME FROM EMPLOYEES;
SELECT FIRST_NAME,REVERSE(FIRST_NAME)AS REVERSED_NAME FROM EMPLOYEES;

-- Date and Time Functions
select curdate() as current__date;
select curtime() as current__time;
select now() as current_date_time;
select date('2024-03-20:8:30:45')as extracted_date;
select time('2024-03-20 8:30:45')as extracted_time;
select date(now())as extracxted_date;
select year('2024-03-20 8:30:45')as extracted_year;
select month('2024-03-20 8:30:45')as extracted_month;
select day('2024-03-20 8:30:45')as extracted_day;
select hour('2024-03-20 8:30:45')as extracted_hour;
select week(now())as week_number;
select dayname(now())as day__name;
select dayofweek(now())as day_of_week;
select date_add(now(),interval 10 day)as new_date;
select date_sub(now(),interval 10 day)as new_date;
select last_day(now())as last_day_of_month;
select quarter(now())as quarter_value;
select monthname(now())as month__name;
select sysdate() as current_date_time;
select time_to_sec('01:01:01')as total_seconds;
select sec_to_time(3661)as total_time;


CREATE TABLE employee_attendance
(
	emp_id INT PRIMARY KEY AUTO_INCREMENT,
	emp_name VARCHAR(100),
	department VARCHAR(50),
	joining_date DATE,
	birth_date DATE,
	login_time DATETIME,
	logout_time DATETIME,
	salary DECIMAL(10,2)
);

INSERT INTO employee_attendance
(emp_name, department, joining_date, birth_date, login_time, logout_time, salary)
VALUES
('Rahul','IT','2021-06-15','1998-05-10','2024-11-20 09:05:10','2024-11-20 18:15:30',55000),
('Sneha','HR','2020-03-21','1996-11-18','2024-11-21 08:55:20','2024-11-21 17:45:50',48000),
('Arjun','Finance','2019-08-10','1994-07-30','2024-11-22 09:15:45','2024-11-22 18:35:20',62000),
('Priya','IT','2022-01-05','2000-01-25','2024-11-23 09:00:00','2024-11-23 17:55:40',51000),
('Kiran','Admin','2018-12-11','1992-09-15','2024-11-24 08:40:30','2024-11-24 17:30:00',45000),
('Anjali','Testing','2023-04-17','1999-12-20','2024-11-25 09:12:10','2024-11-25 18:05:00',47000),
('Vijay','IT','2021-09-14','1997-04-08','2024-11-26 09:08:15','2024-11-26 18:20:40',59000),
('Divya','HR','2019-10-19','1995-06-11','2024-11-27 08:50:30','2024-11-27 17:42:15',50000),
('Ramesh','Finance','2017-07-01','1991-08-14','2024-11-28 09:03:00','2024-11-28 18:12:00',70000),
('Pooja','Testing','2022-05-09','2001-03-19','2024-11-29 09:18:50','2024-11-29 18:25:10',53000);


SELECT*FROM employee_attendance order by emp_name desc limit 1;

select emp_name,date(login_time)as extacted_login_date from employee_attendance;

select abs(-100.5)as absolute_value;
select ceil(13.3)as rounded_up;
select floor(13.45)as rounded_down;
select mod(15,2)as reminder;
select pow(2,3)as power_value;
select sqrt(16)as square_root;
select radians(180)as radius_value;
select degrees(pi())as degrees_value;
select sign(0)as sign_value;