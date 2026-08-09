-- ==========================================
-- DROP & CREATE DATABASE
-- ==========================================

DROP DATABASE IF EXISTS company_db;
CREATE DATABASE company_db;
USE company_db;

-- ==========================================
-- EMPLOYEES TABLE
-- ==========================================

DROP TABLE IF EXISTS Employees;

CREATE TABLE Employees
(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Role VARCHAR(30)
);

INSERT INTO Employees
VALUES
(101,'Salman','Database Administrator'),
(102,'Ali','Developer'),
(103,'Ayesha','HR Manager'),
(104,'Rahul','Developer'),
(105,'Priya','Tester');

-- ==========================================
-- PROJECTS TABLE
-- ==========================================

DROP TABLE IF EXISTS Projects;

CREATE TABLE Projects
(
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(50),
    Emp_ID INT,

    FOREIGN KEY (Emp_ID)
    REFERENCES Employees(Emp_ID)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

INSERT INTO Projects
VALUES
(1001,'Banking System',102),
(1002,'E-Commerce Website',104),
(1003,'Hospital Management',102),
(1004,'Inventory System',105),
(1005,'Student Portal',103);

-- ==========================================
-- VERIFY DATA
-- ==========================================

SELECT * FROM Employees;

SELECT * FROM Projects;