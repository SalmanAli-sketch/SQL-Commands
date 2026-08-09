USE mydb;

-- =========================================================
-- Change the statement delimiter from ; to $$
-- This allows MySQL to read the entire procedure definition.
-- =========================================================
DELIMITER $$

-- =========================================================
-- Procedure 1: PROGRAMMING
-- Purpose: Display all books whose category is 'Programming'
-- =========================================================
CREATE PROCEDURE PROGRAMMING()
BEGIN
    -- Select all programming books
    SELECT *
    FROM Library
    WHERE category = 'Programming';
END $$


-- =========================================================
-- Procedure 2: GetBookById
-- IN Parameter:
-- p_book_id receives the book ID from the user.
-- =========================================================
CREATE PROCEDURE GetBookById(IN p_book_id INT)
BEGIN
    -- Display the book matching the given ID
    SELECT *
    FROM Library
    WHERE book_id = p_book_id;
END $$


-- =========================================================
-- Procedure 3: GetTotalBooks
-- OUT Parameter:
-- Returns the total number of books in the table.
-- =========================================================
CREATE PROCEDURE GetTotalBooks(OUT total INT)
BEGIN
    -- Store the total number of books into the OUT parameter
    SELECT COUNT(*) INTO total
    FROM Library;
END $$


-- =========================================================
-- Procedure 4: AddTen
-- INOUT Parameter:
-- Receives a number, adds 10, and returns the updated value.
-- =========================================================
CREATE PROCEDURE AddTen(INOUT num INT)
BEGIN
    -- Increase the input value by 10
    SET num = num + 10;
END $$

-- =========================================================
-- Restore the default statement delimiter
-- =========================================================
DELIMITER ;


-- =========================================================
-- Execute Procedures
-- =========================================================

-- Procedure without parameters
CALL PROGRAMMING();

-- Procedure with IN parameter
CALL GetBookById(101);

-- Procedure with OUT parameter
CALL GetTotalBooks(@total);
SELECT @total;

-- Procedure with INOUT parameter
SET @num = 20;
CALL AddTen(@num);
SELECT @num;