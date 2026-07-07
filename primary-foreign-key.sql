create database class2 ;
use class2;

/*Example 1: Student and Courses Relationship

students Table: Each student has a unique student_id (Primary Key).
enrollments Table: Tracks which courses each student has enrolled in. It uses student_id as a Foreign Key to reference the students table.
*/

-- Students Table
CREATE TABLE students (
    student_id INT AUTO_INCREMENT,
    student_name VARCHAR(50),
    age INT,
    PRIMARY KEY (student_id)
);

-- Enrollments Table
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT,
    student_id INT,
    course_name VARCHAR(50),
    PRIMARY KEY (enrollment_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);
INSERT INTO students (student_name, age) VALUES 
('Alice', 22),
('Bob', 24),
('Charlie', 23),
('Diana', 21);

INSERT INTO enrollments (student_id, course_name) VALUES 
(1, 'Mathematics'),
(1, 'Physics'),
(2, 'Chemistry'),
(3, 'Biology'),
(3, 'Mathematics'),
(4, 'Physics');

select * from students;
select * from enrollments;

/*Testing Referential Integrity
Valid Insert:
*/
INSERT INTO enrollments (student_id, course_name) 
VALUES (2, 'English');

-- Invalid Insert:
INSERT INTO enrollments (student_id, course_name) VALUES (10, 'History');

/*
Example 2: Orders and Customers Relationship
Scenario:
customers Table: Each customer has a unique customer_id (Primary Key).
orders Table: Tracks orders placed by customers. It uses customer_id as a Foreign Key.
*/
-- Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT,
    customer_name VARCHAR(50),
    PRIMARY KEY (customer_id)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT,
    customer_id INT,
    order_amount DECIMAL(10, 2),
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) 
    ON DELETE CASCADE
);

INSERT INTO customers (customer_name) VALUES 
('John Doe'),
('Jane Smith'),
('Alice Brown'),
('Bob White');
select * from customers;

INSERT INTO orders (customer_id, order_amount) VALUES 
(1, 150.00),
(1, 200.50),
(2, 300.00),
(3, 120.75),
(4, 500.00);
select * from orders;

/*
Relationship:customer_id in orders is a Foreign Key referencing customer_id in the customers table.
Example:
John Doe (customer_id = 1) has two orders: $150.00 and $200.50.
Bob White (customer_id = 4) has one order: $500.00.
*/

-- testing referential integrity

-- valid inserts
INSERT INTO orders (customer_id, order_amount) VALUES (3, 250.00);
select * from orders;

-- invalid inserts
INSERT INTO orders (customer_id, order_amount) VALUES (10, 100.00);
select * from orders;

-- cascading deletes(if enabled):ON DELETE CASCADE
DELETE FROM customers WHERE customer_id = 1;
-- All related orders for customer_id = 1 will also be deleted.
select * from customers;
select * from orders;