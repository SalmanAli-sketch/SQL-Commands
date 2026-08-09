

-- Select Database
USE MYDB;

-- Create Employees Table
DROP TABLE IF EXISTS EMPLOYEES;
CREATE TABLE Employees
(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2)
);

-- Create Audit Table
CREATE TABLE Employee_Audit
(
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Emp_ID INT,
    Action VARCHAR(50),
    Action_Time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Change Delimiter
DELIMITER //

-- Create AFTER INSERT Trigger
CREATE TRIGGER Employee_Log
AFTER INSERT
ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit(Emp_ID, Action)
    VALUES (NEW.Emp_ID, 'Employee Added');
END //

-- Restore Delimiter
DELIMITER ;

-- Insert Data
INSERT INTO Employees
VALUES
(1, 'Salman', 'IT', 50000),
(2, 'Ali', 'HR', 45000),
(3, 'Aman', 'Finance', 60000);

-- View Employees Table
SELECT * FROM Employees;

-- View Audit Table
SELECT * FROM Employee_Audit;