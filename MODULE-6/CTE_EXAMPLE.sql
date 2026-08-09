USE mydb;

-- Create a CTE named HighSalary.
-- The CTE stores the result of employees
-- whose salary is greater than 60000.
WITH HighSalary AS
(
    SELECT
        emp_id,
        emp_name,
        department,
        salary
    FROM Employees
    WHERE salary > 60000
)

-- Use the CTE result.
-- Display only employee name and salary.
SELECT
    emp_name,
    salary
FROM HighSalary;