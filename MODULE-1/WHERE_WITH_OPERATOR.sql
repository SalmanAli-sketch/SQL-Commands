USE MYDB;
DROP TABLE STUDENTS;
CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,      -- Unique ID for each student
    Name VARCHAR(50),               -- Student's name
    Age INT,                        -- Student's age
    City VARCHAR(50)                -- Student's city
);

-- Insert sample records into the Students table
INSERT INTO Students (StudentID, Name, Age, City)
VALUES
(1, 'Salman', 20, 'Kanpur'),
(2, 'Ali', 21, 'Lucknow'),
(3, 'Ahmed', 22, 'Delhi'),
(4, 'Ayesha', 19, 'Mumbai'),
(5, 'Rahul', 23, 'Pune'),
(6, 'Priya', 20, 'Bangalore'),
(7, 'Arjun', 21, 'Chennai'),
(8, 'Neha', 22, 'Hyderabad'),
(9, 'Rohan', 20, 'Jaipur'),
(10, 'Sneha', 19, 'Kolkata'),
(11, 'Vikas', 24, 'Bhopal'),
(12, 'Pooja', 21, 'Indore'),
(13, 'Aman', 22, 'Patna'),
(14, 'Simran', 20, 'Chandigarh'),
(15, 'Karan', 23, 'Surat'),
(16, 'Anjali', 19, 'Nagpur'),
(17, 'Imran', 21, 'Agra'),
(18, 'Sakshi', 22, 'Varanasi'),
(19, 'Nikhil', 20, 'Noida'),
(20, 'Meera', 21, NULL);

SELECT * FROM STUDENTS
WHERE AGE = 20 AND CITY = "NOIDA";

SELECT * FROM STUDENTS
WHERE AGE = 20 OR CITY = "NOIDA";

SELECT * FROM STUDENTS
WHERE AGE BETWEEN 19 AND 20;

SELECT * FROM STUDENTS
WHERE CITY IN ('NOIDA','DELHI');

SELECT * FROM STUDENTS
WHERE AGE = 20 AND  NOT CITY  = "NOIDA";

