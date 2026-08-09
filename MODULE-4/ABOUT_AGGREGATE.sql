/*
# MySQL Most Used Functions

## 1. Aggregate Functions

| Function  | Purpose        | Example                              |
| --------- | -------------- | ------------------------------------ |
| `COUNT()` | Count rows     | `SELECT COUNT(*) FROM Employees;`    |
| `SUM()`   | Sum of values  | `SELECT SUM(salary) FROM Employees;` |
| `AVG()`   | Average value  | `SELECT AVG(age) FROM Employees;`    |
| `MIN()`   | Smallest value | `SELECT MIN(age) FROM Employees;`    |
| `MAX()`   | Largest value  | `SELECT MAX(age) FROM Employees;`    |

---

## 2. Numeric Functions

| Function  | Purpose          | Example                   |
| --------- | ---------------- | ------------------------- |
| `ABS()`   | Absolute value   | `SELECT ABS(-15);`        |
| `ROUND()` | Round a number   | `SELECT ROUND(15.678,2);` |
| `CEIL()`  | Round up         | `SELECT CEIL(15.2);`      |
| `FLOOR()` | Round down       | `SELECT FLOOR(15.9);`     |
| `MOD()`   | Find remainder   | `SELECT MOD(10,3);`       |
| `POWER()` | Raise to a power | `SELECT POWER(2,3);`      |
| `SQRT()`  | Square root      | `SELECT SQRT(25);`        |
| `RAND()`  | Random number    | `SELECT RAND();`          |

---

## 3. String Functions

| Function      | Purpose                        | Example                            |
| ------------- | ------------------------------ | ---------------------------------- |
| `UPPER()`     | Convert to uppercase           | `SELECT UPPER('salman');`          |
| `LOWER()`     | Convert to lowercase           | `SELECT LOWER('SALMAN');`          |
| `LENGTH()`    | Length of string               | `SELECT LENGTH('Salman');`         |
| `CONCAT()`    | Join strings                   | `SELECT CONCAT('Salman',' Ali');`  |
| `SUBSTRING()` | Extract part of a string       | `SELECT SUBSTRING('Salman',2,3);`  |
| `REPLACE()`   | Replace text                   | `SELECT REPLACE('Hello','H','Y');` |
| `TRIM()`      | Remove leading/trailing spaces | `SELECT TRIM(' Salman ');`         |
| `LEFT()`      | Left characters                | `SELECT LEFT('Salman',3);`         |
| `RIGHT()`     | Right characters               | `SELECT RIGHT('Salman',3);`        |
| `REVERSE()`   | Reverse a string               | `SELECT REVERSE('Salman');`        |

---

## 4. Date Functions

| Function      | Purpose                      | Example                                        |
| ------------- | ---------------------------- | ---------------------------------------------- |
| `CURDATE()`   | Current date                 | `SELECT CURDATE();`                            |
| `CURTIME()`   | Current time                 | `SELECT CURTIME();`                            |
| `NOW()`       | Current date & time          | `SELECT NOW();`                                |
| `YEAR()`      | Extract year                 | `SELECT YEAR(NOW());`                          |
| `MONTH()`     | Extract month                | `SELECT MONTH(NOW());`                         |
| `DAY()`       | Extract day                  | `SELECT DAY(NOW());`                           |
| `DAYNAME()`   | Day name                     | `SELECT DAYNAME(NOW());`                       |
| `MONTHNAME()` | Month name                   | `SELECT MONTHNAME(NOW());`                     |
| `DATEDIFF()`  | Difference between two dates | `SELECT DATEDIFF('2026-08-10','2026-08-01');`  |
| `DATE_ADD()`  | Add days                     | `SELECT DATE_ADD(CURDATE(), INTERVAL 10 DAY);` |
| `DATE_SUB()`  | Subtract days                | `SELECT DATE_SUB(CURDATE(), INTERVAL 5 DAY);`  |

---

## 5. Conversion Functions

| Function    | Purpose          | Example                          |
| ----------- | ---------------- | -------------------------------- |
| `CAST()`    | Convert datatype | `SELECT CAST('123' AS SIGNED);`  |
| `CONVERT()` | Convert datatype | `SELECT CONVERT('123', SIGNED);` |

---

## 6. NULL Functions

| Function     | Purpose                         | Example                               |
| ------------ | ------------------------------- | ------------------------------------- |
| `IFNULL()`   | Replace NULL with another value | `SELECT IFNULL(NULL,'N/A');`          |
| `COALESCE()` | Return the first non-NULL value | `SELECT COALESCE(NULL,NULL,'Hello');` |

---

## 7. Conditional Function

| Function | Purpose                                                 | Example                       |
| -------- | ------------------------------------------------------- | ----------------------------- |
| `IF()`   | Return one value if condition is true, another if false | `SELECT IF(10>5,'Yes','No');` |


# CAST() vs CONVERT() in MySQL

## Example

```sql
SELECT CAST('2026-08-05' AS DATE);

SELECT CONVERT('2026-08-05', DATE);
```

**Output**

```
2026-08-05
```

Both queries return the same result.

---

## Interview Answer

**CAST()** and **CONVERT()** are both used to convert one data type into another.

In MySQL, they generally perform the same task.

The main difference is:

* **CAST()** → Standard SQL syntax (portable across many database systems).
* **CONVERT()** → MySQL-specific conversion syntax.

### Recommendation

* Use **CAST()** in your own code because it follows the SQL standard.
* Learn **CONVERT()** because you may encounter it in existing MySQL projects and interview questions.



*/