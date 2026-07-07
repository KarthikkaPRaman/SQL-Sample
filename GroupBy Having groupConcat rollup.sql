drop database if exists mysql_class3;

create database mysql_class3;

use mysql_class3;

/*
The GROUP BY clause in MySQL is used to aggregate rows that have the same values in specified columns, often used with aggregate functions like COUNT(), SUM(), AVG(), MAX(), and MIN(). 
It allows you to perform calculations on each group of rows based on the grouped columns.

*Grouping Rows: GROUP BY organizes rows into groups based on the values of one or more columns.
*Aggregate Functions: After grouping, aggregate functions can be applied to each group to get summary information.

syntax:

SELECT column1, aggregate_function(column2)
FROM table
GROUP BY column1;
*/

-- EXAMPLE 1
CREATE TABLE sales_data (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    region VARCHAR(50),
    product_id INT,
    product_name VARCHAR(100),
    customer_name VARCHAR(100),
    sale_date DATE,
    sales_amount DECIMAL(10, 2)
);

INSERT INTO sales_data (region, product_id, product_name, customer_name, sale_date, sales_amount) VALUES
('North', 101, 'Laptop', 'John', '2025-01-01', 1000.00),
('North', 102, 'Tablet', 'Alice', '2025-01-02', 500.00),
('North', 101, 'Laptop', 'Bob', '2025-01-03', 1200.00),
('South', 103, 'Smartphone', 'Carol', '2025-01-04', 800.00),
('South', 101, 'Laptop', 'David', '2025-01-05', 1500.00),
('East', 104, 'Headphones', 'Eve', '2025-01-06', 200.00),
('East', 104, 'Headphones', 'Frank', '2025-01-07', 250.00),
('West', 102, 'Tablet', 'Grace', '2025-01-08', 400.00),
('West', 101, 'Laptop', 'Hannah', '2025-01-09', 900.00);

select * from sales_data;

-- group by
SELECT region, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region;

SELECT region, count(*) AS count_region
FROM sales_data
GROUP BY region;

SELECT region, product_name, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region, product_name;
-- having
SELECT region, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region
HAVING SUM(sales_amount) > 2000;

SELECT region, product_name, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region, product_name
HAVING SUM(sales_amount) > 1000;

-- group_concat
SELECT region, GROUP_CONCAT(customer_name SEPARATOR ', ') AS customers
FROM sales_data
GROUP BY region;

SELECT region, GROUP_CONCAT(product_name ORDER BY product_name ASC SEPARATOR ', ') AS products
FROM sales_data
GROUP BY region;

-- rollup
SELECT region, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region WITH ROLLUP;

SELECT region, product_name, SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY region, product_name WITH ROLLUP;

-- EXAMPLE 2

-- Step 1: Create the table
CREATE TABLE employes (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    years_of_experience INT
);

-- Step 2: Insert sample data
INSERT INTO employes (department, salary, years_of_experience) VALUES
    ('HR', 60000.00, 3),
    ('IT', 75000.00, 5),
    ('IT', 80000.00, 8),
    ('Sales', 55000.00, 2),
    ('Sales', 62000.00, 4);

Select * from employes;

-- Example1: Find average salary for each department
SELECT department, AVG(salary)
FROM employes
GROUP BY department;

-- Example2: Find average salary above $65000 for each department
SELECT department, AVG(salary) AS avg_salary
FROM employes
GROUP BY department
HAVING avg_salary > 65000.00;

-- Example3: Find average salary above $60000 for departments with more than one employee
SELECT department, AVG(salary) AS avg_salary
FROM employes
GROUP BY department
HAVING COUNT(employee_id) > 1 AND avg_salary > 60000.00;

-- Example4: Find average salary, number of employees for departments with avg_salary > $60000 and more than one employee
SELECT department, AVG(salary) AS avg_salary, COUNT(employee_id) AS num_employees
FROM employes
GROUP BY department
HAVING avg_salary > 60000.00 AND num_employees > 1;

-- Example with GROUP BY on two columns: Find average salary for each department and experience level
SELECT department, years_of_experience, AVG(salary) AS avg_salary
FROM employes
GROUP BY department, years_of_experience;
