-- Select the database named MYDB
USE MYDB;

-- Delete the Students table if it already exists
-- This prevents an error if you run the script multiple times
DROP TABLE IF EXISTS Students;

-- Create the Students table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY, -- Generates a unique ID automatically (1,2,3...)
    Name VARCHAR(50),                         -- Stores the student's name
    Age INT,                                 -- Stores the student's age
    City VARCHAR(50)                         -- Stores the student's city
);

-- Insert three student records
-- StudentID is not provided because AUTO_INCREMENT generates it automatically
INSERT INTO Students (Name, Age, City)
VALUES
('Salman', 20, 'Kanpur'),
('Ali', 21, 'Lucknow'),
('Ahmed', 22, 'Delhi');

-- Create a new table named Backup
-- AS SELECT copies both the table structure and all data
CREATE TABLE Backup AS
SELECT * FROM Students;

-- Display all records from the Backup table
SELECT * FROM Backup;

-- Create another empty table named Backup1
-- This table has the same structure but no data
CREATE TABLE Backup1 (
    StudentID INT AUTO_INCREMENT PRIMARY KEY, -- Auto-generated ID
    Name VARCHAR(50),                         -- Student name
    Age INT,                                 -- Student age
    City VARCHAR(50)                         -- Student city
);

-- Copy all rows from Backup into Backup1
-- SELECT * reads every row from Backup
-- INSERT INTO stores those rows in Backup1
INSERT INTO Backup1
SELECT * FROM Backup;

-- Display all records from Backup1
SELECT * FROM Backup1;