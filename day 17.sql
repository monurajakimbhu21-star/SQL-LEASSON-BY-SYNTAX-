create database company ;
use company;
create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50)
);
insert into customers(customer_id, customer_name, city)
values
(1, 'ramesh', 'delhi'),
(2, 'suresh', 'mumbai'),
(3, 'priya', 'pune'),
(4, 'anjali', 'delhi'),
(5, 'mohit', 'jaipur');

create table orders(
order_id int primary key,
customer_id int,
product varchar(50),
amount int
);
insert into orders(order_id, customer_id, product, amount)
values
(101, 1, 'laptop', 50000),
(102, 2, 'mouse', 700),
(103, 1, 'keyboard', 1200),
(104, 3, 'mobile', 15000),
(105, 2, 'monitor', 8000),
(106, 4, 'camera', 22000);

#Show total amount spent by each customer.
select c.customer_id,sum(o.amount)
from customers c
inner join orders o
on c.customer_id = o.customer_id
group by c.customer_id;

#Show number of orders placed by each customer.

SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

#Show customers who spent more than 10,000 in total.
select c.customer_name, sum(o.amount)
from customers c
inner join orders o
on c.customer_id = o.customer_id
group by c.customer_name
having sum(o.amount)>10000;

#Show cities and the total order amount from each city.
select c.city, sum(amount)
from customers c
inner join orders o
on c.customer_id = o.customer_id
group by c.city;

#Display customers who have not placed any order.
SELECT c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;

#Show the maximum order amount per customer.
select c.customer_name, max(order_id)
from customer c
inner join oredr o
on c.customer_id = o.order_id
group by c.customer_name;
SELECT c.customer_name, MAX(o.amount) AS max_order_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
