USE mydb;

-- Delete the table if it already exists
DROP TABLE IF EXISTS Monthly_Sales;

-- Create Monthly_Sales table
CREATE TABLE Monthly_Sales
(
    month_id INT PRIMARY KEY,      -- Month Number
    month_name VARCHAR(20),        -- Month Name
    sales INT                      -- Monthly Sales
);

-- Insert sample data
INSERT INTO Monthly_Sales
(month_id, month_name, sales)
VALUES
(1, 'January',   50000),
(2, 'February',  55000),
(3, 'March',     52000),
(4, 'April',     60000),
(5, 'May',       58000),
(6, 'June',      65000);

-- Display each month's sales
-- LAG(sales) returns the sales from the previous row
-- ORDER BY month_id ensures months are processed in chronological order
SELECT
    month_name,
    sales,
    LAG(sales) OVER(
        ORDER BY month_id
    ) AS previous_month_sales
FROM Monthly_Sales;