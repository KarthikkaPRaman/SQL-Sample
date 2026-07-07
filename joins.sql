drop database if exists sql_class_3;

create database sql_class_3;

use sql_class_3;

CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    DepartmentID INT
);

INSERT INTO Employees (EmployeeID, EmployeeName, DepartmentID) VALUES
(1, 'Alice', 10),
(2, 'Bob', 20),
(3, 'Charlie', 30),
(4, 'David', 10),
(5, 'Eve', 20),
(6, 'Frank', 30),
(7, 'Grace', 40),
(8, 'Heidi', 40),
(9, 'Ivan', 50),
(10, 'Judy', NULL);

select * from Employees;

CREATE TABLE Departments (
    DepartmentID INT,
    DepartmentName VARCHAR(50)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(10, 'HR'),
(20, 'Engineering'),
(30, 'Finance'),
(40, 'Marketing'),
(50, 'Sales'),
(60, 'Operations');

select * from Departments;

-- inner join: An INNER JOIN returns rows when there is a match in both tables.
SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;


-- LEFT JOIN: A LEFT JOIN returns all rows from the left table and the matched rows from the right table. If no match, NULL values are returned.
SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID;


-- RIGHT JOIN: A RIGHT JOIN returns all rows from the right table and the matched rows from the left table. If no match, NULL values are returned.
SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d ON e.DepartmentID = d.DepartmentID;


-- FULL OUTER JOIN: A FULL OUTER JOIN returns all rows when there is a match in one of the tables. If no match, NULL values are returned for missing matches on either side.

SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
UNION
SELECT e.EmployeeID, e.EmployeeName, d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d ON e.DepartmentID = d.DepartmentID;


-- SELF JOIN: A SELF JOIN is a regular join, but the table is joined with itself. This is often used to compare rows within the same table.
CREATE TABLE Employee_table (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    ManagerID INT
);

INSERT INTO Employee_table (EmployeeID, EmployeeName, ManagerID) VALUES
(1, 'Alice', NULL),
(2, 'Bob', 1),
(3, 'Charlie', 1),
(4, 'David', 2),
(5, 'Eve', 2),
(6, 'Frank', 3);

select * from Employee_table;

SELECT e1.EmployeeID AS EmployeeID, e1.EmployeeName AS EmployeeName, e2.EmployeeID AS ManagerID, e2.EmployeeName AS ManagerName
FROM Employee_table e1
LEFT JOIN Employees e2 ON e1.ManagerID = e2.EmployeeID;


/* Cross Join:
A cross join (also known as a Cartesian join) combines all rows from one table with all rows from another table, resulting in a Cartesian product of the two tables.
Cross joins are rarely used in practice, but they can be useful in some specific scenarios like  You want to create a product catalog that includes all possible combinations of colors and sizes for your products.
*/
CREATE TABLE colors (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(255)
);

CREATE TABLE sizes (
    size_id INT PRIMARY KEY,
    size_name VARCHAR(255)
);

INSERT INTO colors (color_id, color_name)
VALUES (1, 'Red'), (2, 'Blue');

INSERT INTO sizes (size_id, size_name)
VALUES (1, 'Small'), (2, 'Large');

select * from colors;
select * from sizes;

SELECT c.color_name, s.size_name
FROM colors c
CROSS JOIN sizes s;

-- Null safe join

create table A( id int);

insert into A (id) Values(1),(1),(2),(NULL);

create table B(id int);

insert into B(id) Values(1),(2),(2),(NULL);

select * from A;
select * from B;

-- inner join
SELECT A.id, B.id
FROM A
INNER JOIN B ON A.id = B.id;

-- left join
SELECT A.id, B.id
FROM A
LEFT JOIN B ON A.id = B.id;

-- right join
SELECT A.id, B.id
FROM A
RIGHT JOIN B ON A.id = B.id;

-- full join
SELECT A.id, B.id
FROM A
LEFT JOIN B ON A.id = B.id
UNION
SELECT A.id, B.id
FROM A
RIGHT JOIN B ON A.id = B.id;



