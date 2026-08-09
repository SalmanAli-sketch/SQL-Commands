USE mydb;

-- Delete the Employees table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create the Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Unique Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Employee Department
    salary DECIMAL(10,2),            -- Employee Salary
    experience INT                   -- Years of Experience
);

-- Insert sample employee records
INSERT INTO Employees
(emp_id, emp_name, department, salary, experience)
VALUES
(1, 'Salman', 'IT',        75000.00, 5),
(2, 'Ali',    'HR',        42000.00, 2),
(3, 'Ahmed',  'Finance',   68000.00, 6),
(4, 'Ayesha', 'IT',        35000.00, 7),
(5, 'Rahul',  'Sales',     52000.00, 3),
(6, 'Priya',  'HR',        90000.00, 8),
(7, 'Rohan',  'Marketing', 47000.00, 2),
(8, 'Neha',   'Finance',   61000.00, 4);

--------------------------------------------------------------------
-- Simple CASE Statement
-- Categorize employees based only on experience
--------------------------------------------------------------------

SELECT emp_name,
       experience,
       CASE
           WHEN experience > 1 THEN 'MID-SENIOR'   -- More than 1 year
           ELSE 'JUNIOR'                           -- 1 year or less
       END AS level
FROM Employees;

--------------------------------------------------------------------
-- Multiple WHEN Conditions
-- Classify employees into different levels
--------------------------------------------------------------------

SELECT emp_name,
       experience,
       CASE
           WHEN experience > 5 THEN 'EXPERT'              -- More than 5 years
           WHEN experience > 4 THEN 'SENIOR'              -- More than 4 years
           WHEN experience > 3 THEN 'MID-SENIOR'          -- More than 3 years
           WHEN experience > 2 THEN 'MID-JUNIOR'          -- More than 2 years
           WHEN experience > 1 THEN 'ASSISTANT-JUNIOR'    -- More than 1 year
           ELSE 'JUNIOR'                                 -- 1 year or less
       END AS level
FROM Employees;

--------------------------------------------------------------------
-- Nested CASE Statement
-- Classify employees using both Experience and Salary
--------------------------------------------------------------------

SELECT emp_name,
       salary,
       experience,
       CASE

           -- Check whether the employee has experience
           WHEN experience > 0 THEN

               CASE

                   -- Highest-paid employee with more than 5 years of experience
                   WHEN experience > 5
                        AND salary = (SELECT MAX(salary) FROM Employees)
                        THEN 'EXPERT WITH HIGH PACKAGE'

                   -- Experience > 4 and salary between 60,000 and 80,000
                   WHEN experience > 4
                        AND salary BETWEEN 60000 AND 80000
                        THEN 'SENIOR'

                   -- Experience > 3 and salary between 50,000 and 69,999
                   WHEN experience > 3
                        AND salary BETWEEN 50000 AND 69999
                        THEN 'MID-SENIOR'

                   -- Experience > 2 and salary between 40,000 and 59,999
                   WHEN experience > 2
                        AND salary BETWEEN 40000 AND 59999
                        THEN 'MID-JUNIOR'

                   -- Experience > 1 and salary between 30,000 and 49,999
                   WHEN experience > 1
                        AND salary BETWEEN 30000 AND 49999
                        THEN 'ASSISTANT-JUNIOR'

                   -- If none of the above conditions match
                   ELSE 'JUNIOR'

               END

           -- Employees with no experience
           ELSE 'FRESHER'

       END AS level
FROM Employees;