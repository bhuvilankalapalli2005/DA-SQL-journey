-- find produtss priced higher than all products in furniture ctegory
use da9;
select product_name,price from products 
where price > all (select price from products where category='furniture');

-- find the orders with ann amount greateer than all orders placed for furniture category products.
select *from orders where amount > all (
select amount from  orders  where product_id in (select product_id from products where category='furniture'));
select*from orders;
select*from products;

-- find the orders with ann amount  less than all orders placed for furniture category products.
select *from orders where amount < all (
select amount from  orders  where product_id in (select product_id from products where category='furniture'));

-- find names of customers who ordered the most expensive product
select customer_name from customers where
customer_id in (select customer_id from orders where product_id =
(select product_id from products where price=(select max(price) from products)));

-- fidn the cat of prod bought in highest amount order. 
select category from products where product_id=
(select product_id from orders where amount=
(select max(amount) from orders));

-- find city of customers who bougt the cheapest product
select city from customers where
customer_id in (select customer_id from orders where product_id =
(select product_id from products where price=(select min(price) from products)));

-- names of customers who live in same city as customer who placed most expensive order.
select customer_name from customers where city =(select city from customers  where customer_id=
(select customer_id from orders where amount=(select max(amount) from orders)));

-- find the customers who have order more than 1 order.
select customer_name from customers c
 where  
(select  count(*) from orders o where o.customer_id=c.customer_id)>1; 

-- find the highest amount order placed by each customer
select o1.order_id,o1.customer_id,o1.amount 
from orders o1
where o1.amount=(
select max(o2.amount) from orders o2
where o2.customer_id=o1.customer_id);








