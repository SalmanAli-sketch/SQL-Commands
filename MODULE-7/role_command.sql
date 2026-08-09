-- =====================================================
-- WITHOUT ROLE
-- Every user receives permissions individually.
-- =====================================================

-- Create Users
CREATE USER 'Ali'@'%' IDENTIFIED BY 'Ali@123';
CREATE USER 'Rahul'@'%' IDENTIFIED BY 'Rahul@123';
CREATE USER 'Salman'@'%' IDENTIFIED BY 'Salman@123';
CREATE USER 'Aman'@'%' IDENTIFIED BY 'Aman@123';

-- Grant Permissions to Each User
GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'Ali'@'%';

GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'Rahul'@'%';

GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'Salman'@'%';

GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'Aman'@'%';



-- =====================================================
-- WITH ROLE
-- Create one role, assign permissions once,
-- then assign the role to users.
-- =====================================================

-- Create Role
CREATE ROLE 'developer_role';

-- Grant Permissions to Role
GRANT SELECT, INSERT, UPDATE
ON company_db.*
TO 'developer_role';

-- Assign Role to Users
GRANT 'developer_role' TO 'Ali'@'%';
GRANT 'developer_role' TO 'Rahul'@'%';
GRANT 'developer_role' TO 'Salman'@'%';
GRANT 'developer_role' TO 'Aman'@'%';

-- Make Role Default
SET DEFAULT ROLE 'developer_role' TO
'Ali'@'%',
'Rahul'@'%',
'Salman'@'%',
'Aman'@'%';

-- Check Permissions
SHOW GRANTS FOR 'Ali'@'%';
SHOW GRANTS FOR 'Rahul'@'%';
SHOW GRANTS FOR 'Salman'@'%';
SHOW GRANTS FOR 'Aman'@'%';
/*✔ CREATE USER
✔ GRANT
✔ REVOKE
✔ ROLE
✔ SHOW GRANTS
✔ DROP USER

Enough for almost every Fresher interview.*/t