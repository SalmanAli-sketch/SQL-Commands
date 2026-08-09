-- Change the statement terminator from ; to $$
-- so MySQL does not end the CREATE PROCEDURE statement
-- when it sees the ; inside BEGIN...END.
DELIMITER $$

-- Create a stored procedure named PROGRAMMING
CREATE PROCEDURE PROGRAMMING()

-- Start of the procedure body
BEGIN

    -- Retrieve all columns from the Library table
    -- where the category is 'Programming'
    SELECT *
    FROM Library
    WHERE category = 'Programming';

-- End of the procedure body
END $$

-- Change the statement terminator back to the default ;
DELIMITER ;

-- Execute (call) the stored procedure
CALL PROGRAMMING();