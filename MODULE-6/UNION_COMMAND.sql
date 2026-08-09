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
    customer_id INT,                  -- Customer ID
    product_name VARCHAR(50),         -- Product Name
    amount DECIMAL(10,2)              -- Order Amount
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
(105, 6, 'Mouse',      800);     -- Customer ID 6 does not exist

-- ==========================================
-- Display Customers Table
-- ==========================================
SELECT * FROM Customers;

-- ==========================================
-- Display Orders Table
-- ==========================================
SELECT * FROM Orders;

-- ===========================================================
-- UNION
-- Combines the results of two SELECT statements.
-- Duplicate rows are removed automatically.
--
-- Rules:
-- 1. Both SELECT statements must return
--    the same number of columns.
-- 2. Corresponding columns must have
--    compatible data types.
-- ===========================================================
SELECT
    customer_name AS Name
FROM Customers

UNION

SELECT
    product_name
FROM Orders;

-- ===========================================================
-- UNION ALL
-- Combines the results of two SELECT statements.
-- Duplicate rows are NOT removed.
--
-- Faster than UNION because SQL does not
-- spend time removing duplicate records.
-- ===========================================================
SELECT
    customer_name AS Name
FROM Customers

UNION ALL

SELECT
    product_name
FROM Orders;