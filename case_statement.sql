drop database if exists sql_class_3;

create database sql_class_3;

use sql_class_3;
/* A CASE statement in MySQL is a powerful conditional expression that allows you to perform conditional logic within your SQL queries. 
It's often used to create custom calculated columns, aggregate data based on certain conditions, or control the flow of the query. Let's explore a real-life example to illustrate how you can use a CASE statement in MySQL.

SYNTAX:
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ...
    ELSE resultN
END
*/

--EXAMPLE1
-- create table
CREATE TABLE employee (
    id INT auto_increment PRIMARY KEY,
    name VARCHAR(50),
    department_id INT
);
INSERT INTO employee (name, department_id) VALUES
("Shailja",1),
("Amie",2),
("Sam",3),
("Sai",4);
Select * from employee;

-- We want to classify employee based on their department:
SELECT
    id,
    name,
    department_id,
    CASE
        WHEN department_id = 1 THEN 'HR'
        WHEN department_id = 2 THEN 'Engineering'
        WHEN department_id = 3 THEN 'Sales'
        ELSE 'Unknown'
    END AS department_name
FROM
    employee;


-- EXAMPLE 2
/*
Employee Bonus Calculation:Suppose you have an employees table with information about employees, including their names, salaries, and years of service. 
You want to categorize employees into different bonus tiers based on their years of service and calculate the bonus for each employee accordingly.

Here's how you can use a CASE statement to achieve this:
*/

-- Create the employees table
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(255),
    salary DECIMAL(10, 2),
    years_of_service INT
);
-- Insert some sample data into the employees table
INSERT INTO employees (employee_name, salary, years_of_service)
VALUES
    ('John Doe', 60000.00, 3),
    ('Jane Smith', 75000.00, 7),
    ('Bob Johnson', 85000.00, 12),
    ('Alice Brown', 100000.00, 18);

Select * from employees;

SELECT
    employee_id,
    employee_name,
    years_of_service,
    CASE
        WHEN years_of_service < 5 THEN 0
        WHEN years_of_service >= 5 AND years_of_service < 10 THEN 500
        WHEN years_of_service >= 10 AND years_of_service < 15 THEN 1000
        ELSE 2000
    END AS bonus_amount
FROM
    employees;
    
/*
In this SQL query:

We use the CASE statement to categorize employees into different bonus tiers based on their years of service. Employees with less than 5 years of service receive no bonus, those with 5 to 9 years receive a $500 bonus, those with 10 to 14 years receive a $1,000 bonus, and those with 15 or more years receive a $2,000 bonus.

We select the employee_id, employee_name, and years_of_service columns from the employees table.

We calculate the bonus_amount for each employee using the CASE statement.

The result of this query will provide you with a list of employees, their years of service, and the corresponding bonus amounts based on the defined criteria.
*/

-- Example 3:

-- Create the orders table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    shipping_method VARCHAR(255)
);

-- Insert some sample data into the orders table
INSERT INTO orders (order_date, total_amount, shipping_method)
VALUES
    ('2023-09-01', 150.00, 'Standard'),
    ('2023-09-02', 200.00, 'Express'),
    ('2023-09-03', 75.00, 'Standard'),
    ('2023-09-04', 300.00, 'Express'),
    ('2023-09-05', 50.00, 'Economy');

Select * from orders;

-- let's use the CASE statement with values to calculate the shipping cost for orders based on the shipping method chosen by customers:

SELECT
    order_id,
    order_date,
    total_amount,
    shipping_method,
    CASE shipping_method
        WHEN 'Standard' THEN total_amount * 0.1
        WHEN 'Express' THEN total_amount * 0.2
        ELSE total_amount * 0.05
    END AS shipping_cost
FROM
    orders;

/*
In this query:

We use the CASE statement with values to calculate the shipping cost for each order based on the shipping method chosen by customers. For 'Standard' shipping, we charge 10% of the total amount, for 'Express' shipping, we charge 20%, and for any other shipping method (in this case, 'Economy'), we charge 5%.
The result of this query will provide you with a list of orders, their shipping methods, and the calculated shipping cost for each order.

*/

-- IF() in SQL

SELECT 
    id, 
    name, 
    department_id,
    IF(department_id = 1, 'HR Department', 
        IF(department_id = 2, 'Engineering Department', 
            IF(department_id = 3, 'Sales Department', 'Other Department')
        )
    ) AS department_name
FROM 
    employees;
