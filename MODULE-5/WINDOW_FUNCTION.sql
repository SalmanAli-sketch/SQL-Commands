-- A window function performs calculations across a set of related rows while keeping every original row in the result.
╔════════════════════════════════════════════════════════════════════════════╗
║                  GROUP BY - WHAT MYSQL DOES INTERNALLY                    ║
╠════════════════════════════════════════════════════════════════════════════╣
║                                                                          ║
║  Original Table                                                          ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Read every row from the table                                           ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Create groups using Department                                          ║
║        │                                                                 ║
║        ▼                                                                 ║
║     IT Group                 HR Group                                    ║
║  ┌────────────┐          ┌────────────┐                                  ║
║  │70000       │          │60000       │                                  ║
║  │50000       │          │55000       │                                  ║
║  └────────────┘          └────────────┘                                  ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Calculate AVG() for each group                                          ║
║        │                                                                 ║
║        ▼                                                                 ║
║     IT = 60000             HR = 57500                                    ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Remove individual employee rows                                         ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Return one row for each group                                           ║
║                                                                          ║
║     IT   60000                                                           ║
║     HR   57500                                                           ║
║                                                                          ║
╚════════════════════════════════════════════════════════════════════════════╝

╔════════════════════════════════════════════════════════════════════════════╗
║              WINDOW FUNCTION - WHAT MYSQL DOES INTERNALLY                 ║
╠════════════════════════════════════════════════════════════════════════════╣
║                                                                          ║
║  Original Table                                                          ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Read every row from the table                                           ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Create windows (partitions) using Department                            ║
║        │                                                                 ║
║        ▼                                                                 ║
║    IT Window                 HR Window                                   ║
║ ┌──────────────┐         ┌──────────────┐                                ║
║ │Salman 70000  │         │Ahmed 60000   │                                ║
║ │Ali    50000  │         │Priya 55000   │                                ║
║ └──────────────┘         └──────────────┘                                ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Calculate AVG() for each window                                         ║
║        │                                                                 ║
║        ▼                                                                 ║
║    IT = 60000             HR = 57500                                     ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Keep all original employee rows                                         ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Attach calculated value to every row                                    ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Salman  IT 70000  → 60000                                               ║
║  Ali     IT 50000  → 60000                                               ║
║  Ahmed   HR 60000  → 57500                                               ║
║  Priya   HR 55000  → 57500                                               ║
║        │                                                                 ║
║        ▼                                                                 ║
║  Return all original rows + calculated column                            ║
║                                                                          ║
╚════════════════════════════════════════════════════════════════════════════╝

╔════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
║                                   RANK ANALYTIC FUNCTIONS                                                ║
╠════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║                                                                                                            ║
║  SAMPLE DATA (ORDER BY Salary DESC)                                                                       ║
║                                                                                                            ║
║  ┌────────┬────────┐                                                                                       ║
║  │ Name   │ Salary │                                                                                       ║
║  ├────────┼────────┤                                                                                       ║
║  │ Salman │ 90000  │                                                                                       ║
║  │ Ali    │ 70000  │                                                                                       ║
║  │ Ahmed  │ 70000  │                                                                                       ║
║  │ Priya  │ 60000  │                                                                                       ║
║  │ Neha   │ 50000  │                                                                                       ║
║  └────────┴────────┘                                                                                       ║
║                                                                                                            ║
╠════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║  1. ROW_NUMBER()                                                                                          ║
║                                                                                                            ║
║  ✔ Every row gets a UNIQUE number.                                                                        ║
║  ✔ Duplicate values DO NOT matter.                                                                        ║
║                                                                                                            ║
║  ┌────────┬────────┬────────────┐                                                                          ║
║  │ Name   │ Salary │ ROW_NUMBER │                                                                          ║
║  ├────────┼────────┼────────────┤                                                                          ║
║  │ Salman │ 90000  │      1     │                                                                          ║
║  │ Ali    │ 70000  │      2     │                                                                          ║
║  │ Ahmed  │ 70000  │      3     │                                                                          ║
║  │ Priya  │ 60000  │      4     │                                                                          ║
║  │ Neha   │ 50000  │      5     │                                                                          ║
║  └────────┴────────┴────────────┘                                                                          ║
║                                                                                                            ║
║  Result Sequence : 1 → 2 → 3 → 4 → 5                                                                      ║
║                                                                                                            ║
║  Easy Rule :                                                                                              ║
║  Same Salary? NO PROBLEM. Every row gets its own number.                                                   ║
║                                                                                                            ║
╠════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║  2. RANK()                                                                                                ║
║                                                                                                            ║
║  ✔ Same salary gets the SAME rank.                                                                        ║
║  ✔ The next rank is SKIPPED.                                                                              ║
║                                                                                                            ║
║  ┌────────┬────────┬──────┐                                                                                ║
║  │ Name   │ Salary │ Rank │                                                                                ║
║  ├────────┼────────┼──────┤                                                                                ║
║  │ Salman │ 90000  │  1   │                                                                                ║
║  │ Ali    │ 70000  │  2   │                                                                                ║
║  │ Ahmed  │ 70000  │  2   │                                                                                ║
║  │ Priya  │ 60000  │  4   │                                                                                ║
║  │ Neha   │ 50000  │  5   │                                                                                ║
║  └────────┴────────┴──────┘                                                                                ║
║                                                                                                            ║
║  Result Sequence : 1 → 2 → 2 → 4 → 5                                                                      ║
║                                                                                                            ║
║  Easy Rule :                                                                                              ║
║  Duplicate Rank = Skip the next number.                                                                   ║
║                                                                                                            ║
║  Rank 3 is missing because two employees share Rank 2.                                                    ║
║                                                                                                            ║
╠════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║  3. DENSE_RANK()                                                                                          ║
║                                                                                                            ║
║  ✔ Same salary gets the SAME rank.                                                                        ║
║  ✔ No rank is skipped.                                                                                    ║
║                                                                                                            ║
║  ┌────────┬────────┬────────────┐                                                                          ║
║  │ Name   │ Salary │ DENSE_RANK │                                                                          ║
║  ├────────┼────────┼────────────┤                                                                          ║
║  │ Salman │ 90000  │      1     │                                                                          ║
║  │ Ali    │ 70000  │      2     │                                                                          ║
║  │ Ahmed  │ 70000  │      2     │                                                                          ║
║  │ Priya  │ 60000  │      3     │                                                                          ║
║  │ Neha   │ 50000  │      4     │                                                                          ║
║  └────────┴────────┴────────────┘                                                                          ║
║                                                                                                            ║
║  Result Sequence : 1 → 2 → 2 → 3 → 4                                                                      ║
║                                                                                                            ║
║  Easy Rule :                                                                                              ║
║  Duplicate Rank = Continue with the next number.                                                          ║
║                                                                                                            ║
║  No numbers are skipped.                                                                                  ║
║                                                                                                            ║
╠════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║  QUICK MEMORY TRICK                                                                                       ║
║                                                                                                            ║
║  ROW_NUMBER()  → 1  2  3  4  5                                                                            ║
║                  (Every row gets a unique number.)                                                        ║
║                                                                                                            ║
║  RANK()        → 1  2  2  4  5                                                                            ║
║                  (Duplicate rank → Skip next rank.)                                                       ║
║                                                                                                            ║
║  DENSE_RANK()  → 1  2  2  3  4                                                                            ║
║                  (Duplicate rank → No skipping.)                                                          ║
║                                                                                                            ║
║  Interview Tip:                                                                                           ║
║  ROW_NUMBER() → Unique numbering                                                                          ║
║  RANK()       → Ranking with gaps                                                                         ║
║  DENSE_RANK() → Ranking without gaps                                                                      ║
║                                                                                                            ║
╚════════════════════════════════════════════════════════════════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════════════════════════════════════════════════════════════════╗
║                                 PARTITION BY department                                                    ║
╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║                                                                                                              ║
║  ORIGINAL TABLE                                                                                              ║
║                                                                                                              ║
║  ┌────────┬───────────┬────────┐                                                                             ║
║  │ Name   │ Department│ Salary │                                                                             ║
║  ├────────┼───────────┼────────┤                                                                             ║
║  │ Salman │ IT        │ 90000  │                                                                             ║
║  │ Ali    │ IT        │ 70000  │                                                                             ║
║  │ Ahmed  │ HR        │ 85000  │                                                                             ║
║  │ Priya  │ HR        │ 60000  │                                                                             ║
║  │ Rohan  │ Finance   │ 95000  │                                                                             ║
║  │ Neha   │ Finance   │ 75000  │                                                                             ║
║  └────────┴───────────┴────────┘                                                                             ║
║                                                                                                              ║
║                                            │                                                                 ║
║                                            ▼                                                                 ║
║                            PARTITION BY department                                                          ║
║                        (Divide into separate windows)                                                       ║
║                                                                                                              ║
║         ┌──────────────────┬──────────────────┬──────────────────┐                                          ║
║         ▼                  ▼                  ▼                  ║
║                                                                                                              ║
║     FINANCE WINDOW      HR WINDOW          IT WINDOW                                                      ║
║   ┌───────────────┐   ┌──────────────┐   ┌──────────────┐                                                 ║
║   │ Rohan 95000   │   │ Ahmed 85000  │   │ Salman 90000 │                                                 ║
║   │ Neha  75000   │   │ Priya 60000  │   │ Ali    70000 │                                                 ║
║   └───────────────┘   └──────────────┘   └──────────────┘                                                 ║
║                                                                                                              ║
║         │                  │                  │                                                             ║
║         ▼                  ▼                  ▼                                                             ║
║   ORDER BY Salary     ORDER BY Salary    ORDER BY Salary                                                    ║
║       DESC                DESC               DESC                                                           ║
║                                                                                                              ║
║         │                  │                  │                                                             ║
║         ▼                  ▼                  ▼                                                             ║
║     ROW_NUMBER()       ROW_NUMBER()      ROW_NUMBER()                                                       ║
║                                                                                                              ║
║         │                  │                  │                                                             ║
║         ▼                  ▼                  ▼                                                             ║
║                                                                                                              ║
║   Rohan  → 1         Ahmed  → 1        Salman → 1                                                           ║
║   Neha   → 2         Priya  → 2        Ali    → 2                                                           ║
║                                                                                                              ║
║                              └──────────────┬──────────────┘                                                ║
║                                             ▼                                                                ║
║                         Attach row numbers back to original rows                                             ║
║                                                                                                              ║
║  ┌────────┬───────────┬────────┬────────────┐                                                                ║
║  │ Name   │ Department│ Salary │ ROW_NUMBER │                                                                ║
║  ├────────┼───────────┼────────┼────────────┤                                                                ║
║  │ Salman │ IT        │ 90000  │     1      │                                                                ║
║  │ Ali    │ IT        │ 70000  │     2      │                                                                ║
║  │ Ahmed  │ HR        │ 85000  │     1      │                                                                ║
║  │ Priya  │ HR        │ 60000  │     2      │                                                                ║
║  │ Rohan  │ Finance   │ 95000  │     1      │                                                                ║
║  │ Neha   │ Finance   │ 75000  │     2      │                                                                ║
║  └────────┴───────────┴────────┴────────────┘                                                                ║
║                                                                                                              ║
╠══════════════════════════════════════════════════════════════════════════════════════════════════════════════╣
║  EASY TO REMEMBER                                                                                           ║
║                                                                                                              ║
║  PARTITION BY = Divide the data into groups.                                                                ║
║  ORDER BY     = Sort the rows inside each group.                                                            ║
║  ROW_NUMBER() = Number the rows starting from 1 in each group.                                              ║
║                                                                                                              ║
║  Each partition starts counting again from 1.                                                               ║
║                                                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════════════════════════════════════╝