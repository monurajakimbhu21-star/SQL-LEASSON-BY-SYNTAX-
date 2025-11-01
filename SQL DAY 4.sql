create database employee;
use employee;
create table employee(
empID int primary key,
name varchar(50),
Department varchar(50),
salary int,
joinDate Date,
city varchar(50)
);
insert into employee (empID, name, Department, salary, joinDate, city)
values
(1, 'ramesh kumar', 'hr', 35000, '2023-04-15', 'delhi'),
(2, 'sita verma', 'it', 55000, '2022-11-20', 'mumbai'),
(3, 'amit sharma', 'finance', 45000, '2021-08-10', 'pune'),
(4, 'priya singh', 'it', 60000, '2020-05-05', 'delhi'),
(5, 'rajpatel', 'marketing', 40000, '2023-02-12', 'chennai');
select* from employee;
# table 2 Department
create database department;
use department;
create table department(
 DeptID int primary key,
 department varchar(50),
 manger varchar(50)
);
insert into department (DeptID, department, manger)
values
(101, 'hr', 'sunita mehta'),
(102, 'it', 'rohit sharma'),
(103, 'finance', 'deepak verma'),
(104, 'marketing', 'anjali singh');

#  Inner join show employee name with their department manger
SELECT employee.name, employee.Department, department.manger
from employee.employee
inner join department
on employee.department = department.department;

# left join- show all employee and their manager( even if department doesn't match)

