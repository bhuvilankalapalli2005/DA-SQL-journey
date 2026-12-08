CREATE DATABASE hotel_management; 
 
USE hotel_management; 
 
CREATE TABLE customers ( 
    customer_id INT PRIMARY KEY, 
    customer_name VARCHAR(50) NOT NULL, 
    age INT, 
    gender VARCHAR(10), 
    city VARCHAR(30) 
);

INSERT INTO customers VALUES 
(1, 'Ravi', 28, 'Male', 'Hyderabad'), 
(2, 'Priya', 32, 'Female', 'Vijayawada'), 
(3, 'Kiran', 24, 'Male', 'Hyderabad'), 
(4, 'Sneha', 29, 'Female', 'Chennai'), 
(5, 'Arjun', 35, 'Male', 'Bengaluru'), 
(6, 'Divya', 26, 'Female', 'Hyderabad'), 
(7, 'Manoj', 41, 'Male', 'Chennai'), 
(8, 'Ananya', 30, 'Female', 'Vijayawada'), 
(9, 'Suresh', 38, 'Male', 'Bengaluru'), 
(10, 'Keerthi', 23, 'Female', 'Hyderabad'); 
select*from customers;

CREATE TABLE rooms ( 
    room_id INT PRIMARY KEY, 
    room_type VARCHAR(30) NOT NULL, 
    price_per_day DECIMAL(10,2), 
    floor_no INT, 
    room_status VARCHAR(20) 
);

INSERT INTO rooms VALUES 
(101, 'Single', 1500, 1, 'Available'), 
(102, 'Double', 2500, 1, 'Booked'), 
(103, 'Deluxe', 4000, 2, 'Booked'), 
(104, 'Suite', 6500, 3, 'Available'), 
(105, 'Double', 2800, 2, 'Available'), 
(106, 'Deluxe', 4500, 3, 'Booked'), 
(107, 'Suite', 7500, 4, 'Available'), 
(108, 'Single', 1800, 1, 'Available'), 
(109, 'Deluxe', 5000, 3, 'Booked'), 
(110, 'Double', 3000, 2, 'Available'); 
select*from rooms;

CREATE TABLE bookings ( 
    booking_id INT PRIMARY KEY, 
    customer_id INT, 
    room_id INT, 
    check_in_date DATE, 
    check_out_date DATE, 
    booking_status VARCHAR(20), 
 
    FOREIGN KEY (customer_id) 
        REFERENCES customers(customer_id), 
 
    FOREIGN KEY (room_id) 
        REFERENCES rooms(room_id) 
);

INSERT INTO bookings VALUES 
(201, 1, 102, '2026-01-10', '2026-01-12', 'Completed'), 
(202, 2, 103, '2026-01-15', '2026-01-18', 'Completed'), 
(203, 3, 101, '2026-02-05', '2026-02-07', 'Cancelled'), 
(204, 4, 106, '2026-02-10', '2026-02-13', 'Completed'), 
(205, 5, 104, '2026-03-01', '2026-03-04', 'Confirmed'), 
(206, 1, 105, '2026-03-10', '2026-03-12', 'Completed'), 
(207, 6, 102, '2026-03-15', '2026-03-17', 'Confirmed'), 
(208, 7, 107, '2026-04-01', '2026-04-05', 'Confirmed'), 
(209, 8, 109, '2026-04-05', '2026-04-08', 'Completed'), 
(210, 9, 110, '2026-04-10', '2026-04-12', 'Completed'), 
(211, 2, 103, '2026-04-15', '2026-04-17', 'Confirmed'), 
(212, 4, 106, '2026-04-20', '2026-04-23', 'Completed'), 
(213, 10, 108, '2026-05-01', '2026-05-03', 'Cancelled'), 
(214, 5, 104, '2026-05-05', '2026-05-09', 'Completed'), 
(215, 1, 105, '2026-05-10', '2026-05-12', 'Confirmed');
select*from bookings;

CREATE TABLE services ( 
    service_id INT PRIMARY KEY, 
    service_name VARCHAR(50) NOT NULL, 
    service_charge DECIMAL(10,2) 
); 
 
 
CREATE TABLE booking_services ( 
    booking_service_id INT PRIMARY KEY, 
    booking_id INT, 
    service_id INT, 
    quantity INT, 
    service_date DATE, 
 
    FOREIGN KEY (booking_id) 
        REFERENCES bookings(booking_id), 
 
    FOREIGN KEY (service_id) 
        REFERENCES services(service_id) 
);

INSERT INTO services VALUES 
(1, 'Laundry', 300), 
(2, 'Food', 500), 
(3, 'Spa', 1500), 
(4, 'Airport Pickup', 1000), 
(5, 'Room Cleaning', 200), 
(6, 'Gym', 400), 
(7, 'Swimming Pool', 600); 
 
 
INSERT INTO booking_services VALUES 
(1, 201, 1, 2, '2026-01-10'), 
(2, 201, 2, 3, '2026-01-11'), 
(3, 202, 3, 1, '2026-01-16'), 
(4, 204, 2, 2, '2026-02-11'), 
(5, 204, 4, 1, '2026-02-10'), 
(6, 205, 1, 3, '2026-03-02'), 
(7, 206, 2, 4, '2026-03-11'), 
(8, 207, 5, 2, '2026-03-16'), 
(9, 208, 3, 2, '2026-04-02'), 
(10, 209, 4, 1, '2026-04-06'), 
(11, 210, 2, 3, '2026-04-11'), 
(12, 211, 1, 2, '2026-04-16'), 
(13, 212, 5, 4, '2026-04-21'), 
(14, 214, 3, 1, '2026-05-06'), 
(15, 215, 2, 2, '2026-05-11');

select*from services;
select*from booking_services;

-- 1. Display all customers who belong to Hyderabad. 
select*from customers where city='hyderabad';
-- 2. Display all rooms where the price per day is greater than ₹3,000. 
select*from rooms where price_per_day>3000;
-- 3. Display all rooms that are currently Available. 
select*from rooms where room_status='available';
-- 4. Display bookings made between January 1, 2026 and February 28, 2026. 
select*from bookings where check_in_date between '2026-01-01' and '2026-02-28';
-- 5. Display female customers whose age is greater than 25.
select*from customers where age>25;

select*from customers;
select*from bookings;
select*from rooms;
-- 1. Find the total number of customers in each city. 
select city,count(customer_name) as each_city from customers group by city; 
-- 2. Find the total number of bookings for each booking status. 
select booking_status,sum(customer_id) as total_bookings from bookings group by booking_status;
-- 3. Calculate the average room price for each room type. 
select room_type,avg(price_per_day) as average_price from rooms group by room_type;
select*from services;
select*from booking_services;
-- 4. Find the total quantity of services used for each service. 
select service_id,sum(quantity) as total_quantity from booking_services group by service_id;
select*from bookings;
-- 5. Calculate the total number of bookings made for each room.
select room_id,count(booking_id) as total_bookings from bookings group by room_id;

 -- HAVING clause – 5 questions 
 select*from customers;
-- 1. Display cities having more than two customers. 
select city,count(customer_name) as each_city from customers group by city having each_city>2;
select*from bookings;
-- 2. Display booking statuses having more than one booking. 
select booking_status,count(customer_id) as total_bookings from bookings group by booking_status having total_bookings>1;
select*from rooms;
-- 3. Display room types whose average price is greater than ₹3,000. 
select room_type,avg(price_per_day) as avg_price from rooms group by room_type having avg_price>3000;
select*from booking_services;
-- 4. Display services whose total quantity used is greater than two. 
select service_id,sum(quantity) as total_quantity from booking_services group by service_id having total_quantity>2;
-- 5. Display rooms that have received more than one booking. 
select*from rooms;
select*from bookings;
select room_type,count(room_status) as total_bookings from rooms group by room_type having total_bookings>1;
select room_id,count(booking_status) as total_bookings from bookings group by room_id having total_bookings>1;

 -- ORDER BY clause – 5 questions 
-- 1. Display all customers in alphabetical order of their names. 
select*from customers order by customer_name asc;
-- 2. Display rooms in descending order of their price per day. 
select*from rooms order by price_per_day desc;
-- 3. Display bookings in descending order of check-in date. 
select*from bookings;
select*from bookings order by check_in_date desc;
-- 4. Display services in ascending order of their service charges. 
select*from services;
select*from services order by service_charge asc;
-- 5. Display customers in ascending order of city and descending order of age.
select*from customers;
select*from customers order by age desc;
select*from customers order by city asc; 

use hotel_management;
-- Use the required combination of WHERE, GROUP BY, HAVING, ORDER BY and LIMIT
-- wherever applicable.
select*from customers;
-- 1. Find the top three cities with the highest number of customers whose age is greater than
-- 25.
select city,count(*) as top_cities from customers where age>25 group by city order by top_cities desc;
-- 2. Display booking statuses having more than one booking, sorted by the number of
-- bookings in descending order.
select*from bookings;
select room_id,count(booking_status) as status_r from bookings where  booking_status in ('confirmed','completed')
group by room_id having status_r>1 order by status_r;
-- 3. Find the room types whose average price is greater than ₹2,000 and display them in
-- descending order of average price.
select*from rooms;
select room_type,avg(price_per_day) as avg_price from rooms group by room_type
having avg_price>2000 order by avg_price desc;
-- 4. Display services whose total quantity used is greater than one, sorted by total quantity in
-- descending order.
select*from services;
select*from booking_services;
select service_id,sum(quantity) as total_quantity from booking_services  
group by service_id having total_quantity>1 order by total_quantity desc;
-- 5. Find the top three rooms with the highest number of bookings, considering only bookings
-- with Completed status.
select*from bookings;
select*from booking_services;
select room_id,max(booking_status) as highest_bookings from bookings where booking_status in ('completed')
group by room_id ;
-- 6. Display customers who have made more than one booking, sorted by their booking count
-- in descending order.
select*from bookings;
select customer_id,count(booking_status) as booked from bookings group by customer_id
having booked>1 order by booked desc;
-- 7. Find cities having more than one female customer and display the cities in alphabetical
-- order.
show tables;
select*from customers;
select city,count(gender) as total_female  from customers where gender= 'female'  group by city 
having total_female>1 order by city; 
-- 8. Display the top three services based on total service quantity, considering only services
-- used after February 1, 2026.
select*from services;
select*from booking_services;
select service_id ,  sum(quantity) as total_sq from booking_services  where service_date>'2026-02-01'
group by service_id;
-- 9. Find room types having more than one booking with Confirmed status and sort them by
-- booking count in descending order.
select*from rooms;
select room_type,count(room_status) as booking_count from rooms where room_status='booked'
group by room_type order by booking_count desc;
-- 10. Find the top three rooms based on total booking revenue for bookings with Completed
-- status. Calculate the revenue using the room's price per day multiplied by the number of
-- days between check-in and check-out.




