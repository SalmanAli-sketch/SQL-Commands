USE mydb;

-- Delete the Students table if it already exists
DROP TABLE IF EXISTS Students;

-- Create Students table
CREATE TABLE Students
(
    student_id INT PRIMARY KEY,      -- Unique student ID
    student_name VARCHAR(50),        -- Student name
    age INT,                         -- Student age
    course VARCHAR(30),              -- Course name
    marks DECIMAL(5,2)               -- Student marks
);

-- Insert sample records
INSERT INTO Students
(student_id, student_name, age, course, marks)
VALUES
(1, 'Salman', 20, 'Java', 85.50),
(2, 'Ali', 21, 'Python', 90.00),
(3, 'Ahmed', 22, 'C++', 78.50),
(4, 'Ayesha', 19, 'Java', 88.00),
(5, 'Rahul', 23, 'SQL', 92.50);

-- Group students by course and count the number of students in each course
SELECT course,
       COUNT(course) AS total_students
FROM Students
GROUP BY course;

/*
How GROUP BY works

Step 1: GROUP BY groups rows having the same course.

Java
 ├── Salman
 └── Ayesha

Python
 └── Ali

C++
 └── Ahmed

SQL
 └── Rahul

Step 2: COUNT() is applied to each group separately.

Course      Total Students
---------------------------
Java               2
Python             1
C++                1
SQL                1

Result:
GROUP BY creates one group for each unique course.
Then COUNT(course) counts the number of students in each group.
*/