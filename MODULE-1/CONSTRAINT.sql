USE mydb;

-- Delete the table if it already exists
DROP TABLE IF EXISTS table1;

-- Create a table with different constraints
CREATE TABLE table1
(
    name VARCHAR(10),                          -- Stores the student's name

    id INT,                                    -- Stores the student's ID

    uid INT NOT NULL,                          -- Cannot store NULL values

    age INT CHECK (age > 18),                  -- Age must be greater than 18

    marks INT,                                 -- Stores marks

    CONSTRAINT check_marks
    CHECK (marks > 50),                        -- Marks must be greater than 50

    college_name VARCHAR(20)
    DEFAULT 'ABC COLLEGE'                      -- Default value if not provided
);

-- Insert records
INSERT INTO table1
(name, id, uid, age, marks)
VALUES
('Salman', 1, 101, 20, 85),      -- college_name uses default value

('Lara', 2, 102, 22, 90),        -- college_name uses default value

('Mike', 3, 103, 19, 75),        -- college_name uses default value

('John', 4, 104, 25, 95);        -- college_name uses default value

-- Display all records
SELECT * FROM table1;