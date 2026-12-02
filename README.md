# DBMS Lab Assignments (MySQL 8.x)

Structured MySQL 8.x solutions, sample schemas, expected outputs, and copy-pasteable Linux/WSL terminal guides for **Assignments 1–5**.

---

## 📁 Repository Structure

```text
DBMS/
├── README.md
├── Assignment_1/
│   ├── README.md
│   ├── Q1/
│   │   ├── Q1_create_tables.sql
│   │   └── Q1_expected_output.txt
│   ├── Q2/
│   │   ├── Q2_insert_data.sql
│   │   └── Q2_expected_output.txt
│   └── Q3/
│       ├── Q3_queries.sql
│       └── Q3_expected_output.txt
├── Assignment_2/
│   ├── Assignment_2_queries.sql
│   └── Assignment_2_expected_output.txt
├── Assignment_3/
│   ├── Assignment_3_schema_and_data.sql
│   ├── Assignment_3_queries.sql
│   └── Assignment_3_expected_output.txt
├── Assignment_4/
│   ├── Assignment_4_ddl.sql
│   └── Assignment_4_expected_output.txt
└── Assignment_5/
    ├── Assignment_5_dml.sql
    └── Assignment_5_expected_output.txt
```

---

## 📋 Assignments Overview

| Assignment | Topic | Database | Files |
| :--- | :--- | :--- | :--- |
| **Assignment 1** | Table Creation, Data Insertion & Basic `SELECT` | `assignment1_db` | [Q1](Assignment_1/Q1/Q1_create_tables.sql), [Q2](Assignment_1/Q2/Q2_insert_data.sql), [Q3](Assignment_1/Q3/Q3_queries.sql) |
| **Assignment 2** | Hardware Store Queries (`JOIN`, `UNION`, `AVG`, `ALL`) | `assignment2_db` | [Queries](Assignment_2/Assignment_2_queries.sql) \| [Guide](Assignment_2/Assignment_2_expected_output.txt) |
| **Assignment 3** | Employee-Project Relational Queries & Updates | `assignment3_db` | [Schema & Data](Assignment_3/Assignment_3_schema_and_data.sql), [Queries](Assignment_3/Assignment_3_queries.sql) \| [Guide](Assignment_3/Assignment_3_expected_output.txt) |
| **Assignment 4** | DDL (`ALTER`, `DROP`, `CTAS`) & Constraint Error Analysis | `assignment4_db` | [DDL](Assignment_4/Assignment_4_ddl.sql) \| [Guide](Assignment_4/Assignment_4_expected_output.txt) |
| **Assignment 5** | DML (`INSERT`, `UPDATE`, `DELETE`) on Assignment 3 DB | `assignment3_db` | [DML](Assignment_5/Assignment_5_dml.sql) \| [Guide](Assignment_5/Assignment_5_expected_output.txt) |

---

## 🚀 Quick Start (Linux / WSL MySQL Terminal)

Start MySQL if not already running, then open the interactive shell:

```bash
sudo service mysql start
sudo mysql
```

### Assignment 1
```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q1/Q1_create_tables.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q2/Q2_insert_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q3/Q3_queries.sql;
```

### Assignment 2
```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_2/Assignment_2_queries.sql;
```

### Assignment 3
```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_3/Assignment_3_schema_and_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_3/Assignment_3_queries.sql;
```

### Assignment 4 *(includes intentional constraint errors for analysis)*
Run from bash with `-f` (`--force`) so MySQL prints each error and continues:
```bash
sudo mysql -f -t < /mnt/c/Users/Dev/Desktop/DBMS/Assignment_4/Assignment_4_ddl.sql
```

### Assignment 5 *(uses `assignment3_db`)*
Reset `assignment3_db` first so Assignment 5 runs on clean initial data:
```sql
DROP DATABASE IF EXISTS assignment3_db;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_3/Assignment_3_schema_and_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_5/Assignment_5_dml.sql;
```

---

## 🔄 Resetting Databases

```sql
DROP DATABASE IF EXISTS assignment1_db;
DROP DATABASE IF EXISTS assignment2_db;
DROP DATABASE IF EXISTS assignment3_db;
DROP DATABASE IF EXISTS assignment4_db;
```
