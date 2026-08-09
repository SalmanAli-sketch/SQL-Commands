-- ==========================================================
-- CREATE DATABASE
-- ==========================================================

DROP DATABASE IF EXISTS MYDB;

CREATE DATABASE MYDB;

USE MYDB;


-- ==========================================================
-- CREATE NORMAL TABLE
-- ==========================================================

CREATE TABLE Students
(
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Marks INT
);


-- ==========================================================
-- INSERT DATA INTO NORMAL TABLE
-- ==========================================================

INSERT INTO Students
(Student_ID, Student_Name, Marks)
VALUES
(1, 'Rahul', 75),
(2, 'Amit', 60),
(3, 'Priya', 90),
(4, 'Sara', 45);


-- Check the original table
SELECT * FROM Students;


-- ==========================================================
-- LOCAL TEMPORARY TABLE
-- ==========================================================

-- CREATE TEMPORARY TABLE creates a temporary table.
-- It exists only for the CURRENT DATABASE SESSION.
-- When the session/connection ends, MySQL automatically
-- removes this temporary table.

CREATE TEMPORARY TABLE Temp_Students
(
    Student_ID INT,
    Student_Name VARCHAR(50),
    Marks INT
);


-- ==========================================================
-- INSERT DATA INTO TEMPORARY TABLE
-- ==========================================================

INSERT INTO Temp_Students
(Student_ID, Student_Name, Marks)
VALUES
(1, 'Rahul', 75),
(2, 'Amit', 60),
(3, 'Priya', 90);


-- ==========================================================
-- DISPLAY TEMPORARY TABLE
-- ==========================================================

SELECT * FROM Temp_Students;


-- OUTPUT:
--
-- Student_ID | Student_Name | Marks
-- ---------------------------------
--     1      | Rahul        | 75
--     2      | Amit         | 60
--     3      | Priya        | 90


-- ==========================================================
-- DELETE TEMPORARY TABLE MANUALLY
-- ==========================================================

-- We can remove the temporary table manually
-- before the session ends.

DROP TEMPORARY TABLE Temp_Students;


-- After this, Temp_Students no longer exists.


-- ==========================================================
-- IMPORTANT DIFFERENCE
-- ==========================================================

-- NORMAL TABLE:
--
-- CREATE TABLE Students (...)
--
-- The table remains in the database until you
-- manually DROP it.


-- TEMPORARY TABLE:
--
-- CREATE TEMPORARY TABLE Temp_Students (...)
--
-- The table exists only during the current session.
-- When the connection is closed, MySQL automatically
-- removes it.


-- ==========================================================
-- CHECK NORMAL TABLE
-- ==========================================================

SELECT * FROM Students;


-- Students still exists because it is a NORMAL TABLE.


-- ==========================================================
-- EXAMPLE: TEMPORARY TABLE USING SELECT
-- ==========================================================

-- We can create a temporary table directly from
-- another table.

CREATE TEMPORARY TABLE Temp_Toppers
AS
SELECT *
FROM Students
WHERE Marks >= 75;


-- The temporary table now contains only students
-- whose marks are 75 or higher.

SELECT * FROM Temp_Toppers;


-- OUTPUT:
--
-- Student_ID | Student_Name | Marks
-- ---------------------------------
--     1      | Rahul        | 75
--     3      | Priya        | 90


-- ==========================================================
-- REMOVE TEMPORARY TABLE
-- ==========================================================

DROP TEMPORARY TABLE Temp_Toppers;