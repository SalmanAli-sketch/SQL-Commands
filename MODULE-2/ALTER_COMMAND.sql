-- Select the database
USE MYDB;

-- Drop the table if it already exists
DROP TABLE IF EXISTS TABLE1;

-- Create the table
CREATE TABLE TABLE1
(
    NAME VARCHAR(10),
    STUID INT PRIMARY KEY
);

-- Drop the STUID column
ALTER TABLE TABLE1
DROP COLUMN STUID;

-- Add a new ID column as the primary key
ALTER TABLE TABLE1
ADD ID INT PRIMARY KEY;

-- Rename the table
ALTER TABLE TABLE1
RENAME TO MYTABLE;

-- Change the size of the NAME column
ALTER TABLE MYTABLE
MODIFY NAME VARCHAR(50);

-- Rename NAME to STUDENT_NAME
ALTER TABLE MYTABLE
CHANGE NAME STUDENT_NAME VARCHAR(50);

-- Display the table structure
DESCRIBE MYTABLE;