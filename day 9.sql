create database  company;
use company;
create table employee(
EmpID int primary key,
Name varchar(50),
DepartmentID int,
Salary int,
City varchar(50),
Joindate Date
);
insert into employee(EmpID, Name, DepartmentID, Salary, City, Joindate)
values
(1, 'ramesh kumar', 101, 35000, 'delhi', '2022-04-15'),
(2, 'sita verma', 102, 40000, 'mumbai', '2021-03-21'),
(3, 'rajesh gupta', 103, 50000, 'kolkata', '2023-07-10'),
(4, 'neha sharma', 104, 30000, 'delhi', '2023-02-18'),
(5, 'pooja singh', 105, 45000, 'pune', '2022-09-25');

create table Department(
DepartmentID int primary key,
DepartmentName varchar(50),
Manager varchar(50)
);
insert into Department( DepartmentID, DepartmentName, Manager)
values
(101, 'HR', 'Rajesh'),
(102, 'IT', 'Neha'),
(103, 'Finance', 'sameer'),
(104, 'marketing', 'priya');

# show all employee name with their depatment name.
select employee.name, department.departmentName
from employee
join Department
on employee.departmentID = department. departmentID;

#show each department's total salary.
select d.DepartmentName, sum(e.salary) as totalsalary
from employee e
join Department d;

#Find average salary of employees in each department
select d.DepartmentName, avg(e.salary)
from employee e
join Department d
on e.DepartmentID = d.DepartmentID
group by d.DepartmentName;

#List all employees who joined after 2022-01-01.
select Name, joinDate
from employee
where joindate > '2022-01-01';

#Find the highest salary in each city.
select city, max(salary)
from employee e
group by city;




