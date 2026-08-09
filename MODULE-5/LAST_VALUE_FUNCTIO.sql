USE mydb;

-- Delete the Employees table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Unique Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Employee Department
    salary DECIMAL(10,2)             -- Employee Salary
);

-- Insert sample employee records
INSERT INTO Employees
(emp_id, emp_name, department, salary)
VALUES
(1, 'Salman', 'IT',        90000),   -- Highest salary
(2, 'Ali',    'IT',        80000),
(3, 'Ahmed',  'Finance',   75000),
(4, 'Ayesha', 'HR',        70000),
(5, 'Rahul',  'Sales',     65000),
(6, 'Priya',  'HR',        60000),
(7, 'Rohan',  'Finance',   55000),
(8, 'Neha',   'Marketing', 50000);   -- Lowest salary

-- Display all employee records
SELECT * FROM Employees;
-- Display all records
SELECT emp_name,SALARY, FIRST_VALUE(SALARY) OVER (ORDER BY SALARY ASC) FROM EMPLOYEES;