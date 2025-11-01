create database company;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    manager_id INT
);
INSERT INTO Employees (emp_id, emp_name, department, salary, manager_id)
VALUES
(1, 'Alex', 'HR', 50000, 4),
(2, 'Bob', 'IT', 70000, 4),
(3, 'Carol', 'IT', 60000, 5),
(4, 'David', 'HR', 90000, NULL),
(5, 'Eva', 'Finance', 80000, NULL),
(6, 'Frank', 'IT', 55000, 2),
(7, 'Grace', 'Finance', 65000, 5);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(50),
    hours_worked INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);
INSERT INTO Projects (project_id, emp_id, project_name, hours_worked)
VALUES
(101, 1, 'HRMS', 30),
(102, 2, 'ERP', 55),
(103, 3, 'CRM', 45),
(104, 4, 'ATS', 25),
(105, 5, 'Billing', 50),
(106, 6, 'CRM', 35),
(107, 7, 'Billing', 40);

#Find the highest salary in each department.
select E.department, max(salary)
from Employees E
group by department;

#Find the lowest  salary in each department.
select E.department, min(salary)
from Employees e
group by department;

#Find the 2nd highest salary in the company.
select salary
from Employees
order by salary desc 
LIMIT 1 OFFSET 1;

#Display employees with salaries above the department average.
select emp_name, salary, department
from employe:
    SELECT AVG(salary)
    FROM Employees
    WHERE department = e.department
);
SELECT emp_name, salary, department
FROM Employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
    WHERE department = e.department
);
#. Find employees who work on more than one project.
select emp_id, count(project_id)
from projects
group by emp_id
having count(project_id)>1;

#Display total hours worked by each employee.
select e.emp_name, sum(p.hours_worked)
from  Employees e
join projects p
on e.emp_id = p.emp_Id
group by e.emp_name;
#Find departments where total salary cost is more than 1,20,000.
select e.department, sum(salary)
from Employees e
group by Department
having sum(salary)>120000;
#Find employees who do not have any manager.
select e.emp_name
from employees e
where manager_id is null;

#Find the top 3 highest paid employees.
select e.emp_name,salary
from employees e
order by salary DESC
LIMIT 3;

#Show employees and their manager names.
SELECT e.emp_name AS employee,
       m.emp_name AS manager
FROM Employees e
LEFT JOIN Employees m
ON e.manager_id = m.emp_id;
