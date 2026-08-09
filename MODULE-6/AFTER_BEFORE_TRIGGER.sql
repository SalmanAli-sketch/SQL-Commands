-- Create Database
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- Main Table
CREATE TABLE Employees
(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2)
);

-- Audit Table
CREATE TABLE Employee_Audit
(
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Message VARCHAR(100)
);

-- ==========================
-- BEFORE INSERT Trigger
-- ==========================

DELIMITER //

CREATE TRIGGER Before_Employee_Insert
BEFORE INSERT
ON Employees
FOR EACH ROW
BEGIN
    IF NEW.Salary < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END //

DELIMITER ;

-- ==========================
-- AFTER INSERT Trigger
-- ==========================

DELIMITER //

CREATE TRIGGER After_Employee_Insert
AFTER INSERT
ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit(Message)
    VALUES (CONCAT('Employee ', NEW.Emp_Name, ' Added Successfully'));
END //

DELIMITER ;

-- ==========================
-- Test
-- ==========================

-- Valid Record
INSERT INTO Employees
VALUES (1, 'Salman', 'IT', 50000);

-- Invalid Record
INSERT INTO Employees
VALUES (2, 'Ali', 'HR', -1000);

-- View Data
SELECT * FROM Employees;

SELECT * FROM Employee_Audit;