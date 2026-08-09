-- Select the database
USE MYDB;

-- Drop the table if it already exists
DROP TABLE IF EXISTS Students;

-- Create the Students table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY, -- Auto-increment primary key
    Name VARCHAR(50),                         -- Student name
    Age INT,                                  -- Student age
    City VARCHAR(50)                          -- Student city
);

-- Insert student records
INSERT INTO Students (Name, Age, City)
VALUES
('Salman', 20, 'Kanpur'),
('Ali', 21, 'Lucknow'),
('Ahmed', 22, 'Delhi');

-- Display all records
SELECT * FROM Students;

-- Remove all records from the table
-- TRUNCATE TABLE Students;

-- Verify that the table is empty
SELECT * FROM Students;