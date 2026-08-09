USE mydb;

-- Delete the Employees table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Unique Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Employee Department
    salary DECIMAL(10,2),            -- Employee Salary
    experience INT                   -- Employee Experience (Years)
);

-- Insert sample employee records
INSERT INTO Employees
(emp_id, emp_name, department, salary, experience)
VALUES
(1, 'Salman', 'IT',        90000, 6),
(2, 'Ali',    'IT',        70000, 4),
(3, 'Ahmed',  'Finance',   85000, 7),
(4, 'Ayesha', 'HR',        60000, 3),
(5, 'Rahul',  'Sales',     55000, 2),
(6, 'Priya',  'HR',        95000, 8),
(7, 'Rohan',  'Marketing', 50000, 1),   -- Corrected employee name
(8, 'Neha',   'Finance',   75000, 5);

-- Display all employee records
SELECT * FROM Employees;

-- Create a view that contains only employee names.
CREATE VIEW Names AS
SELECT
    emp_name
FROM Employees;

-- Display all records from the Names view.
SELECT *
FROM Names;

-- Create a view that contains employee name,
-- salary and department.
CREATE VIEW Employee_Record AS
SELECT
    emp_name,
    salary,
    department
FROM Employees;

-- Display all records from the Employee_Record view.
SELECT *
FROM Employee_Record;

-- Update the department through the view.
-- Since the view is based on a single table,
-- the update also changes the Employees table.
UPDATE Employee_Record
SET department = 'IT & TECH'
WHERE department = 'IT';

-- Verify that the Employees table has also been updated.
SELECT *
FROM Employees;

-- Delete the view when it is no longer needed.
DROP VIEW Employee_Record;

-- Delete the Names view.
DROP VIEW Names;