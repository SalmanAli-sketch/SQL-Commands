USE mydb;

-- Display all rows and all columns from table1
SELECT * FROM table1;

-- Display unique combinations of name and id
-- Duplicate (name, id) pairs are removed
SELECT DISTINCT name, id
FROM table1;

-- Display all unique rows
-- Duplicate rows are removed only if every column is identical
SELECT DISTINCT *
FROM table1;

-- Display unique names only
-- Duplicate names appear only once
SELECT DISTINCT name
FROM table1;