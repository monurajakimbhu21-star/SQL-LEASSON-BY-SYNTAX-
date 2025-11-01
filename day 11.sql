create database comapny;
use comapny;
create table employee(
EmpID int primary key,
Name varchar(50),
DepartmentID int,
Salary int,
city varchar(50),
joindate date
);
insert into Employee(EmpID, Name, DepartmentID, Salary, City, joindate)
values
(1, 'ramesh kumar', 101, 35000, 'delhi', '2022-04-15'),
(2, 'sita verma', 102, 40000, 'mumbai', '2021-03-21'),
(3, 'rajesh gupta', 103, 50000, 'kolkata', '2020-05-11'),
(4, 'anita sharma', 101, 45000, 'delhi', '2023-01-10'),
(5, 'mohan singh', 102, 42000, 'mumbai', '2022-09-15'),
(6, 'sunita devi', 103, 60000, 'chennai', '2021-07-05');
select * from Employee ;
create table Department(
DepartmentID int primary key,
DepartmentName varchar(50)

);
insert into Department(DepartmentID, departmentName)
values
(101, 'HR'),
(102, 'IT'),
(103, 'Finance');
select * from  Department;
#Find the total salary paid by each department.
select d.DepartmentName, sum(e.salary)
from Employee e
join Department d on e.DepartmentID = D.DepartmentID
group by d. DepartmentName;
#Find departments having total salary more than 80,000
select d.departmentName, sum(e.salary)
from employee e
join Department d on e.DepartmentID = d.DepartmentID
group by d.DepartmentName
having sum(e.salary) >80000;

#Find the average salary of employees in each city.
select city, avg(salary)
from employee
group by city;
#Find departments having total salary more than 80,000

SELECT d.DepartmentName, SUM(e.Salary) AS TotalSalary
FROM Employee e
JOIN Department d ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
HAVING SUM(e.Salary) > 80000;
