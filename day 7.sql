create database Employee;
use Employee;
create table Employee(
EmpID int primary key,
Name varchar(50),
Department varchar(50),
salary int,
joindate Date,
City varchar(50)

);
select * from Employee;
insert into Employee( EmpID, Name, Department, Salary, Joindate, City)
values
(1, 'ramesh kumar', 'HR', 35000, '2023-04-15', 'Delhi'),
(2, 'Sita Vrema', 'IT', 55000, '2022-11-20', 'mumbai'),
(3, 'Amit Sharma', 'Finance', 48000, '2023-02-05', 'Delhi'),
(4, 'Neha Singh', 'IT', 60000, '2021-09-10', 'chennai'),
(5, 'Ravi Patel', 'HR', 40000, '2022-06-25', 'Delhi'),
(6, 'priya mehta', 'Marketing', 45000, '2023-01-01', 'mumbai'),
(7, 'karan joshi', 'Finance', 52000, '2023-05-18', 'Delhi');

# Find the total salary of each department.
select department, sum(salary)
from Employee
group by Department;

# Find the the average salary in City
Select city, avg(salary)
from employee
group by city;

# count how many employees are in each departmnet
Select Department, count(EmpID)
From employee
group by department;
# Find department where the total salary is more than 90,000.
select department, sum(salary)
from Employee
group by Department
having sum(salary) > 90000;

# Find the hight salary in each Department
select department, max(salary)
from employee
group by department;

# Find the lowest salary in each Department 

select department, min(salary)
from employee
group by department;
#Find the number of employees who joined in 2023.

select count(EmplD)
from Employee
where year(joinDate) = 2023;

#Find total salary for each city, but only include cities where the total is above 1,00,000.

Select city, sum(salary)
from Employee
group by city
having sum(salary) > 100000;
