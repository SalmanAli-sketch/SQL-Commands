-- ==========================================================
-- DROP & CREATE DATABASE
-- ==========================================================

DROP DATABASE IF EXISTS BankDB;
CREATE DATABASE BankDB;
USE BankDB;

-- ==========================================================
-- ACCOUNTS TABLE
-- Stores customer account information.
-- ==========================================================

DROP TABLE IF EXISTS Accounts;

CREATE TABLE Accounts
(
    Account_ID INT PRIMARY KEY,        -- Unique Account Number
    Customer_Name VARCHAR(50),         -- Customer Name
    Balance DECIMAL(10,2)              -- Current Account Balance
);

-- ==========================================================
-- INSERT SAMPLE DATA
-- ==========================================================

INSERT INTO Accounts
(Account_ID, Customer_Name, Balance)
VALUES
(101, 'Salman', 50000.00),
(102, 'Ali',    30000.00),
(103, 'Ayesha', 45000.00),
(104, 'Rahul',  25000.00),
(105, 'Priya',  60000.00);

-- ==========================================================
-- TRANSACTION EXAMPLE
--
-- Scenario:
-- Salman transfers ₹1000 to Ali.
--
-- Account 101 = Salman
-- Account 102 = Ali
--
-- This example demonstrates:
-- 1. START TRANSACTION
-- 2. SAVEPOINT
-- 3. ROLLBACK TO SAVEPOINT
-- 4. COMMIT
-- ==========================================================

-- ==========================================================
-- STEP 1
-- Start a new transaction.
-- ==========================================================

START TRANSACTION;

-- ==========================================================
-- STEP 2
-- Deduct ₹1000 from Salman's account.
-- ==========================================================

UPDATE Accounts
SET Balance = Balance - 1000
WHERE Account_ID = 101;

-- ==========================================================
-- STEP 3
-- Create a SAVEPOINT.
-- If something goes wrong after this point,
-- we can return here instead of rolling back
-- the entire transaction.
-- ==========================================================

SAVEPOINT Transfer_Point;

-- ==========================================================
-- STEP 4
-- Add ₹1000 to Ali's account.
-- ==========================================================

UPDATE Accounts
SET Balance = Balance + 1000
WHERE Account_ID = 102;

-- ==========================================================
-- STEP 5
-- Suppose another query fails.
-- We don't want to cancel everything.
-- Go back only to the SAVEPOINT.
-- This undoes only the statements executed
-- AFTER the SAVEPOINT.
-- ==========================================================

ROLLBACK TO Transfer_Point;

-- ==========================================================
-- STEP 6
-- Retry the operation with the correct query.
-- ==========================================================

UPDATE Accounts
SET Balance = Balance + 1000
WHERE Account_ID = 102;

-- ==========================================================
-- STEP 7
-- Everything is correct now.
-- Permanently save all changes.
-- ==========================================================

COMMIT;

-- ==========================================================
-- VERIFY RESULT
-- ==========================================================

SELECT * FROM Accounts;