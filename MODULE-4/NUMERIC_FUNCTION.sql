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
-- Round salary to the nearest whole number
SELECT ROUND(salary) AS rounded_salary
FROM Employees;

-- Return the absolute value of salary
SELECT ABS(salary) AS absolute_salary
FROM Employees;

-- Return the remainder when 100 is divided by 5
SELECT MOD(100, 5) AS remainder
FROM Employees;

-- Round salary to 3 decimal places
SELECT ROUND(salary, 3) AS rounded_salary
FROM Employees;

-- Round salary up to the next whole number
SELECT CEIL(salary) AS ceiling_salary
FROM Employees;

-- Round salary down to the previous whole number
SELECT FLOOR(salary) AS floor_salary
FROM Employees;

-- Return the square root of salary
SELECT SQRT(salary) AS square_root_salary
FROM Employees;

-- Raise 2 to the power of 5
SELECT POWER(2, 5) AS power_value;

-- Generate a random number between 0 and 1
SELECT RAND() AS random_number;

-- Generate a random number for each employee
SELECT emp_name, RAND() AS income
FROM Employees;




