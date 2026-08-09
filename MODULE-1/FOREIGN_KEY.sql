USE mydb;

-- Delete MYTABLE1 if it already exists
DROP TABLE IF EXISTS MYTABLE1;

-- Parent table
CREATE TABLE MYTABLE1
(
    table1_id INT PRIMARY KEY,        -- Primary Key
    name_table1 VARCHAR(30)           -- Stores the name
);

-- Delete MYTABLE2 if it already exists
DROP TABLE IF EXISTS MYTABLE2;

-- Child table of MYTABLE1
CREATE TABLE MYTABLE2
(
    table2_id INT,                    -- Foreign Key
    name_table2 VARCHAR(30),          -- Stores the name

    FOREIGN KEY (table2_id)
    REFERENCES MYTABLE1(table1_id)
    ON UPDATE CASCADE                 -- Update child automatically
    ON DELETE CASCADE                 -- Delete child automatically
);

-- Delete MYTABLE3 if it already exists
DROP TABLE IF EXISTS MYTABLE3;

-- Another parent table
CREATE TABLE MYTABLE3
(
    table3_id INT PRIMARY KEY,        -- Primary Key
    name_table3 VARCHAR(30)           -- Stores the name
);

-- Delete MYTABLE4 if it already exists
DROP TABLE IF EXISTS MYTABLE4;

-- Child table with two foreign keys
CREATE TABLE MYTABLE4
(
    id INT,                           -- Foreign Key column
    table3_name VARCHAR(20),          -- Stores the name

    -- References MYTABLE3
    FOREIGN KEY (id)
    REFERENCES MYTABLE3(table3_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

    -- References MYTABLE2
    FOREIGN KEY (id)
    REFERENCES MYTABLE2(table2_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);