-- limit, offset and order by

create database class2 ;
use class2;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,  -- Primary key with auto-increment
    employee_name VARCHAR(100) NOT NULL,        -- Employee name, cannot be null
    department VARCHAR(50) NOT NULL,            -- Department name
    salary DECIMAL(10, 2) DEFAULT 0.00,         -- Salary with a default value of 0.00
    hire_date DATE                              -- Date the employee was hired
);
INSERT INTO employees (employee_name, department, salary, hire_date)
VALUES 
('Alice', 'HR', 50000.00, '2020-05-15'),
('Bob', 'IT', 60000.00, '2019-08-20'),
('Charlie', 'Sales', 55000.00, '2021-03-10'),
('David', 'IT', 62000.00, '2018-11-25'),
('Eve', 'HR', 48000.00, '2022-01-05'),
('Frank', 'Sales', 51000.00, '2023-07-12');

select * from employees;

-- fetch 1st 3 rows
SELECT * 
FROM employees
LIMIT 3;

-- Skip 3 rows and fetch the next 3 rows

SELECT * 
FROM employees
LIMIT 3, 3;

-- Skip the First 3 Rows and Fetch the Next 3 Rows
SELECT * 
FROM employees
LIMIT 3 OFFSET 3;

-- order by
SELECT * 
FROM employees
ORDER BY employee_id DESC;

SELECT * 
FROM employees
ORDER BY salary;

-- select with aliases
SELECT 
    employee_id AS EmpID, 
    employee_name AS Name, 
    department AS Dept, 
    salary AS Salary, 
    hire_date AS HireDate
FROM employees;
