-- UPDATE

create database class2 ;
use class2;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    PRIMARY KEY (customer_id)
);

INSERT INTO customers (customer_name,city) VALUES 
('John Doe','New York'),
('Jane Smith','Los Angeles'),
('Alice Brown','Chicago');

select * from customers;

UPDATE customers
SET customer_name = 'Johnathan Doe'
WHERE customer_id = 1;

select * from customers;

set sql_safe_updates=0;

UPDATE customers
SET city = 'San Francisco'
WHERE city IN ('New York', 'Los Angeles');

select * from customers;

UPDATE customers
SET customer_name = 'Alice Johnson', city = 'Seattle'
WHERE customer_id = 3;

select * from customers;


