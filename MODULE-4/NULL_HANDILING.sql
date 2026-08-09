/*
=====================================================================
                    IFNULL() vs COALESCE()
=====================================================================

IFNULL()

            manager = Rahul
                  │
                  ▼
           Is manager NULL?
             /          \
           No            Yes
           │              │
           ▼              ▼
 Return "Rahul"   Return "No Manager"


COALESCE()

COALESCE(manager, department, 'Unknown')

          │
          ▼
   Is manager NULL?
      /         \
    No           Yes
    │             │
    ▼             ▼
Return manager  Check department
                     │
                     ▼
           Is department NULL?
              /            \
            No              Yes
            │                │
            ▼                ▼
   Return department   Return "Unknown"


Difference

IFNULL()
--------
Checks only ONE value.

IFNULL(manager, 'No Manager')

manager
   │
NULL?
 │   │
No  Yes
 │    │
 ▼    ▼
manager  'No Manager'


COALESCE()
----------
Checks MULTIPLE values.

COALESCE(manager, department, city, 'Unknown')

manager
   │
NULL?
 │   │
No  Yes
 │    ▼
 ▼ department
      │
    NULL?
    │   │
   No  Yes
   │    ▼
   ▼   city
        │
      NULL?
      │   │
     No  Yes
     │    ▼
     ▼ 'Unknown'


Easy Rule
---------
IFNULL()   -> Checks ONE value. If it is NULL, returns the replacement value.

COALESCE() -> Checks MULTIPLE values from left to right and returns the
              first NON-NULL value.

=====================================================================
*/

USE mydb;

-- Delete the Employees table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Department
    salary DECIMAL(10,2),            -- Salary
    manager VARCHAR(50),             -- Manager Name (can be NULL)
    bonus DECIMAL(10,2)              -- Bonus (can be NULL)
);

-- Insert sample records
INSERT INTO Employees
(emp_id, emp_name, department, salary, manager, bonus)
VALUES
(1, 'Salman', 'IT',        75000.00, 'Rahul', 5000.00),
(2, 'Ali',    'HR',        42000.00, NULL,    3000.00),
(3, 'Ahmed',  'Finance',   68000.00, 'Priya', NULL),
(4, 'Ayesha', 'IT',        35000.00, NULL,    NULL),
(5, 'Rahul',  'Sales',     52000.00, 'Karan', 4000.00),
(6, 'Priya',  'HR',        90000.00, NULL,    8000.00),
(7, 'Rohan',  'Marketing', 47000.00, 'Neha',  NULL),
(8, 'Neha',   'Finance',   61000.00, 'Salman', 6000.00);

-- Display all records
SELECT *
FROM Employees;

-- IFNULL()
-- If manager is NULL, display 'NOT AVAILABLE'.
-- Otherwise, display the actual manager name.
SELECT *,
       IFNULL(manager, 'NOT AVAILABLE') AS manager_name
FROM Employees;

-- COALESCE() with one column
-- Behaves the same as IFNULL() because only one column is checked.
SELECT *,
       COALESCE(manager, 'UNAVAILABLE') AS manager_availability
FROM Employees;

-- COALESCE() with multiple values
-- First checks manager.
-- If manager is NULL, checks department.
-- If both are NULL, returns 'UNKNOWN'.
SELECT emp_name,
       COALESCE(manager, department, 'UNKNOWN') AS details
FROM Employees;