-- =============================================================
--                    DATABASE SECURITY
--                    USER MANAGEMENT
-- =============================================================

-- =============================================================
-- USE DATABASE
--
-- USE
--     Selects the database on which all SQL commands
--     will be executed.
--
-- company_db
--     Database Name
-- =============================================================

USE company_db;

-- =============================================================
-- CREATE USER
--
-- CREATE USER
--     Creates a new MySQL login account.
--
-- 'DEVELOPER'
--     Username.
--
-- @'localhost'
--     User can connect only from the same computer
--     where MySQL Server is installed.
--
-- IDENTIFIED BY
--     Sets the user's password.
-- =============================================================

CREATE USER 'DEVELOPER'@'localhost'
IDENTIFIED BY 'ADMIN-DEV-123';

-- =============================================================
-- CREATE USER
--
-- 'HR'
--     Username.
--
-- @'%'
--     User can connect from any computer
--     (If remote connections are allowed.)
-- =============================================================

CREATE USER 'HR'@'%'
IDENTIFIED BY 'ADMIN-HR-123';

-- =============================================================
-- SHOW ALL USERS
--
-- SELECT
--     Retrieves data.
--
-- User
--     Displays all MySQL usernames.
--
-- Host
--     Displays from where each user can connect.
--
-- mysql.user
--     System table that stores all MySQL users.
-- =============================================================

SELECT User, Host
FROM mysql.user;

-- =============================================================
-- SHOW CREATE USER
--
-- SHOW CREATE USER
--     Displays the SQL statement that created
--     the specified user.
-- =============================================================

SHOW CREATE USER 'HR'@'%';

-- =============================================================
-- SHOW GRANTS
--
-- SHOW GRANTS
--     Displays all permissions currently assigned
--     to the specified user.
-- =============================================================

SHOW GRANTS FOR 'HR'@'%';

-- =============================================================
-- GRANT
--
-- GRANT
--     Gives permissions to a database user.
--
-- SELECT
--     Read records.
--
-- UPDATE
--     Modify existing records.
--
-- ON
--     Specifies the object on which permissions
--     are granted.
--
-- company_db
--     Database Name.
--
-- Employees
--     Table Name.
--
-- TO
--     Specifies the user receiving permissions.
-- =============================================================

GRANT SELECT, UPDATE
ON company_db.Employees
TO 'DEVELOPER'@'localhost';

-- =============================================================
-- REVOKE
--
-- REVOKE
--     Removes previously granted permissions.
--
-- UPDATE
--     Remove UPDATE permission only.
--
-- FROM
--     Specifies the user whose permission
--     will be removed.
-- =============================================================

REVOKE UPDATE
ON company_db.Employees
FROM 'DEVELOPER'@'localhost';

-- =============================================================
-- GRANT
--
-- HR receives:
--
-- SELECT
--     Read records.
--
-- UPDATE
--     Modify records.
--
-- DELETE
--     Delete records.
-- =============================================================

GRANT SELECT, UPDATE, DELETE
ON company_db.Employees
TO 'HR'@'%';

-- =============================================================
-- VERIFY USER PERMISSIONS
--
-- SHOW GRANTS
--     Verify the permissions currently assigned
--     to each user.
-- =============================================================

SHOW GRANTS FOR 'DEVELOPER'@'localhost';

SHOW GRANTS FOR 'HR'@'%';

-- =============================================================
-- DROP USER
--
-- DROP USER
--     Permanently removes a MySQL user account.
--
-- Execute only if the user is no longer required.
-- =============================================================

-- DROP USER 'HR'@'%';

-- DROP USER 'DEVELOPER'@'localhost';

┌─────────────────────────────────────────────────────────────┐
│                         ROLE                                │
├─────────────────────────────────────────────────────────────┤
│ Definition:                                                 │
│ A ROLE is a collection (group) of permissions.              │
│                                                             │
│ Instead of giving the same permissions to every user        │
│ individually, create one role and assign it to many users.  │
└─────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                    WITHOUT ROLE                             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│ Ali      ──► GRANT SELECT, INSERT, UPDATE                   │
│ Rahul    ──► GRANT SELECT, INSERT, UPDATE                   │
│ Salman   ──► GRANT SELECT, INSERT, UPDATE                   │
│ Aman     ──► GRANT SELECT, INSERT, UPDATE                   │
│                                                             │
│ Same permissions are written again and again.               │
└─────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                     WITH ROLE                               │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│              developer_role                                │
│      (SELECT, INSERT, UPDATE Permissions)                  │
│                      │                                      │
│          ┌───────────┼───────────┐                          │
│          ▼           ▼           ▼                          │
│         Ali       Rahul      Salman                         │
│                                                             │
│ One role → Many users.                                     │
└─────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                  REAL COMPANY EXAMPLE                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│ IT Department                                               │
│      │                                                      │
│      ▼                                                      │
│ IT_ROLE                                                     │
│ ├── SELECT                                                  │
│ ├── INSERT                                                  │
│ └── UPDATE                                                  │
│                                                             │
│ Assigned To:                                                │
│ • Ali                                                       │
│ • Rahul                                                     │
│ • Salman                                                    │
│ • Aman                                                      │
└─────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                     SQL FLOW                                │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│ CREATE ROLE developer_role;                                │
│                                                             │
│ GRANT SELECT, INSERT, UPDATE                               │
│ ON company_db.*                                             │
│ TO developer_role;                                          │
│                                                             │
│ GRANT developer_role                                        │
│ TO 'Ali'@'%';                                               │
│                                                             │
│ GRANT developer_role                                        │
│ TO 'Rahul'@'%';                                             │
└─────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                     MEMORY TRICK                            │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│ USER                                                        │
│   = Login Account                                           │
│                                                             │
│ ROLE                                                        │
│   = Group of Permissions                                    │
│                                                             │
│ GRANT                                                       │
│   = Give Permission / Assign Role                           │
│                                                             │
│ REVOKE                                                      │
│   = Remove Permission / Remove Role                         │
└─────────────────────────────────────────────────────────────┘


┌─────────────────────────────────────────────────────────────┐
│                  INTERVIEW DEFINITION                       │
├─────────────────────────────────────────────────────────────┤
│ A Role is a named collection of privileges that can be      │
│ assigned to one or more users, making permission            │
│ management easier and avoiding repeated GRANT statements.   │
└─────────────────────────────────────────────────────────────┘