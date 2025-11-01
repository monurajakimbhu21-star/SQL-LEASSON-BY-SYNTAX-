create database company;

create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50)
);
insert into customers(customer_id, customer_name, city)
values
(1,'rahul', 'delhi'),
(2, 'asha', 'mumbai'),
(3, 'vikarm', 'pune'),
(4, 'neha', 'delhi');

create table orders(
order_id int primary key,
customer_id int,
amount int, 
order_date date
);
insert into orders(order_id, customer_id, amount, order_date)
values
(101, 1, 5000, '2023-01-15'),
(102, 2, 7000, '2023-02-10'),
(103, 1, 8000, '2023-03-05'),
(104, 3, 2000, '2023-04-12'),
(105, 4, 9000, '2023-04-20');

#Customers who placed at least one order.
select distinct c.customer_id,c.customer_name
from customers c
join orders o
on c.customer_id = o.customer_id;

SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

#Customers who have not placed any order
select c.customer_id, c.customer_name
from customers c
join orders o
on c.customer_id = o.customer_id
where o.order_id is null;
#Customers who spent more than the average order amount
-- avg per-order amount

