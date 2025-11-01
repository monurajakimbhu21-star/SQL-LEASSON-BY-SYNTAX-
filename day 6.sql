CREATE DATABASE EMPLOYEE;
USE EMPLOYEE;

CREATE TABLE EMPLOYEE(
EmpID INT PRIMARY KEY,
NAME VARCHAR(50),
DEPARTMENT VARCHAR(50),
SALARY INT,
JOINDATE DATE,
CITY VARCHAR(50)

);
INSERT INTO EMPLOYEE ( EmpID, NAME, DEPARTMENT, SALARY, JOINDATE, CITY)
VALUES
(1, 'Ramesh Kumar', 'HR', 35000, '2023-04-15', 'Delhi'),
(2, 'Sita Verma', 'IT', 55000, '2022-11-20', 'Mumbai'),
(3, 'Amit Sharma', 'Finance', 45000, '2021-08-10', 'Pune'),
(4, 'Priya Singh', 'IT', 60000, '2020-05-05', 'Delhi'),
(5, 'Rahul Mehta', 'HR', 40000, '2023-01-10', 'Chennai'),
(6, 'Anjali Gupta', 'Finance', 50000, '2021-02-12', 'Mumbai');
SELECT * FROM EMPLOYEE;
#Find employees who earn more than the average salary.
SELECT NAME, SALARY
FROM EMPLOYEE
WHERE SALARY > ( SELECT AVG(SALARY)
 FROM EMPLOYEE);

SELECT NAME , SALARY 
FROM EMPLOYEE
WHERE SALARY < (SELECT AVG(SALARY) 
FROM EMPLOYEE);

#. List employees who work in the same department as 'Sita Verma'.

SELECT NAME, DEPARTMENT
FROM EMPLOYEE
WHERE DEPARTMENT = (
SELECT DEPARTMENT
FROM EMPLOYEE 
WHERE NAME = 'SITA VERMA');
SELECT NAME , DEPARTMENT
FROM EMPLOYEE
WHERE DEPARTMENT = (
SELECT DEPARTMENT
FROM EMPLOYEE
WHERE NAME = 'PRIYA SINGH');

#Find employees whose salary is equal to the minimum salary in the company.
SELECT NAME, SALARY
FROM EMPLOYEE
WHERE SALARY = (SELECT MIN(SALARY) FROM EMPLOYEE);



#4. List departments that have at least one employee with salary greater than 50,000.
SELECT DISTINCT Department
FROM Employee
WHERE Department IN (
    SELECT Department
    FROM Employee
    WHERE Salary > 50000);
#Find employees who are not in the ‘Finance’ department using a subquery.    
SELECT Name, Department
FROM Employee
WHERE Department NOT IN (
    SELECT Department 
    FROM Employee 
    WHERE Department = 'Finance'
);

#Find employees whose department has an average salary greater than 45,000.
SELECT NAME, DEPARTMENT, SALARY
FROM EMPLOYEE
WHERE DEPARTMENT IN (
SELECT DEPARTMENT
FROM EMPLOYEE
GROUP BY DEPARTMENT
HAVING AVG(SALARY) > 45000);

#Use EXISTS to find departments that have at least one employee from Delhi.
SELECT DISTINCT Department
FROM Employee e1
WHERE EXISTS (
    SELECT 1 
    FROM Employee e2
    WHERE e1.Department = e2.Department
    AND e2.City = 'Delhi'
);
#Find the second highest salary using a subquery.
SELECT MAX(Salary) AS Second_Highest_Salary
FROM Employee
WHERE Salary < (SELECT MAX(Salary) 
FROM Employee);

#10. List employees who earn more than any employee in the HR department.

SELECT Name, Salary
FROM Employee
WHERE Salary > ANY (
    SELECT Salary 
    FROM Employee 
    WHERE Department = 'HR'
    
);
SELECT NAME, SALARY
FROM EMPLOYEE
WHERE SALARY >ANY (
SELECT SALARY
FROM EMPLOYEE
WHERE DEPARTMENT = 'HR');

