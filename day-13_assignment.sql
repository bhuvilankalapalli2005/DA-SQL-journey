use hotel_management;
show tables;
select*from booking_services;
select*from bookings;
select*from customers;
select*from rooms;
select*from services;

-- INNER JOIN – 5 Questions
-- 1. Display customer names along with their booking IDs, check-in dates and booking
-- status.
select c.customer_name,b.booking_id,b.check_in_date,b.booking_status
from customers c
inner join bookings b
on c.customer_id=b.customer_id;
-- 2. Display customer names, room IDs, room types and price per day for all bookings.
select*from customers;
select*from rooms;
select b.customer_id,r.room_id,r.room_type,r.price_per_day
from  bookings b
inner join rooms r
on b.room_id=r.room_id;
-- 3. Display booking IDs, service names, service quantities and service charges for every
-- service used.
use hotel_management;
select*from booking_services;
select*from bookings;
select*from customers;
select*from rooms;
select*from services;
select bs.booking_id,bs.quantity,s.service_name,s.service_charge
from booking_services bs
inner join services s
on bs.service_id=s.service_id;
-- 4. Display customer names, room types and booking dates for bookings with the status
-- Completed. Sort the results by check-in date in descending order.
select r.room_type,b.booking_status,c.customer_name 
from rooms  r
inner join bookings b
on r.room_id=b.room_id
 inner join customers c
on b.customer_id=c.customer_id
where booking_status in ('completed');
-- 5. Find the total number of bookings made by each customer. Display only customers
-- who have made more than one booking, sorted by booking count in descending
-- order.
select*from customers;
select*from bookings;
select c.customer_name,count(booking_status) as booking_count 
from customers c 
inner join bookings b
on c.customer_id=b.customer_id
where booking_status in ('completed')
group by c.customer_name
having booking_count>1
order by booking_count desc;
-- LEFT JOIN – 5 Questions
-- 1. Display all customers along with their booking IDs. Include customers who have
-- never made a booking.
select*from bookings;
select*from customers;
select c.customer_name,b.booking_id
from customers c
left join bookings b
on c.customer_id=b.customer_id;

-- 2. Display all rooms along with their booking IDs and booking statuses. Include rooms
-- that have never been booked.
select*from rooms;
select*from bookings;
select r.room_type,b.booking_id,b.booking_status
from rooms r
left join bookings b
on r.room_id=b.room_id;
-- 3. Display all services along with their booking IDs and quantities. Include services that
-- have never been used.
select*from services;
select*from booking_services;
select s.service_name,b.booking_id,b.quantity
from services s
left join booking_services b
on s.service_id=b.service_id;
-- 4. Display each customer name and their total number of bookings. Include customers
-- with zero bookings. Sort by booking count in descending order.
select*from customers;
select*from rooms;
select*from bookings;
select c.customer_name,count(booking_status)
as total_bookings from customers c
left join bookings b
on c.customer_id=b.customer_id
group by c.customer_name
order by total_bookings desc;

-- 5. Display all rooms and their total booking count. Include rooms with zero bookings
-- and display only rooms with fewer than two bookings.
select*from rooms;
select*from bookings; 
select r.room_type,count(booking_status) as total_count
from rooms r
left join bookings b
on r.room_id=b.room_id 
group by r.room_type
having total_count<2
order by total_count;

select r.room_type,count(booking_status) as total_count
from rooms r
left join bookings b
on r.room_id=b.room_id
where booking_status in ('completed','confirmed')
group by r.room_type
having total_count>1
order by total_count;