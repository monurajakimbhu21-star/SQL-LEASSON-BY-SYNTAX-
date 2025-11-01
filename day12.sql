create database company;
use company;

create table Employee(
EmpID int primary key,
Name varchar(50),
DeptID int,
Salary int,
City varchar(50)


);
insert into Employee(EmpID, Name, DeptID, Salary, City)
values
(1, 'ramesh kumar', 101, 35000, 'delhi'),
(2, 'sita verma', 102, 40000, 'mumbai'),
(3, 'rajesh gupta', 103, 50000, 'kplkata'),
(4, 'neha sharma', 101, 42000, 'delhi'),
(5, 'aman singh', 104, 38000, 'jaipur');

create table Department(
DeptID int primary key,
DepartmentName varchar(50),
Manager varchar(50)
);
insert into Department(DeptID, DepartmentName, Manager)
values
(101, 'HR', 'Deepak'),
(102, 'IT', ' meena'),
(103, 'Finance' ,'Rohit'),
(105, 'marketing','priya');

#FULL OUTER JOIN
# Show all employees and departments (matched or unmatched).
select e.name, d.DepartmentName
from Employee e
inner join Department d
on e.DeptID = d.DeptID;

#Show employees who work in Delhi and belong to HR department.
select e.Name, e.City, d.DepartmentName
from Employee e
inner join Department d
on e.DeptID = d.DeptID
where e.city = 'delhi' and d.DepartmentName = 'hr';

#Find total salary per department.
select d.DepartmentName, sum(salary)
from Employee e
 join Department d
on e.DeptId = d.DeptID
group by d.DepartmentName;

#Suppose each employee has a ManagerID (from same table). Find employee–manager pairs.