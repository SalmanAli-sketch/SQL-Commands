USE MYDB;
-- Create Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(50),
    Course VARCHAR(50),
    Marks DECIMAL(5,2)
);

-- Insert Single Record
INSERT INTO Students
VALUES
(1, 'Salman', 20, 'Male', 'Kanpur', 'BCA', 88.50);

-- Insert Multiple Records
INSERT INTO Students
VALUES
(2, 'Ali', 21, 'Male', 'Lucknow', 'BCA', 82.00),
(3, 'Ahmed', 22, 'Male', 'Delhi', 'B.Com', 76.50),
(4, 'Ayesha', 19, 'Female', 'Mumbai', 'BBA', 91.00),
(5, 'Priya', 20, 'Female', 'Pune', 'BCA', 89.50);

-- Insert Into Specific Columns
INSERT INTO Students (StudentID, Name, City)
VALUES
(6, 'Rahul', 'Jaipur');

-- Insert Multiple Records Into Specific Columns
INSERT INTO Students (StudentID, Name, City)
VALUES
(7, 'Neha', 'Hyderabad'),
(8, 'Rohan', 'Chennai'),
(9, 'Simran', 'Noida');


-- Display Records After Duplication
SELECT * FROM Students;