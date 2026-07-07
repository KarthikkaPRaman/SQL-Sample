drop database if exists mysql_demo;

create database mysql_demo;

use mysql_demo;

-- Create the table
CREATE TABLE sales (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    quantity INT,
    sale_date DATE
);

-- Insert sample data
INSERT INTO sales (quantity, sale_date) VALUES
    (5, '2023-08-01'),
    (3, '2023-08-02'),
    (7, '2023-08-01'),
    (4, '2023-08-03'),
    (10, '2023-08-02'),
    (NULL,'2024-02-01');

Select * from sales;

-- Aggregate Functions

-- SUM():Returns the sum of a numeric column.
SELECT SUM(quantity) AS total_quantity FROM sales;
SELECT SUM(sale_date) AS total_quantity FROM sales;
-- If you pass a non-numeric column to SUM(),MySQL will try to convert the string values to numbers. This can result in unexpected behavior.

-- AVG():Returns the average value of a numeric column.
SELECT AVG(quantity) AS average_quantity FROM sales;

-- COUNT(): Returns the number of non-null values in a set.
SELECT count(quantity) AS TOTAL_COUNT FROM sales;
SELECT count(*) AS TOTAL_COUNT FROM sales;

-- MIN(): Returns the minimum value in a set.
SELECT MIN(quantity) AS min_quantity FROM sales;
SELECT MIN(sale_date) AS min_quantity FROM sales;

-- MIN(): Returns the maximum value in a set.
SELECT MAX(quantity) AS max_quantity FROM sales;

-- When MAX() or MIN() is used on a VARCHAR column, MySQL performs a lexicographical (dictionary) comparison of the strings.
-- When MAX() or MIN() is used on a DATE column, MySQL compares the dates chronologically.

-- Mathematical Functions

-- Create the data table
CREATE TABLE data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    price DECIMAL(10, 4),
    quantity INT,
    column1 INT,
    column2 INT
);

-- Insert sample data
INSERT INTO data (price, quantity, column1, column2) VALUES
    (10.0000, 5, 10, 15),
    (20.5034, 3, 20, 8),
    (15.7522, 8, 5, 12),
    (5.252, 2, 8, 20),
    (25.9999, 10, 25, 18);

select * from data; 

-- Round the price to two decimal places
SELECT price, ROUND(price, 2) AS rounded_price
FROM data;

-- Find the absolute difference between column1 and column2
SELECT price, column2, ABS(price - column2) AS absolute_difference
FROM data;

-- Calculate the square root of the quantity
SELECT quantity, SQRT(quantity) AS sqrt_quantity
FROM data;

-- Calculate the power of column1 raised to column2
SELECT column1, column2, POWER(column1, column2) AS power_result
FROM data;

-- Find the remainder when dividing column2 by 3
SELECT column2, MOD(column2, 3) AS remainder
FROM data;

-- The CEIL function returns the smallest integer greater than or equal to a given number. 
-- The FLOOR function returns the largest integer less than or equal to a given number.
-- Example using CEIL function
SELECT price, CEIL(price) AS ceil_price
FROM data;

-- Example using FLOOR function
SELECT price, FLOOR(price) AS floor_price
FROM data;


-- Date and time functions 
drop table if exists datetime_data;

-- Create the datetime_data table
CREATE TABLE datetime_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(50),
    event_datetime DATETIME
);

-- Insert sample data
INSERT INTO datetime_data (event_name, event_datetime) VALUES
    ('Event A', '2023-08-15 09:00:00'),
    ('Event B', '2023-08-17 13:30:00'),
    ('Event C', '2023-08-16 10:15:00'),
    ('Event D', '2023-08-15 14:00:00'),
    ('Event E', '2024-07-18 11:45:00');

select * from datetime_data;

-- Example 1: Extract year, month,day from event_date
SELECT event_name, event_datetime, DATE(event_datetime) AS event_date
FROM datetime_data;
SELECT event_name, event_datetime, YEAR(event_datetime) AS event_year
FROM datetime_data;
SELECT event_name, event_datetime, MONTH(event_datetime) AS event_month
FROM datetime_data;
SELECT event_name, event_datetime, DAY(event_datetime) AS event_day
FROM datetime_data;
SELECT event_name, event_datetime, DAYNAME(event_datetime) AS event_day
FROM datetime_data;

-- Example 2: Calculate difference in days between two event dates
SELECT event_name, event_datetime,
       DATEDIFF('2024-07-27', event_datetime) AS days_until_aug_20
FROM datetime_data;

-- Example 3: Add to event_date
SELECT event_name, event_datetime, 
       DATE_ADD(event_datetime, INTERVAL 3 HOUR) AS updated_event_date
FROM datetime_data;

SELECT event_name, event_datetime, 
       DATE_ADD(event_datetime, INTERVAL 10 DAY) AS updated_event_date
FROM datetime_data;

-- Example 4: Format event_date in a different way
SELECT event_name, event_datetime, 
       DATE_FORMAT(event_datetime, '%Y-%m-%d %h:%i %p') AS formatted_event_date
FROM datetime_data;

/*Format String Breakdown
%Y: Four-digit year (e.g., 2023)
%m: Two-digit month (e.g., 07 for July)
%d: Two-digit day of the month (e.g., 24)
%h: Hour in 12-hour format (01 to 12)
%i: Minutes (00 to 59)
%p: AM or PM*/

SELECT event_name, event_datetime, 
       DATE_FORMAT(event_datetime, '%W, %M %d, %Y %r') AS formatted_event_date
FROM datetime_data;
/*Format String Breakdown
%W: Full weekday name (e.g., Monday)
%M: Full month name (e.g., July)
%d: Day of the month, numeric (00 to 31)
%Y: Year as a four-digit number (e.g., 2023)
%r: Time in 12-hour format followed by AM or PM (e.g., 02:30:00 PM)*/


-- Example 5: Find the earliest and latest event dates
SELECT MIN(event_datetime) AS earliest_event_date,
       MAX(event_datetime) AS latest_event_date
FROM datetime_data;

-- Example 6: Extract day of the week from event_date (1 = Sunday, 2 = Monday, ...)
SELECT event_name, event_datetime, DAYOFWEEK(event_datetime) AS day_of_week
FROM datetime_data;

-- Example 7: Calculate the number of months between two dates
SELECT event_name, event_datetime,
       TIMESTAMPDIFF(MONTH, event_datetime, '2023-09-01') AS months_until_sep_1
FROM datetime_data;

-- Example 8: Get the current date and time
SELECT CURDATE() AS todays_date;
SELECT CURRENT_TIMESTAMP();
SELECT NOW();


-- Extras
-- Create the employees table
CREATE TABLE emp (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50)
);

-- Insert sample data
INSERT INTO emp (first_name, last_name, department) VALUES
    ('John', 'Doe', 'HR'),
    ('Jane', 'Smith', 'IT'),
    ('Michael', 'Johnson', 'IT'),
    ('Emily', 'Williams', 'Finance'),
    ('Robert', 'Brown', 'Finance');

select * from emp;

-- Example using DISTINCT to retrieve unique department names
SELECT DISTINCT department
FROM emp;

-- Example using UNION to combine results from two queries
SELECT first_name, last_name
FROM emp
WHERE department = 'HR'
UNION
SELECT first_name, last_name
FROM emp
WHERE department = 'IT';


