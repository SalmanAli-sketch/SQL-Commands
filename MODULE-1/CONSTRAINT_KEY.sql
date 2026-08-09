USE mydb;

-- Delete the table if it already exists
DROP TABLE IF EXISTS table1;

-- Create a new table
CREATE TABLE table1
(
    id INT PRIMARY KEY,           -- Primary Key: Unique and cannot be NULL
    name VARCHAR(30),             -- Stores the person's name
    college_uid INT UNIQUE        -- Unique Key: Values must be unique, NULL is allowed
);

-- Insert records into the table
INSERT INTO table1
(id, name, college_uid)
VALUES
(1, 'SALMAN', 110),      -- First record
(2, 'Lara', 111),        -- Second record
(3, 'MIKE', NULL),       -- NULL is allowed in a UNIQUE column
(4, 'Mike', 113);        -- Fourth record

-- Display all records
SELECT * FROM table1;