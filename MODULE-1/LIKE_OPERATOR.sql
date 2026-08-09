USE mydb;

-- Display all employees
SELECT * FROM Employees;

-- Names starting with 'Sa'
-- Example: Salman
SELECT *
FROM Employees
WHERE emp_name LIKE 'Sa%';

-- Cities ending with 'pur'
-- Example: Kanpur, Jaipur
SELECT *
FROM Employees
WHERE city LIKE '%pur';

-- Cities containing 'Kan'
-- Example: Kanpur
SELECT *
FROM Employees
WHERE city LIKE '%Kan%';

-- Names where the second character is 'a'
-- Example: Salman, Rahul
SELECT *
FROM Employees
WHERE emp_name LIKE '_a%';
