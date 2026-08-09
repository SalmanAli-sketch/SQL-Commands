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

-- Disable safe update mode (if needed)
SET SQL_SAFE_UPDATES = 0;

-- Update the student's name
UPDATE Students
SET Name = 'Mike'
WHERE Name = 'Salman';

-- Display the updated records
SELECT * FROM Students;