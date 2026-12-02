# DBMS Lab - Assignment 1

MySQL 8.x solutions. Assignment PDF uses Oracle types; converted to MySQL.

## Folder layout

```text
DBMS/
└── Assignment_1/
    ├── Q1/
    │   └── Q1_create_tables.sql
    ├── Q2/
    │   └── Q2_insert_data.sql
    ├── Q3/
    │   └── Q3_queries.sql
    └── README.md
```

## Run order

From WSL/Ubuntu:

```bash
sudo mysql < /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q1/Q1_create_tables.sql
sudo mysql < /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q2/Q2_insert_data.sql
sudo mysql < /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q3/Q3_queries.sql
```

Or inside `mysql>`:

```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q1/Q1_create_tables.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q2/Q2_insert_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q3/Q3_queries.sql;
```

## Expected row counts

```sql
SELECT COUNT(*) AS clients   FROM Client_Master;    -- 6
SELECT COUNT(*) AS products  FROM Product_Master;   -- 9
SELECT COUNT(*) AS salesmen  FROM Salesman_Master;  -- 4
```

## Type mapping

| Oracle | MySQL |
|---|---|
| `VARCHAR2(n)` | `VARCHAR(n)` |
| `NUMBER(p,s)` | `DECIMAL(p,s)` |
| `NUMBER(p)` | `INT` or `DECIMAL(p,0)` |
| `SYSDATE` | `CURRENT_DATE` |

`INT(8)` does **not** limit to 8 digits. Width is display-only and deprecated in MySQL 8.0.19+.

## Q3 note

Q3(e) asks for clients in `SBP`. `Client_Master` stores `Sambalpur`, so `WHERE City = 'SBP'` returns empty. The corrected query uses `Sambalpur`.

## Re-run warning

Q1 uses `CREATE DATABASE IF NOT EXISTS`, but does not drop old tables. Re-running may fail with `ERROR 1050 (42S01): Table ... already exists`.

Reset only if you accept deleting all Assignment 1 data:

```sql
DROP DATABASE assignment1_db;
```

Then run Q1, Q2, Q3 again.
