USE mydb;

-- Delete the table if it already exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    age INT,
    salary DECIMAL(10,2),
    joining_date DATE
);

-- Insert sample data
INSERT INTO Employees
(emp_id, emp_name, department, city, age, salary, joining_date)
VALUES
(1, 'Salman ALI', 'IT', 'Kanpur', 22, 50000.00, '2023-01-15'),
(2, 'Ali', 'HR', 'Lucknow', 25, 42000.00, '2022-03-10'),
(3, 'Ahmed', 'Finance', 'Delhi', 28, 60000.00, '2021-07-20'),
(4, 'Ayesha', 'IT', 'Mumbai', 24, 55000.00, '2023-06-05'),
(5, 'Rahul', 'Sales', 'Pune', 27, 47000.00, '2020-09-12'),
(6, 'Priya', 'HR', 'Bangalore', 23, 43000.00, '2024-02-18'),
(7, 'Arjun', 'Marketing', 'Chennai', 29, 52000.00, '2019-11-25'),
(8, 'Neha', 'Finance', 'Hyderabad', 26, 61000.00, '2022-05-30'),
(9, 'Rohan', 'IT', 'Jaipur', 24, 49000.00, '2023-08-14'),
(10, 'Sneha', 'Sales', 'Kolkata', 22, 45000.00, '2024-01-01'),
(11, 'Sagar', 'IT', 'Kanpur', 30, 70000.00, '2018-12-12'),
(12, 'Sam', 'HR', 'Jaipur', 27, 46000.00, '2021-04-08'),
(13, 'Sonia', 'Finance', 'Nagpur', 25, 62000.00, '2020-10-19'),
(14, 'Karan', 'Sales', 'Surat', 31, 51000.00, '2019-03-15'),
(15, 'Ankit', 'Marketing', 'Kanpur', 23, 44000.00, '2024-05-22'),
(16, 'Riya', 'HR', 'Nagpur', 24, 42500.00, '2023-09-09'),
(17, 'Sakshi', 'IT', 'Jaipur', 26, 58000.00, '2022-12-01'),
(18, 'Ramesh', 'Finance', 'Jodhpur', 29, 65000.00, '2021-01-11'),
(19, 'Pooja', 'Sales', 'Kanpur', 22, 45500.00, '2024-04-17'),
(20, 'Aman', 'Marketing', 'Indore', 28, 54000.00, '2020-08-28');

-- Convert employee names to uppercase
SELECT UPPER(emp_name) AS name
FROM Employees;

-- Convert employee names to lowercase
SELECT LOWER(emp_name) AS name_lower
FROM Employees;

-- Display the length of each employee name
SELECT LENGTH(emp_name) AS total_length
FROM Employees;

-- Convert first letter to uppercase and remaining letters to lowercase
SELECT CONCAT(
    UPPER(LEFT(emp_name, 1)),
    LOWER(SUBSTRING(emp_name, 2))
) AS formatted_name
FROM Employees;

-- Concatenate employee name and department
SELECT CONCAT(emp_name, ' ', department) AS employee_info
FROM Employees;

-- Extract the first 5 characters of the employee name
SELECT SUBSTRING(emp_name, 1, 5) AS first_five_characters
FROM Employees;

-- Remove leading and trailing spaces from employee names
SELECT TRIM(emp_name) AS full_name
FROM Employees;

-- Display the first 3 characters of 'Salman'
SELECT LEFT('Salman', 3) AS left_three;

-- Display the last 3 characters of 'Salman'
SELECT RIGHT('Salman', 3) AS right_three;

-- Replace 'H' with 'Y' in the string 'Hello'
SELECT REPLACE('Hello', 'H', 'Y') AS replaced_text;

-- Find the position of 'man' in the string 'Salman'
SELECT LOCATE('man', 'Salman') AS position;