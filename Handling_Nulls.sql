drop database if exists mysql_demo;

create database mysql_demo;

use mysql_demo;

-- Create the table with NULL and NOT NULL constraints
CREATE TABLE cust (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE
);

-- Insert data with NULL and NOT NULL values
INSERT INTO cust (first_name, last_name, email, phone) VALUES
    ('John', 'Doe', 'john@example.com', '123-456-7890'),
    ('Jane', 'Smith', NULL, '987-654-3210'),
    ('Michael', 'Johnson', 'michael@example.com', NULL),
    ('Emily', NULL, 'emily@example.com', '555-123-4567'),
    ('Robert', 'Williams', 'robert@example.com', '111-222-3333'),
    ('Shailja', NULL, 'shailja@example.com', '110-202-3003');

Select * from cust;

-- Query for records with NULL values
-- Find customers with no last name
SELECT * FROM cust WHERE last_name IS NULL;

-- Query for records with NOT NULL values
-- Find customers with email addresses
SELECT * FROM cust WHERE email IS NOT NULL;

-- Query for records with NOT NULL values
-- Find customers with phone numbers
SELECT * FROM cust WHERE phone IS NOT NULL;


-- Handling Null Values in Queries

-- Using COALESCE: Returns the first non-null value.
SELECT COALESCE(last_name, 'default_value') FROM cust;

-- Using IFNULL (MySQL) or ISNULL (SQL Server):
SELECT IFNULL(last_name, 'default_value') FROM cust;

-- UPDATE to Replace Nulls:

SET SQL_SAFE_UPDATES=0;

UPDATE cust
SET last_name = 'default_value'
WHERE last_name IS NULL;

-- to avoid nulls we can put constraints like not null or default values
