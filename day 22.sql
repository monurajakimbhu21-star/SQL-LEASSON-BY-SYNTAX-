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
 
 