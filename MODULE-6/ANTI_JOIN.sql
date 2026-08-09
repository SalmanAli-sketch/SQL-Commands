USE mydb;

-- ==========================================================
-- Delete tables if they already exist
-- ==========================================================
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

-- ==========================================================
-- Create Customers Table
-- ==========================================================
CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY,      -- Customer ID
    customer_name VARCHAR(50),        -- Customer Name
    city VARCHAR(30)                  -- Customer City
);

-- ==========================================================
-- Create Orders Table
-- ==========================================================
CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,         -- Order ID
    customer_id INT,                  -- Customer ID
    product_name VARCHAR(50),         -- Product Name
    amount DECIMAL(10,2)              -- Order Amount
);

-- ==========================================================
-- Insert Customers
-- ==========================================================
INSERT INTO Customers
(customer_id, customer_name, city)
VALUES
(1, 'Salman', 'Delhi'),
(2, 'Ali', 'Mumbai'),
(3, 'Ahmed', 'Lucknow'),
(4, 'Priya', 'Pune'),
(5, 'Neha', 'Jaipur');

-- ==========================================================
-- Insert Orders
-- Customer ID 6 does not exist in Customers
-- Customer Neha (ID 5) has no orders
-- ==========================================================
INSERT INTO Orders
(order_id, customer_id, product_name, amount)
VALUES
(101, 1, 'Laptop',   70000),
(102, 2, 'Mobile',   25000),
(103, 2, 'Keyboard',  2000),
(104, 4, 'Monitor',  15000),
(105, 6, 'Mouse',      800);

-- ==========================================================
-- Display Tables
-- ==========================================================
SELECT * FROM Customers;
SELECT * FROM Orders;

-- ==========================================================
-- ANTI LEFT JOIN
-- Return customers who DO NOT have any orders.
--
-- LEFT JOIN keeps all customers.
-- Rows with no matching order have NULL values
-- in the Orders table.
-- ==========================================================
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;

-- ==========================================================
-- ANTI RIGHT JOIN
-- Return orders that DO NOT have a matching customer.
--
-- RIGHT JOIN keeps all orders.
-- Rows with no matching customer have NULL values
-- in the Customers table.
-- ==========================================================
SELECT
    o.order_id,
    o.product_name,
    o.amount,
    o.customer_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;