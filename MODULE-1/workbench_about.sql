/*
┌──────────────────────────────────────────────────────────────┐
│                       📝 SQL Editor                          │
├──────────────────────────────────────────────────────────────┤
│ Definition                                                   │
│ • Workspace to write, edit and execute SQL queries.          │
├──────────────────────────────────────────────────────────────┤
│ Uses                                                        │
│ ✔ Write SQL                                                  │
│ ✔ Edit SQL                                                   │
│ ✔ Execute SQL                                                │
│ ✔ Save SQL Scripts                                           │
├──────────────────────────────────────────────────────────────┤
│ Shortcut                                                     │
│ Ctrl + T → New Tab                                           │
│ Ctrl + S → Save                                               │
├──────────────────────────────────────────────────────────────┤
│ Flow                                                         │
│ Write SQL                                                    │
│      │                                                       │
│      ▼                                                       │
│ Execute                                                      │
│      │                                                       │
│      ▼                                                       │
│ Result                                                       │
└──────────────────────────────────────────────────────────────┘



┌──────────────────────────────────────────────────────────────┐
│              ⚡ Execute Query vs ⚡⚡ Execute All             │
├─────────────────────────────┬────────────────────────────────┤
│ ⚡ Execute Query             │ ⚡⚡ Execute All               │
├─────────────────────────────┼────────────────────────────────┤
│ Runs ONE query              │ Runs ALL queries              │
│ Cursor matters              │ Cursor doesn't matter         │
│ Ctrl + Enter                │ Ctrl + Shift + Enter         │
│ Test one query              │ Run complete script          │
└─────────────────────────────┴────────────────────────────────┘
*/
 Memory

SQL Editor
     │
 ┌───┴────┐
 ▼        ▼
⚡        ⚡⚡
One      All


/*
┌──────────────────────────────────────────────────────────────┐
│                      📂 Schemas Panel                        │
├──────────────────────────────────────────────────────────────┤
│ Definition                                                   │
│ Shows all databases and database objects.                    │
├──────────────────────────────────────────────────────────────┤
│ Contains                                                     │
│ ✔ Databases                                                  │
│ ✔ Tables                                                     │
│ ✔ Views                                                      │
│ ✔ Procedures                                                 │
│ ✔ Functions                                                  │
├──────────────────────────────────────────────────────────────┤
│ Used For                                                     │
│ ✔ Navigation                                                 │
│ ✔ Expand Objects                                             │
│ ✔ Manage Database                                            │
├──────────────────────────────────────────────────────────────┤
│ Visual                                                       │
│ Schemas                                                      │
│   │                                                          │
│   ├── Tables                                                 │
│   ├── Views                                                  │
│   └── Procedures                                             │
└──────────────────────────────────────────────────────────────┘



┌──────────────────────────────────────────────────────────────┐
│                    ⭐ Set Default Schema                      │
├──────────────────────────────────────────────────────────────┤
│ Definition                                                   │
│ Selects the active database.                                 │
├──────────────────────────────────────────────────────────────┤
│ Benefits                                                     │
│ ✔ No need to write USE database_name;                        │
│ ✔ Queries use selected database                              │
│ ✔ Faster workflow                                            │
├──────────────────────────────────────────────────────────────┤
│ Access                                                       │
│ Right Click → Set as Default Schema                          │
├──────────────────────────────────────────────────────────────┤
│ Memory                                                       │
│ Database                                                     │
│    │                                                         │
│ Right Click                                                  │
│    │                                                         │
│ Default Schema                                               │
└──────────────────────────────────────────────────────────────┘



┌──────────────────────────────────────────────────────────────┐
│              📥 Import / 📤 Export Database                  │
├──────────────────────────────────────────────────────────────┤
│ Definition                                                   │
│ 📤 Export → Create a database backup (.sql)                  │
│ 📥 Import → Restore a database from a .sql file              │
├──────────────────────────────────────────────────────────────┤
│ Uses                                                         │
│ ✔ Backup database                                            │
│ ✔ Restore database                                           │
│ ✔ Move database to another computer                          │
├──────────────────────────────────────────────────────────────┤
│ Access                                                       │
│ 📤 Server → Data Export                                      │
│ 📥 Server → Data Import                                      │
├──────────────────────────────────────────────────────────────┤
│ Memory Trick                                                 │
│ Database                                                     │
│     │                                                        │
│   📤 Export                                                  │
│     │                                                        │
│ backup.sql                                                   │
│     │                                                        │
│   📥 Import                                                  │
│     │                                                        │
│ Database Restored                                            │
└──────────────────────────────────────────────────────────────┘ 
*/