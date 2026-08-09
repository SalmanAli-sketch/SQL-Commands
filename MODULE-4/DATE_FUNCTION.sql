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
(10, 'Sneha', 'Sales', 'Kolkata', 22, 45000.00, '2024-01-01');

-- Display the current date
SELECT CURDATE() AS current_date;

-- Display the current time
SELECT CURTIME() AS current_time;

-- Display the current date and time
SELECT NOW() AS current_datetime;

-- Extract the year from the current date
SELECT YEAR(NOW()) AS current_year;

-- Extract the month number from the current date
SELECT MONTH(NOW()) AS current_month;

-- Extract the day of the month
SELECT DAY(NOW()) AS current_day;

-- Display the current day name
SELECT DAYNAME(NOW()) AS day_name;

-- Display the current month name
SELECT MONTHNAME(NOW()) AS month_name;

-- Calculate the difference between two dates (in days)
SELECT DATEDIFF('2026-08-10', '2026-08-01') AS days_difference;

-- Add 10 days to the current date
SELECT DATE_ADD(CURDATE(), INTERVAL 10 DAY) AS date_after_10_days;

-- Subtract 5 days from the current date
SELECT DATE_SUB(CURDATE(), INTERVAL 5 DAY) AS date_before_5_days;