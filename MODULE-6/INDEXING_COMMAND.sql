-- ===========================================
-- Clustered Index & Non-Clustered Index Example
-- MySQL (InnoDB)
-- ===========================================

-- Create Database
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- Delete table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees Table
CREATE TABLE Employees
(
    Emp_ID INT PRIMARY KEY,          -- Clustered Index (Automatically Created)
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2)
);

-- Insert Sample Data
INSERT INTO Employees
VALUES
(101, 'Salman', 'IT', 50000),
(102, 'Ali', 'HR', 45000),
(103, 'Aman', 'Finance', 60000),
(104, 'Ravi', 'IT', 55000),
(105, 'John', 'Sales', 40000);

-- ==================================================
-- Clustered Index Example
-- ==================================================
-- PRIMARY KEY automatically creates a Clustered Index.
-- The table data is physically stored in Emp_ID order.

SELECT *
FROM Employees
WHERE Emp_ID = 103;

-- ==================================================
-- Non-Clustered Index Example
-- ==================================================
-- Create an index on Employee Name.
-- The table order does NOT change.
-- Only a separate index is created.

CREATE INDEX idx_EmpName
ON Employees(Emp_Name);

-- Search using the Non-Clustered Index

SELECT *
FROM Employees
WHERE Emp_Name = 'Salman';

-- ==================================================
-- View All Records
-- ==================================================

SELECT * FROM Employees;

-- ==================================================
-- Remove the Non-Clustered Index (Optional)
-- ==================================================

DROP INDEX idx_EmpName ON Employees;