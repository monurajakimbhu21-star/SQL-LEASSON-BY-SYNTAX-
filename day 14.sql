create database company;
use company;
create table Employee(
EmpID int primary key,
EmpName varchar(50),
DeptID int,
Salary int,
City varchar(50)

);
insert into Employee(EmpID, EmpName, DeptID, Salary, City)
values
(1, 'ramesh kumar', 101, 35000, 'delhi'),
(2, 'sita vrema', 102, 40000, 'mumbai'),
(3, 'rajesh gupta', 103, 50000, 'kolkata'),
(4, 'aman singh', 102, 38000, 'delhi'),
(5, 'priya megta', 103, 45000, 'pune');

create table Department(
DeptID int primary key,
DeptName varchar(50),
Location varchar(50)
);
insert into Department(DeptID, DeptName, Location)
values
(101, 'hr', 'delhi'),
(102, 'finance', 'mumbai'),
(103, 'IT', 'banalore'),
(104, 'marketing', 'chennai');
#Display employee names with their department names using INNER JOIN.
select e.EmpName, d.DeptName
from employee e
inner join Department d
on e.DeptID = d.DeptID;
#List all employees even if they are not assigned to any department.
select e.EmpName, d.DeptID
from employee e
inner join department d
on e.DeptID = d.DeptID;

select city
from employee;

#Display all employees and all departments (FULL JOIN).
#select table1.column1, table2.colum1
#from table1
#full join table2
#on table1.comman_column = table2.comman _column 

#Retrieve employee names and department locations.
select e.EmpName, d.Location
from Employee e
join Department d
on e.deptID = d.DeptID;

#Find highest-paid employee in each department.
select d.DeptName, max(salary)
from employee e
join Department d
on e.DeptID = d.DeptID
group by DeptName;

#List employees with department name and sort by salary (highest first).
select e.EmpName, DeptName, Salary
from Employee e
inner join Department d
on e.DeptID = d.DeptID
order by Salary Desc;
