-- Create a Recursive CTE named EmployeeTree.
-- It is used to retrieve employees level by level,
-- starting from the CEO and then all subordinates.
WITH RECURSIVE EmployeeTree AS
(
    -- Anchor Query
    -- Start with the top-level employee.
    -- manager_id IS NULL means this employee has no manager (CEO).
    SELECT
        emp_id,
        emp_name,
        manager_id
    FROM Employees
    WHERE manager_id IS NULL

    UNION ALL

    -- Recursive Query
    -- Find employees whose manager exists
    -- in the EmployeeTree result.
    SELECT
        e.emp_id,
        e.emp_name,
        e.manager_id
    FROM Employees e
    JOIN EmployeeTree et
        ON e.manager_id = et.emp_id
        -- Employee's manager_id matches
        -- an employee already found in EmployeeTree.
)

-- Display the complete employee hierarchy.
SELECT *
FROM EmployeeTree;