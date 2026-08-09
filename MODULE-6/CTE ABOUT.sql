/*
+-----------------------------+
| Step 1                      |
| Create HighSalary           |
+-----------------------------+
              │
              ▼
+-----------------------------+
| Step 2                      |
| SELECT * FROM HighSalary;   |
+-----------------------------+
              │
              ▼
+-----------------------------+
| Step 3                      |
| Query Finished              |
| HighSalary Deleted          |
+-----------------------------+
*/
 
-- A CTE lets you save the result of a query with a temporary name so you can use that result more easily in the same SQL statement.

+------------------------------------------------------+
|                  Normal Query                        |
+------------------------------------------------------+
|                                                      |
|  Table                                               |
|    │                                                 |
|    ▼                                                 |
|  Run Once                                            |
|    │                                                 |
|    ▼                                                 |
|  Final Result                                        |
|                                                      |
|  ✔ One execution                                     |
+------------------------------------------------------+


+------------------------------------------------------+
|                   Normal CTE                         |
+------------------------------------------------------+
|                                                      |
|  Table                                               |
|    │                                                 |
|    ▼                                                 |
|  Run Once                                            |
|    │                                                 |
|    ▼                                                 |
|  Temporary Result                                    |
|    │                                                 |
|    ▼                                                 |
|  Use That Result                                     |
|                                                      |
|  ✔ One execution                                     |
+------------------------------------------------------+


+------------------------------------------------------+
|                 Recursive CTE                        |
+------------------------------------------------------+
|                                                      |
|  Table                                               |
|    │                                                 |
|    ▼                                                 |
|  Result 1 (Base Case)                                |
|    │                                                 |
|    ▼                                                 |
|  Use Result 1 → Produce Result 2                     |
|    │                                                 |
|    ▼                                                 |
|  Use Result 2 → Produce Result 3                     |
|    │                                                 |
|    ▼                                                 |
|  Use Result 3 → Produce Result 4                     |
|    │                                                 |
|    ▼                                                 |
|  No More Rows?                                       |
|    │                                                 |
|    ├── No  → Repeat                                  |
|    └── Yes → Stop                                    |
|                                                      |
|  ✔ Executes repeatedly until no new rows are found   |
+------------------------------------------------------+ 