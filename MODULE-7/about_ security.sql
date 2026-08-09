/*
=========================================================
                MYSQL DATABASE SECURITY NOTES
=========================================================

---------------------------------------------------------
1. HOST TYPES
---------------------------------------------------------

Host          Meaning                          Common Use
---------------------------------------------------------------------------
localhost     Same computer only               Local development / Testing
%             Any computer*                    Company server / Cloud Database

* Remote connection must also be enabled on the MySQL server.

Memory Tip:
localhost = This Computer Only
%         = Any Computer (If Allowed)

---------------------------------------------------------
2. USER MANAGEMENT COMMANDS
---------------------------------------------------------

-- Create User
CREATE USER 'username'@'host'
IDENTIFIED BY 'password';

-- Show All Users
SELECT User, Host
FROM mysql.user;

-- Show User Definition
SHOW CREATE USER 'username'@'host';

-- Show User Permissions
SHOW GRANTS FOR 'username'@'host';

-- Delete User
DROP USER 'username'@'host';

---------------------------------------------------------
3. DATABASE SECURITY FLOW
---------------------------------------------------------

        Create Database
               │
               ▼
          company_db
               │
               ▼
     Create Business Tables
               │
      ┌────────┴────────┐
      ▼                 ▼
 Employees          Projects
               │
               ▼
      Insert Business Data
               │
               ▼
      Create Database Users
               │
      ┌────────┴────────┐
      ▼                 ▼
  DEVELOPER             HR
               │
               ▼
       Grant Permissions
               │
      ┌────────┴──────────────┐
      ▼                       ▼
DEVELOPER                 HR
SELECT                    SELECT
                           UPDATE
                           DELETE
               │
               ▼
       Check Permissions
               │
               ▼
         SHOW GRANTS
               │
               ▼
     REVOKE (Remove Access)
               │
               ▼
 DROP USER (Employee Leaves)

---------------------------------------------------------
4. BUSINESS TABLES
---------------------------------------------------------

company_db

Employees
Projects

Purpose:
Stores the company's business data.

---------------------------------------------------------
5. DATABASE USERS
---------------------------------------------------------

DEVELOPER
HR

Purpose:
Database login accounts.

Important:
Database users are NOT tables inside company_db.
They are stored internally by MySQL.

---------------------------------------------------------
6. SIMPLE MEMORY TRICK
---------------------------------------------------------

Business Tables
      │
      ▼
Store Data

Database Users
      │
      ▼
Access Data

GRANT / REVOKE
      │
      ▼
Control Access to Data

---------------------------------------------------------
7. LEARNING ORDER
---------------------------------------------------------

1. CREATE USER
2. SHOW USERS
3. SHOW CREATE USER
4. GRANT
5. SHOW GRANTS
6. REVOKE
7. SHOW GRANTS
8. DROP USER

=========================================================
*/