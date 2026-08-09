-- ==========================================================
-- CREATE DATABASE
-- ==========================================================

DROP DATABASE IF EXISTS MYDB;
CREATE DATABASE MYDB;
USE MYDB;


-- ==========================================================
-- CREATE STUDENTS TABLE
-- ==========================================================

DROP TABLE IF EXISTS Students;

CREATE TABLE Students
(
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Marks INT
);


-- ==========================================================
-- INSERT STUDENT DATA
-- ==========================================================

INSERT INTO Students
(Student_ID, Student_Name, Marks)
VALUES
(1, 'Rahul', 75),
(2, 'Amit', 60),
(3, 'Priya', 90),
(4, 'Sara', 45);


-- Check student data
SELECT * FROM Students;


-- ==========================================================
-- CREATE RESULTS TABLE
-- Used for the EXISTS example
-- ==========================================================

DROP TABLE IF EXISTS Results;

CREATE TABLE Results
(
    Student_ID INT,
    Subject VARCHAR(50)
);


-- Insert result data
INSERT INTO Results
(Student_ID, Subject)
VALUES
(1, 'SQL'),
(3, 'SQL');


-- Check result data
SELECT * FROM Results;


-- ==========================================================
-- 1. CORRELATED SUBQUERY
-- ==========================================================

-- A correlated subquery depends on the OUTER QUERY.
--
-- Here the inner query uses:
-- s.Marks
--
-- s.Marks belongs to the outer query.
--
-- The inner query is therefore related/correlated
-- with the current row of the outer query.

SELECT
    s.Student_ID,
    s.Student_Name,
    s.Marks
FROM Students s
WHERE s.Marks >
(
    SELECT AVG(s2.Marks)
    FROM Students s2
    WHERE s2.Marks <= s.Marks
);


-- ==========================================================
-- 2. EXISTS
-- ==========================================================

-- EXISTS checks whether at least ONE matching row exists.
--
-- We want students who have a record in Results.
--
-- SELECT 1 is commonly used because EXISTS only cares
-- whether a matching row exists, not what value is selected.

SELECT
    s.Student_ID,
    s.Student_Name,
    s.Marks
FROM Students s
WHERE EXISTS
(
    SELECT 1
    FROM Results r
    WHERE r.Student_ID = s.Student_ID
);


-- Expected result:
--
-- Rahul
-- Priya
--
-- Because their Student_ID exists in Results.


-- ==========================================================
-- 3. NOT EXISTS
-- ==========================================================

-- NOT EXISTS means:
-- "There is NO matching row."

-- Find students who do NOT have a result in Results.

SELECT
    s.Student_ID,
    s.Student_Name,
    s.Marks
FROM Students s
WHERE NOT EXISTS
(
    SELECT 1
    FROM Results r
    WHERE r.Student_ID = s.Student_ID
);


-- Expected result:
--
-- Amit
-- Sara


-- ==========================================================
-- 4. ANY
-- ==========================================================

-- ANY means:
-- The condition must be TRUE for AT LEAST ONE value.
--
-- Student 2 has 60 marks.
-- Student 4 has 45 marks.
--
-- Therefore:
--
-- Marks > ANY (60, 45)
--
-- means Marks must be greater than 60 OR 45.
--
-- At least ONE comparison must be TRUE.

SELECT *
FROM Students
WHERE Marks > ANY
(
    SELECT Marks
    FROM Students
    WHERE Student_ID IN (2, 4)
);


-- The subquery returns:
--
-- 60
-- 45
--
-- Students with marks greater than at least one
-- of these values are returned.


-- ==========================================================
-- 5. ALL
-- ==========================================================

-- ALL means:
-- The condition must be TRUE for EVERY value.
--
-- The subquery returns:
--
-- 60
-- 45
--
-- Therefore:
--
-- Marks > ALL (60, 45)
--
-- means Marks must be greater than BOTH 60 AND 45.

SELECT *
FROM Students
WHERE Marks > ALL
(
    SELECT Marks
    FROM Students
    WHERE Student_ID IN (2, 4)
);


-- ==========================================================
-- 6. ANY VS ALL - EASY EXAMPLE
-- ==========================================================

-- ANY:
--
-- Marks > ANY (60,45)
--
-- At least ONE condition must be true.
--
-- Example:
--
-- 50 > 60  = FALSE
-- 50 > 45  = TRUE
--
-- ANY = TRUE
--

SELECT *
FROM Students
WHERE Marks > ANY
(
    SELECT Marks
    FROM Students
    WHERE Student_ID IN (2,4)
);


-- ALL:
--
-- Marks > ALL (60,45)
--
-- EVERY condition must be true.
--
-- Example:
--
-- 75 > 60 = TRUE
-- 75 > 45 = TRUE
--
-- ALL = TRUE
--

SELECT *
FROM Students
WHERE Marks > ALL
(
    SELECT Marks
    FROM Students
    WHERE Student_ID IN (2,4)
);