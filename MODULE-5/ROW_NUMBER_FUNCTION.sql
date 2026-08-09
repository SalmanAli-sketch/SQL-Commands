USE mydb;

-- Delete the table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,      -- Unique Employee ID
    name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),      -- Department Name
    salary DECIMAL(10,2)         -- Employee Salary
);

-- Insert sample data
INSERT INTO Employees
(emp_id, name, department, salary)
VALUES
(1,  'Salman', 'IT',        90000),
(2,  'Ali',    'IT',        70000),
(3,  'Ahmed',  'IT',        70000),
(4,  'Ayesha', 'HR',        85000),
(5,  'Rahul',  'HR',        60000),
(6,  'Priya',  'HR',        60000),
(7,  'Rohan',  'Finance',   95000),
(8,  'Neha',   'Finance',   75000),
(9,  'Aman',   'Finance',   75000),
(10, 'Karan',  'Sales',     65000);

-- Assign a unique serial number to every employee.
-- Employees are sorted alphabetically by name.
SELECT
    name,
    department,
    ROW_NUMBER() OVER(
        ORDER BY name ASC
    ) AS serial_number
FROM Employees;

-- Assign a unique serial number to every employee.
-- Employees are sorted by department.
-- Numbering DOES NOT restart for each department.
SELECT
    name,
    department,
    ROW_NUMBER() OVER(
        ORDER BY department ASC
    ) AS serial_department
FROM Employees;

-- Divide employees into separate department partitions.
-- Inside each department, sort employees alphabetically.
-- Row numbering restarts from 1 for every department.
SELECT
    name,
    department,
    ROW_NUMBER() OVER(
        PARTITION BY department
        ORDER BY name ASC
    ) AS serial_department
FROM Employees;

/*1) ORDER BY name
----------------
Sort by Name
→ Give one continuous numbering.

2) ORDER BY department
----------------------
Sort by Department
→ Give one continuous numbering.
→ Does NOT restart for each department.

3) PARTITION BY department + ORDER BY name
------------------------------------------
Split by Department
→ Sort by Name inside each department
→ Restart numbering from 1 in every department.*/