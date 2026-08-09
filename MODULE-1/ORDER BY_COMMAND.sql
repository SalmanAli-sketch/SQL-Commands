USE mydb;

-- Delete the Employees table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create the Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    department VARCHAR(30),          -- Department
    city VARCHAR(30)                 -- City
);

-- Insert sample records
INSERT INTO Employees
(emp_id, emp_name, department, city)
VALUES
(1,  'Salman', 'IT',        'Kanpur'),
(2,  'Ali',    'HR',        'Lucknow'),
(3,  'Ahmed',  'Finance',   'Delhi'),
(4,  'Ayesha', 'IT',        'Mumbai'),
(5,  'Rahul',  'Sales',     'Pune'),
(6,  'Priya',  'HR',        'Bangalore'),
(7,  'Arjun',  'Marketing', 'Chennai'),
(8,  'Neha',   'Finance',   'Hyderabad'),
(9,  'Rohan',  'IT',        'Jaipur'),
(10, 'Sneha',  'Sales',     'Kolkata'),
(11, 'Sagar',  'IT',        'Kanpur'),
(12, 'Sam',    'HR',        'Jaipur'),
(13, 'Sonia',  'Finance',   'Nagpur'),
(14, 'Karan',  'Sales',     'Surat'),
(15, 'Ankit',  'Marketing', 'Kanpur'),
(16, 'Riya',   'HR',        'Nagpur'),
(17, 'Sakshi', 'IT',        'Jaipur'),
(18, 'Ramesh', 'Finance',   'Jodhpur'),
(19, 'Pooja',  'Sales',     'Kanpur'),
(20, 'Aman',   'Marketing', 'Indore');

-- Display all employees
SELECT * FROM Employees;

-- Sort employee names in ascending order (A → Z)
SELECT *
FROM Employees
ORDER BY emp_name ASC;

-- Sort employee names in descending order (Z → A)
SELECT *
FROM Employees
ORDER BY emp_name DESC;

-- Display the first 2 rows
SELECT *
FROM Employees
LIMIT 2;

-- Skip the first 2 rows and display the next 3 rows
SELECT *
FROM Employees
LIMIT 2,3;