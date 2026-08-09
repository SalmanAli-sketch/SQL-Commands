USE mydb;

-- ==========================================
-- Delete tables if they already exist
-- ==========================================
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

-- ==========================================
-- Create Customers Table
-- ==========================================
CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY,      -- Unique Customer ID
    customer_name VARCHAR(50),        -- Customer Name
    city VARCHAR(30)                  -- Customer City
);

-- ==========================================
-- Create Orders Table
-- ==========================================
CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,         -- Unique Order ID
    customer_id INT,                  -- Customer ID (Used to match Customers table)
    product_name VARCHAR(50),         -- Product Name
    amount DECIMAL(10,2)              -- Product Amount
);

-- ==========================================
-- Insert Customer Records
-- ==========================================
INSERT INTO Customers
(customer_id, customer_name, city)
VALUES
(1, 'Salman', 'Delhi'),
(2, 'Ali', 'Mumbai'),
(3, 'Ahmed', 'Lucknow'),
(4, 'Priya', 'Pune'),
(5, 'Neha', 'Jaipur');

-- ==========================================
-- Insert Order Records
-- ==========================================
INSERT INTO Orders
(order_id, customer_id, product_name, amount)
VALUES
(101, 1, 'Laptop',   70000),
(102, 2, 'Mobile',   25000),
(103, 2, 'Keyboard',  2000),
(104, 4, 'Monitor',  15000),
(105, 6, 'Mouse',      800);   -- Customer ID 6 does not exist

-- ==========================================
-- Display Customers Table
-- ==========================================
SELECT * FROM Customers;

-- ==========================================
-- Display Orders Table
-- ==========================================
SELECT * FROM Orders;

-- ===========================================================
-- INNER JOIN
-- Returns only matching records from both tables.
-- Customers without orders are excluded.
-- Orders without customers are excluded.
-- ===========================================================
SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers AS c
INNER JOIN Orders AS o
ON c.customer_id = o.customer_id;

-- ===========================================================
-- LEFT JOIN
-- Returns ALL customers.
-- If a customer has no order,
-- product_name and amount become NULL.
-- ===========================================================
SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.customer_id = o.customer_id;

-- ===========================================================
-- RIGHT JOIN
-- Returns ALL orders.
-- If an order has no matching customer,
-- customer_name becomes NULL.
-- ===========================================================
SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers AS c
RIGHT JOIN Orders AS o
ON c.customer_id = o.customer_id;

-- ===========================================================
-- FULL OUTER JOIN (MySQL)
-- MySQL does NOT support FULL OUTER JOIN directly.
-- It is achieved by combining:
-- 1. LEFT JOIN
-- 2. RIGHT JOIN
-- using UNION.
-- This returns:
-- • All matching rows
-- • Customers without orders
-- • Orders without customers
-- ===========================================================
SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers AS c
LEFT JOIN Orders AS o
ON c.customer_id = o.customer_id

UNION

SELECT
    c.customer_name,
    o.product_name,
    o.amount
FROM Customers AS c
RIGHT JOIN Orders AS o
ON c.customer_id = o.customer_id;

