create database company;
use  company;
create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50)

);
 insert into customers(customer_id, customer_name, city)
 values
 (1, 'raj', 'delhi'),
 (2, 'priya', 'mumbai'),
 (3, 'amit', 'delhi'),
 (4, 'sneha', 'kolkata'),
 (5, 'ravi', 'mumbai');
 
 create table orders(
 order_id int primary key,
 customer_id int,
 amount int,
 order_date date
 
 );
 insert into orders(order_id, customer_id, amount, order_date)
 values
 (101, 1, 5000, '2023-05-10'),
 (102, 2, 7000, '2023-05-11'),
 (103, 1, 3000, '2023-05-12'),
 (104, 3, 8000, '2023-05-13'),
 (105, 4, 2000, '2023-05-14'),
 (106, 2, 4000, '2023-05-15');
 
 #Show total order amount for each customer.
 select orders.customer_id, sum(amount)
 from orders 
 group by customer_id;
 
 #Show total number of orders for each customer.
 select customer_id, count(*)
 from orders
 group by customer_id;
 
# show the average order amount per customer.
select customers.customer_id, avg(amount)
from orders
group by customer_id;
select * from customers;

SELECT customer_id, SUM(amount) AS total_amount
FROM orders
GROUP BY customer_id
HAVING SUM(amount) > 8000;

select customer_id, avg(amount)
from orders
group by customer_id
having avg(amount);

#Show customers who placed more than 1 order.

select customer_id, count(*)
from orders
group by customer_id 
having count(*) > 1;

#Show cities where total sales is more than 10000.
select c.city,sum(o.amount)
from customers c
join orders o
on c. customer_id = o.customer_id
group by city
having sum(o.amount) >10000;

SET SQL_SAFE_UPDATES = 1;
UPDATE orders
set amount= 5000
where amount = 6000;

#Show customers whose average order amount is greater than 4000.
select customer_id, avg(amount)
from orders
group by customer_id
having avg(amount) >4000;

#Show only those customers who have placed orders worth less than 5000.
select distinct c.customer_id,c.customer_name
from customers c
join orders o 
on c.customer_id = o.customer_id
where o.amount <5000;
#Show customer name with total order amount. (INNER JOIN — only customers with orders)
select c.customer_name, sum(amount)
from customers c
 join orders o
 on c.customer_id = o.customer_id
 group by c.customer_name;
 
 #Show city-wise total sales.
 select c.city, sum(o.amount)
 from customers c
join orders o
on c.customer_id = o.customer_id
group by c.city;

#Show number of customers in each city who have placed orders.
SELECT c.city, COUNT(DISTINCT c.customer_id) AS customers_with_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

select o.customer_id, sum(amount)
from orders o
group by o.customer_id;

select o.customer_id, count(amount)
from orders o 
group by customer_id;
#union (unique) records

select customer_id
from customers
union
select customer_id
from orders;
#Show average order amount per customer.
select o.customer_id, avg(amount)
from orders o
group by customer_id;

#Show maximum order amount per customer.
select o.customer_id, max(amount)
from orders o
group by customer_id;

select o.customer_id, min(amount)
from orders o
group by customer_id;

#GROUP BY with HAVING
#6) Show customers who spent more than 8000 total.
select o.customer_id, sum(amount)
from orders o
group by customer_id
having sum(amount)>8000;

select o.order_id, min(amount)
from orders o
group by order_id
having min(amount)>8000;

#Show customers who placed more than 1 order.
select o.customer_id, count(amount)
from orders o
group by customer_id
having count(*)>1;

#Show cities where total sales is more than 10000.
select c.city, sum(amount)
from customers c
join orders o 
on c.customer_id = o.customer_id
group by c.city
having sum(o.amount)>10000;

#Show customers whose average order amount is greater than 4000.

SELECT 
    customer_id, AVG(amount)
FROM
    orders
GROUP BY customer_id
HAVING AVG(amount) > 4000;

#Show only those customers who have placed orders worth less than 5000.
SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.amount < 5000;

#Show customer name with total order amount.
select c.customer_name, sum(o.amount)
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_name;

#Show city-wise total sales.
select c.city, sum(amount)
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.city;

#Show number of customers in each city who have placed orders.
select c.city, count(amount)
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.city; 

#Show customer who has placed the highest total order amount.

SELECT c.customer_name, SUM(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_amount DESC
LIMIT 1;

