-- ==========================================================
-- DROP & CREATE DATABASE
-- ==========================================================

DROP DATABASE IF EXISTS CompanyDB;
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- ==========================================================
-- EMPLOYEES TABLE
--
-- Emp_ID is NOT a Primary Key initially.
-- This allows us to add the Primary Key later
-- using ALTER TABLE to demonstrate the concept.
-- ==========================================================

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees
(
    Emp_ID INT,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2)
);

-- ==========================================================
-- INSERT SAMPLE DATA
--
-- Notice:
-- Emp_ID values are inserted in random order.
-- ==========================================================

INSERT INTO Employees
(Emp_ID, Emp_Name, Department, Salary)
VALUES
(105, 'Priya',  'HR',        55000),
(101, 'Salman', 'IT',        90000),
(104, 'Rahul',  'Sales',     60000),
(102, 'Ali',    'Developer', 75000),
(103, 'Ayesha', 'Accounts',  65000);

-- ==========================================================
-- DISPLAY DATA
--
-- At this stage there is NO PRIMARY KEY.
-- Data is displayed in the order it was inserted.
-- ==========================================================

SELECT * FROM Employees;

-- ==========================================================
-- ADD PRIMARY KEY
--
-- ALTER TABLE
--     Modifies the structure of an existing table.
--
-- MODIFY
--     Changes the definition of an existing column.
--
-- PRIMARY KEY
--     Makes Emp_ID the Primary Key.
--
-- In database systems that support clustered indexes this way,
-- the Primary Key becomes the clustered index.
-- ==========================================================

ALTER TABLE Employees
MODIFY Emp_ID INT PRIMARY KEY;

-- ==========================================================
-- DISPLAY DATA AGAIN
--
-- Verify the table after adding the Primary Key.
-- ==========================================================

SELECT * FROM Employees;