USE MYDB;

-- ==========================================================
-- STUDENTS TABLE
-- ==========================================================

DROP TABLE IF EXISTS Students;

CREATE TABLE Students
(
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Marks INT
);

-- Insert student data
INSERT INTO Students
(Student_ID, Student_Name, Marks)
VALUES
(1, 'Rahul', 75),
(2, 'Amit', 60),
(3, 'Priya', 90),
(4, 'Sara', 45);


-- ==========================================================
-- 1. SCALAR SUBQUERY
-- ==========================================================

-- A SCALAR SUBQUERY returns exactly ONE value.
-- Here AVG(Marks) returns one value: 67.50.
--
-- The outer query finds students whose marks
-- are greater than that one value.

SELECT
    Student_ID,
    Student_Name,
    Marks
FROM Students
WHERE Marks >
(
    -- SCALAR SUBQUERY
    -- Returns ONE value: average marks
    SELECT AVG(Marks)
    FROM Students
);