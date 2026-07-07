drop database class2nd;

create database class2nd;

use class2nd;

-- Create the table
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100),
    balance DECIMAL(10, 2)
);

-- Insert initial data
INSERT INTO accounts (account_id, account_name, balance) 
VALUES (1, 'Alice', 1000.00);
INSERT INTO accounts (account_id, account_name, balance) 
VALUES (2, 'Bob', 1500.00);

select * from accounts;

-- Start the transaction
START TRANSACTION;

-- Deduct from Alice's account
UPDATE accounts 
SET balance = balance - 200 
WHERE account_id = 1;

-- Create a savepoint
SAVEPOINT deduct_done;

-- Add to Bob's account
UPDATE accounts 
SET balance = balance + 200 
WHERE account_id = 2;

-- Check intermediate results
SELECT * FROM accounts;

-- Rollback to savepoint (optional)
ROLLBACK TO deduct_done;

-- Commit the transaction
COMMIT;

-- Check final results
SELECT * FROM accounts;
