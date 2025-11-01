CREATE DATABASE Employee;
use Employee;
CREATE TABLE Employee (
Emp_id INT PRIMARY KEY,
Name varchar(50),
Department VARCHAR(50),
Salary INT,
JoinDate DATE,
City VARCHAR(50)
);
SELECT * FROM Employee;
INSERT INTO Employee (Emp_id, Name, Department, Salary, joinDate, City)
VALUES
(1, 'RAMESH KUMAR', 'HR', 35000, '2023-04-15', 'DELHI'),
(2, 'SITA VERMA', 'IT', 55000, '2022-11-20', 'MUMBAI'),
(3, 'AMIT SHARMA', 'FINANCE', 45000, '2021-08-10', 'PUNE'),
(4, 'PRIYA SINGH', 'IT', 60000, '2020-01-10', 'DELHI'),
(5, 'RAHUL METHA', 'HR', 30000, '2024-01-15', 'CHENNAI'),
(6, 'NEHA GUPTA', 'FINANCE', 48000, '2023-09-15', 'KOLKATA');
SELECT *FROM Employee;
SELECT * FROM Employee
where Department = 'it';
SELECT * FROM Employee
where department = 'finance';
SELECT * FROM Employee
Where department = 'hr';
SELECT * FROM Employee 
WHERE  department = 'finance';
SELECT * FROM Employee
where city = 'delhi';
SELECT * FROM Employee
where salary > 40000;
SELECT * FROM Employee
where salary <45000;
SELECT * FROM Employee
where department = 'finance' and city = 'pune';
SELECT * FROM Employee
where department = 'finance' and salary = 45000;
SELECT * FROM Employee
WHERE Department = 'pune' or city = 'mumbai';
SELECT * FROM Employee
where not department = 'hr';
SELECT * FROM Employee 
where not department = 'finance';
SELECT * FROM Employee 
order by salary DESC;
SELECT * FROM Employee;
SELECT * FROM Employee
where salary > 45000;
SELECT * FROM Employee
where salary > 50000;
SELECT * FROM Employee 
where name like 'r%';
SELECT * FROM Employee
where name like 'a%' or 'r%';
SELECT * FROM employee
where name like 'a%';
SELECT * FROM Employee
where department <> 'hr';
SELECT * FROM Employee
where salary > (SELECT AVG(SALARY)  FROM Employee);