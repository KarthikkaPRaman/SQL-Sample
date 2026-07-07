drop database if exists sql_class_4;

create database sql_class_4;

use sql_class_4;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10, 2),
    manager_id INT
);

INSERT INTO employees (employee_id, name, department_id, salary, manager_id)
VALUES
(1, 'Alice', 101, 75000.00, NULL),
(2, 'Bob', 101, 55000.00, 1),
(3, 'Charlie', 102, 60000.00, 1),
(4, 'David', 102, 80000.00, 3),
(5, 'Eve', 103, 45000.00, NULL);

select * from employees;

-- EXISTS with Subquery

-- Find employees who belong to departments that have at least one employee.

SELECT name
FROM employees
WHERE department_id IN (
    SELECT DISTINCT department_id
    FROM employees
);

-- Find employees who are managers (i.e., their employee_id is listed as a manager_id in the same table).

SELECT name
FROM employees e1
WHERE EXISTS (
    SELECT 1
    FROM employees e2
    WHERE e2.manager_id = e1.employee_id
);

-- The EXISTS clause checks if any rows in the subquery satisfy the condition (e2.manager_id = e1.employee_id

-- Find employees in departments that have only one employee.

SELECT name
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(*) = 1
);

-- Subquery in SELECT Statement

-- Show all employees along with the average salary across all departments.

SELECT name, department_id, salary,
       (SELECT AVG(salary) FROM employees) AS avg_salary_across_company
FROM employees;

-- Subquery in FROM Clause

-- Find the total salary for each department and display only those departments with a total salary above 100,000.

SELECT department_id, total_salary
FROM (
    SELECT department_id, SUM(salary) AS total_salary
    FROM employees
    GROUP BY department_id
) AS dept_salaries
WHERE total_salary > 100000;

-- coalesce function

CREATE TABLE employes (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10, 2),
    bonus DECIMAL(10, 2),
    department_id INT
);

INSERT INTO employes (employee_id, name, salary, bonus, department_id)
VALUES
(1, 'Alice', 75000.00, 5000.00, 101),
(2, 'Bob', 55000.00, NULL, 101),
(3, 'Charlie', NULL, 7000.00, 102),
(4, 'David', 80000.00, NULL, NULL),
(5, 'Eve', NULL, NULL, 103);

-- Replace NULL with a Default Value

SELECT name,COALESCE(bonus, 0) AS bonus_or_default
FROM employes;

-- Provide a Fallback for Missing Salary
-- If an employee's salary is NULL, use their bonus as a fallback. If both are NULL, display 0.

SELECT name, COALESCE(salary, bonus, 0) AS effective_income
FROM employes;

-- Use COALESCE in Calculations
-- Calculate the total compensation (salary + bonus) for each employee, replacing NULL values with 0 in the calculation.

SELECT name,COALESCE(salary, 0) + COALESCE(bonus, 0) AS total_compensation
FROM employes;

--  Identify Records with All NULLs
-- Find employees where both salary and bonus are NULL.

SELECT name
FROM employes
WHERE COALESCE(salary, bonus) IS NULL;

