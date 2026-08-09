USE mydb;

-- Delete the table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Department
    salary DECIMAL(10,2)             -- Employee Salary
);

-- Insert sample data
INSERT INTO Employees
(emp_id, emp_name, department, salary)
VALUES
(1, 'Salman', 'IT',        90000),
(2, 'Ali',    'IT',        80000),
(3, 'Ahmed',  'Finance',   75000),
(4, 'Ayesha', 'HR',        70000),
(5, 'Rahul',  'Sales',     65000),
(6, 'Priya',  'HR',        60000),
(7, 'Rohan',  'Finance',   55000),
(8, 'Neha',   'Marketing', 50000);

-- Sort employees by salary in ascending order.
-- FIRST_VALUE() returns the first salary in the sorted window.
-- Since ORDER BY salary ASC is used, the first salary is the LOWEST salary.
-- That lowest salary (50000) is displayed for every row.
SELECT
    emp_name,
    salary,
    FIRST_VALUE(salary) OVER(
        ORDER BY salary ASC
    ) AS first_salary
FROM Employees;