create database company;
use company;
create table Employee(
EmpID int primary key,
Name varchar(50),
DepartmentID int,
Salary int,
City varchar(50),
joinDate Date
);
insert into Employee(EmpID, Name, DepartmentID, Salary, City, joindate)
values
(1, 'ramesh kumar', 101, 35000, 'Delhi', '2022-04-15'),
(2, 'sita verma', 102, 40000, 'mumbai', '2021-03-21'),
(3, 'rajesh gupta', 103, 50000, 'kolkata', '2020-07-12'),
(4, 'priya sharma', 101, 45000, 'delhi', '2023-01-05'),
(5, 'amit singh', 102, 55000, 'chennai', '2019-06-10');

create table Department(
DepartmentID int primary key,
DepartmentName varchar(50)
);
insert into Department(DepartmentID, DepartmentName)
values
(101, 'HR'),
(102, 'IT'),
(103, 'Finance');

#Find the total salary by each department
select DepartmentID, sum(salary)
from Employee
group by DepartmentID;

#

# find average salary by each city
select city, avg(salary)
from Employee
group by city;

# find how many employee are in each department
select departmentID, count(EmpID)
from employee
group by DepartmentID;

#Find departments where total salary is more than 80,000
select DepartmentID, sum(salary)
from employee
group by DepartmentID
having sum(salary) >80000;

#Find cities where average salary is greater than 40,000

select city, avg(salary)
from employee
group by city
having avg(salary) >40000;

# find total salary by each department name
select d.DepartmentName, sum(e.salary)
from Employee e
join Department d on e.DepartmentID = d.DepartmentID
group by d.DepartmentName;

