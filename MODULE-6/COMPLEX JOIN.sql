USE mydb;

-- ==========================================================
-- Delete tables if they already exist
-- ==========================================================
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Customers;

-- ==========================================================
-- Create Employees Table
-- Used for SELF JOIN
-- ==========================================================
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,          -- Employee ID
    emp_name VARCHAR(50),            -- Employee Name
    manager_id INT                   -- Manager ID (References another employee)
);

-- ==========================================================
-- Create Customers Table
-- ==========================================================
CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY,     -- Customer ID
    customer_name VARCHAR(50),       -- Customer Name
    city VARCHAR(30)                 -- Customer City
);

-- ==========================================================
-- Create Orders Table
-- ==========================================================
CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,        -- Order ID
    customer_id INT,                 -- Customer ID
    product_name VARCHAR(50),        -- Product Name
    amount DECIMAL(10,2)             -- Order Amount
);

-- ==========================================================
-- Insert Employees
-- ==========================================================
INSERT INTO Employees
VALUES
(1,'CEO',NULL),
(2,'Manager A',1),
(3,'Manager B',1),
(4,'Developer A',2),
(5,'Developer B',2),
(6,'Tester',3);

-- ==========================================================
-- Insert Customers
-- ==========================================================
INSERT INTO Customers
VALUES
(101,'Salman','Delhi'),
(102,'Ali','Mumbai'),
(103,'Ahmed','Lucknow'),
(104,'Priya','Pune');

-- ==========================================================
-- Insert Orders
-- ==========================================================
INSERT INTO Orders
VALUES
(1001,101,'Laptop',70000),
(1002,101,'Mouse',1500),
(1003,102,'Keyboard',2500),
(1004,104,'Monitor',18000);

-- ==========================================================
-- Display Tables
-- ==========================================================
SELECT * FROM Employees;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- ==========================================================
-- 1. SELF JOIN
-- Join the Employees table with itself.
-- Used when a table has a relationship with itself.
--
-- Employee.manager_id = Manager.emp_id
-- ==========================================================
SELECT
    e.emp_name AS Employee,
    m.emp_name AS Manager
FROM Employees e
LEFT JOIN Employees m
ON e.manager_id = m.emp_id;

-- ==========================================================
-- 2. MULTI TABLE JOIN
-- Join three tables together.
--
-- Customers
--        │
--        ▼
--      Orders
--
-- Display:
-- Customer Name
-- Product Name
-- Amount
-- ==========================================================
SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- ==========================================================
-- 3. COMPLEX JOIN
--
-- Join multiple tables and apply conditions.
--
-- Show only orders whose amount is greater than 5000.
-- ==========================================================
SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.amount > 5000
ORDER BY o.amount DESC;

-- ==========================================================
-- 4. COMPLEX MULTI-TABLE JOIN
--
-- Combine Customers and Orders.
-- Calculate GST (18%) and Final Amount.
-- ==========================================================
SELECT
    c.customer_name,
    c.city,
    o.product_name,
    o.amount,
    o.amount * 0.18 AS GST,
    o.amount + (o.amount * 0.18) AS Final_Amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
ORDER BY Final_Amount DESC;