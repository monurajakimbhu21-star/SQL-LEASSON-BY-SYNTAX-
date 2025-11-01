# Subqueries (Nested Queries), EXISTS / IN / ANY / ALL, and CASE statements — these are advanced but super useful for real-world SQL analysis
create database employee;
use employee;
create table employee (
EmpId int primary key,
Name varchar(50),
Depatment varchar(50),
Salary int,
Joindate Date,
City varchar(50)
);
select* from employee;


INSERT INTO employee (EmpID, Name, Depatment, Salary, JoinDate, City)
VALUES
(1, 'RAMESH KUMAR', 'HR', 35000, '2023-04-15', 'DELHI'),
(2, 'SITA VERMA', 'IT', 55000, '2022-11-20', 'MUMBAI'),
(3, 'AMIT SHARMA', 'FINANCE', 45000, '2021-08-10', 'PUNE'),
(4, 'PRIYA SINGH', 'IT', 60000, '2020-05-05', 'DELHI'),
(5, 'RAHUL MEHTA', 'HR', 30000, '2021-02-10', 'KOLKATA'),
(6, 'ANJALI NAIR', 'FINANCE', 48000, '2023-06-01', 'CHENNAI'),
(7, 'VIKAS PATIL', 'MARKETING', 40000, '2022-09-15', 'PUNE');
select * from employee;

# find the total number of employee
SELECT COUNT(*)
FROM EMPLOYEE;

# FIND THE AVERAGE SALARY OF THE EMPLOYEE
SELECT AVG(SALARY)
FROM EMPLOYEE;

# FIND THE HIGHT AND LOWEST SALARY 
SELECT MAX(SALARY), MIN(SALARY)
FROM EMPLOYEE;

# FIND THE TOTAL SALARY PAID EACH DEPARTMENT
SELECT DEPATMENT, SUM(SALARY)
FROM EMPLOYEE
GROUP BY DEPATMENT;

# find the average salary by department

SELECT DEPATMENT, AVG(SALARY)
FROM EMPLOYEE
GROUP BY DEPATMENT;




