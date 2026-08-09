-- Select the database
USE JDBC;

-- Create the first table with AUTO_INCREMENT
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY, -- Auto-generated ID
    Name VARCHAR(50),                         -- Student name
    Age INT,                                 -- Student age
    City VARCHAR(50)                         -- Student city
);

-- Insert records (StudentID is generated automatically)
INSERT INTO Students (Name, Age, City)
VALUES
('Salman', 20, 'Kanpur'),
('Ali', 21, 'Lucknow'),
('Ahmed', 22, 'Delhi');

-- Display all records from the Students table
SELECT * FROM Students;

-- Create the second table with AUTO_INCREMENT
CREATE TABLE Students1 (
    StudentID INT AUTO_INCREMENT PRIMARY KEY, -- Auto-generated ID
    Name VARCHAR(50),                         -- Student name
    Age INT,                                 -- Student age
    City VARCHAR(50)                         -- Student city
);

-- Insert a record with a manually specified StudentID
INSERT INTO Students1 (StudentID, Name, Age, City)
VALUES
(101, 'Salman', 20, 'Kanpur');

-- Insert more records without specifying StudentID
-- AUTO_INCREMENT continues from 102
INSERT INTO Students1 (Name, Age, City)
VALUES
('Ali', 21, 'Lucknow'),
('Ahmed', 22, 'Delhi');

-- Display all records from the Students1 table
SELECT * FROM Students1;