create database class2 ;

use class2;

-- Create a students table where each student gets a unique student_id automatically.
CREATE TABLE students (
    student_id INT AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT,
    PRIMARY KEY (student_id)
);

INSERT INTO students (name, age) VALUES ('Alice', 22);
INSERT INTO students (name, age) VALUES ('Bob', 25);

select * from students;

-- specify a custom starting value using the AUTO_INCREMENT attribute.
ALTER TABLE students AUTO_INCREMENT = 100;

INSERT INTO students (name, age) VALUES ('Charlie', 23);
set sql_safe_updates=0;
delete from students where age= 23;
select * from students;

INSERT INTO students (name, age) VALUES ('Shailja', 25);
select * from students;

-- KEY POINTS

-- The AUTO_INCREMENT column must be indexed (usually as a primary key).
-- Only one column per table can have the AUTO_INCREMENT attribute.
-- If you delete the last inserted row, the next value for AUTO_INCREMENT will not change unless explicitly reset.
