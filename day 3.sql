CREATE DATABASE Employee;
use Employee;
CREATE TABLE Employee (
EmpID INT PRIMARY KEY,
Name varchar(50),
Department varchar(50),
Salary INT,
JoinDate DATE,
City VARCHAR(50)
);

INSERT INTO Employee (EmpID,name, Department, Salary, JoinDate, City)
VALUES
(1, 'RAMESH KUMSR', 'HR', 35000, '2023-04-15', 'DELHI'),
(2, 'SITA VERMA', 'IT', 55000, '2022-11-20', 'MUMBAI'),
(3, 'AMIT SHARMA', 'FINANCE', 45000, '2022-05-05', 'PUNE'),
(4, 'PRIYA SINGH', 'IT', 60000, '2020-05-05', 'DELHI'),
(5, 'RAJ PATEL', 'MARKETING', 40000, '2023-02-12', 'CHENNAI'),
(6, 'NEHA GUPATA', 'HR', 38000, '2024-01-01', 'KOLKATA');
SELECT * FROM employee;

# Employee not from HR Department
select * from Employee
where department <> 'hr';
SELECT * FROM employee
where department <> 'it';
SELECT * FROM employee
WHERE Department <> 'finance';
Select * from employee 
where department <>'marketing';

# employee who joined between 2021 and 2023
Select * from employee
where joinDate between '2021-01-01' and '2023-12-31';

#Employee whose name start with 'p'
SELECT * FROM employee
where name like 'p%';
SELECT * FROM Employee
where name like 'r%';

#count number of employees in each department

SELECT Department, count(*) 
from employee 
group by department;

SELECT salary, COUNT(*)
FROM Employee
group by salary;

# find the highest salary in each department
SELECT Department, max(salary) as hight_salary
From employee 
group by department;

select department, min(salary) as lowest_salary
from employee
group by department;

#show employee whose salary is between 40000 and 60000
SELECT * FROM Employee
where salary between 40000 and 60000;
SELECT * FROM Employee
where salary between 35000 and 60000;

# find employee working in it department from delhi
select * from employee
where department = 'it' and city = 'delhi';

select * from employee
where department = 'finance' and city = 'delhi';






