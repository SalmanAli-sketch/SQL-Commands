-- ==========================================================
-- DROP & CREATE DATABASE
-- ==========================================================

DROP DATABASE IF EXISTS BankDB;
CREATE DATABASE BankDB;
USE BankDB;

-- ==========================================================
-- CREATE ACCOUNTS TABLE
-- Stores customer account information
-- ==========================================================

DROP TABLE IF EXISTS Accounts;

CREATE TABLE Accounts
(
    Account_ID INT PRIMARY KEY,      -- Unique Account Number
    Customer_Name VARCHAR(50),       -- Customer Name
    Balance DECIMAL(10,2)            -- Current Account Balance
);

-- ==========================================================
-- INSERT SAMPLE DATA
-- ==========================================================

INSERT INTO Accounts (Account_ID, Customer_Name, Balance)
VALUES
(101, 'Salman', 50000.00),
(102, 'Ali',    30000.00),
(103, 'Ayesha', 45000.00),
(104, 'Rahul',  25000.00),
(105, 'Priya',  60000.00);

-- ==========================================================
-- TRANSACTION EXAMPLE USING SAVEPOINT
-- ==========================================================

START TRANSACTION;

-- Step 1: Increase balance of Account 101
UPDATE Accounts
SET Balance = Balance + 1222
WHERE Account_ID = 101;

-- Create first savepoint
SAVEPOINT done;

-- Step 2: Increase balance of Account 102
UPDATE Accounts
SET Balance = Balance + 1222
WHERE Account_ID = 102;

-- Undo only Step 2
ROLLBACK TO done;

-- Create second savepoint
SAVEPOINT done2;

-- Step 3: Try updating a non-existing account
UPDATE Accounts
SET Balance = Balance + 1222
WHERE Account_ID = 12;

-- Undo Step 3 (if needed)
ROLLBACK TO done2;

-- Save the remaining changes permanently
COMMIT;

-- ==========================================================
-- VERIFY FINAL DATA
-- ==========================================================

SELECT * FROM Accounts;