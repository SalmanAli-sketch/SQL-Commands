USE mydb;

-- Create a table to demonstrate all basic MySQL data types
CREATE TABLE datatype_demo
(
    -- Integer data types
    id INT,                    -- Stores normal integers
    age TINYINT,               -- Stores very small integers
    marks SMALLINT,            -- Stores small integers
    population MEDIUMINT,      -- Stores medium-range integers
    salary BIGINT,             -- Stores very large integers

    -- Decimal/Floating-point data types
    height FLOAT,              -- Approximate decimal value
    weight DOUBLE,             -- More precise approximate decimal
    price DECIMAL(10,2),       -- Exact decimal (10 digits, 2 after decimal)

    -- String data types
    gender CHAR(1),            -- Fixed-length string (1 character)
    name VARCHAR(100),         -- Variable-length string (up to 100 characters)
    description TEXT,          -- Large text
    article MEDIUMTEXT,        -- Larger text
    book LONGTEXT,             -- Very large text

    -- Boolean data type
    is_active BOOLEAN,         -- TRUE (1) or FALSE (0)

    -- Date and Time data types
    dob DATE,                  -- Stores only date (YYYY-MM-DD)
    login_time TIME,           -- Stores only time (HH:MM:SS)
    created_at DATETIME,       -- Stores date and time
    joining_year YEAR          -- Stores only year
);

-- Insert one sample record
INSERT INTO datatype_demo
VALUES
(
    1,                         -- INT
    20,                        -- TINYINT
    450,                       -- SMALLINT
    500000,                    -- MEDIUMINT
    10000000000,               -- BIGINT

    5.8,                       -- FLOAT
    72.56789,                  -- DOUBLE
    9999.99,                   -- DECIMAL

    'M',                       -- CHAR
    'Salman Ali',              -- VARCHAR
    'Learning SQL',            -- TEXT
    'This is medium text.',    -- MEDIUMTEXT
    'This is long text.',      -- LONGTEXT

    TRUE,                      -- BOOLEAN (stored as 1)

    '2004-05-15',              -- DATE
    '10:30:00',                -- TIME
    '2026-08-05 10:30:00',     -- DATETIME
    '2026'                     -- YEAR
);

-- Display all records from the table
SELECT * FROM datatype_demo;