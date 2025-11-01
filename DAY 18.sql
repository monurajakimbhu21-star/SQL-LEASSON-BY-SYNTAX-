create database  company;
use company;
create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50)
);
insert into customers(customer_id, customer_name, city)
values
(1, 'ramesh', 'delhi'),
(2, 'sita', 'mumbai'),
(3, 'amit', 'delhi'),
(4, 'john', 'chennai');

create table orders(
order_id int primary key,
customer_id int,
order_date Date,
amount int

);
insert into orders(order_id, customer_id, order_date, amount)
values
(101, 1, '2024-01-12', 5000),
(102, 2, '2024-02-15', 3000),
(103, 1, '2024-02-28', 8000),
(104, 3, '2024-03-05', 7000),
(105, 2, '2024-03-12', 2000);

#Show the total order amount per customer.
select o.customer_id, c.customer_name, sum(o.amount)
from orders o
join customers c on c.customer_id = o.customer_id
group by o.customer_id, c.customer_name;

#Total order amount per city
select c.city, sum(o.amount)
from customers c
join orders o on o.customer_id = c.customer_id
group by c.city;


#Customers who placed more than 1 order
SELECT o.customer_id, c.customer_name, COUNT(*) AS order_count
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY o.customer_id, c.customer_name
HAVING COUNT(*) > 1;

#Customers who spent more than 10,000 in total
select c.customer_name, sum(o.amount)
from orders o
join customers c on c.customer_id = o.customer_id
group by o.customer_id, c.customer_name
having sum(o.amount) >10000;

select * from customers where city in ("delhi", "mumbai");

#Show customer name and their total spending.
select c.customer_name, sum(o.amount)
from customers c
left join orders o on o.customer_id = c.customer_id
group by c.customer_name;