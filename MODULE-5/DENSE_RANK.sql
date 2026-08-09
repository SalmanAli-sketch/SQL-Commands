-- Select the database
USE mydb;

-- Delete the Employees table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create the Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Department Name
    salary DECIMAL(10,2)             -- Employee Salary
);

-- Insert sample records into the Employees table
INSERT INTO Employees (emp_id, emp_name, department, salary)
VALUES
(1,  'Salman', 'IT',        90000),
(2,  'Ali',    'IT',        70000),
(3,  'Ahmed',  'IT',        70000),   -- Same salary as Ali
(4,  'Ayesha', 'HR',        85000),
(5,  'Rahul',  'HR',        60000),
(6,  'Priya',  'HR',        60000),   -- Same salary as Rahul
(7,  'Rohan',  'Finance',   95000),
(8,  'Neha',   'Finance',   75000),
(9,  'Aman',   'Finance',   75000),   -- Same salary as Neha
(10, 'Karan',  'Sales',     65000);

-- Display all employee records
SELECT * FROM Employees;

-- Display employee name, salary, department, and dense rank
SELECT
    emp_name,                          -- Displays employee name
    salary,                            -- Displays employee salary
    department,                        -- Displays employee department

    -- Assigns a dense rank based on salary
    DENSE_RANK() OVER (
        -- PARTITION BY department      -- (Commented) If enabled, ranking restarts for each department
        ORDER BY salary DESC           -- Highest salary gets Rank 1
    ) AS Rank_No                       -- Name of the rank column

FROM Employees;