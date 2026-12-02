<div align="center">

# DBMS Lab Assignments

**MySQL 8.x solutions for DBMS laboratory assignments 1–5**

[![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?style=flat-square&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20WSL-FCC624?style=flat-square&logo=linux&logoColor=black)](https://learn.microsoft.com/windows/wsl/)
[![Last Commit](https://img.shields.io/github/last-commit/deba608/DBMS_LAB?style=flat-square)](https://github.com/deba608/DBMS_LAB/commits/main)
[![Repo Size](https://img.shields.io/github/repo-size/deba608/DBMS_LAB?style=flat-square)](https://github.com/deba608/DBMS_LAB)

Clean SQL, expected outputs, and copy-paste terminal commands.

</div>

---

## Table of Contents

- [Overview](#overview)
- [Repository Structure](#repository-structure)
- [Assignments](#assignments)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Run by Assignment](#run-by-assignment)
- [Verification](#verification)
- [MySQL Notes](#mysql-notes)
- [Reset Databases](#reset-databases)
- [Troubleshooting](#troubleshooting)

---

## Overview

This repository contains MySQL 8.x solutions for five DBMS laboratory assignments:

| Item | Details |
| :--- | :--- |
| **Database engine** | MySQL 8.x, InnoDB |
| **Character set** | `utf8mb4` |
| **Verified on** | MySQL `8.4.13` |
| **Interface** | Linux / WSL terminal |
| **Includes** | Schemas, sample data, queries, expected outputs |

The original assignment sheet uses Oracle types. All solutions are converted to valid MySQL syntax.

---

## Repository Structure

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

## Assignments

| # | Focus | Database | SQL | Expected Output |
| :---: | :--- | :--- | :--- | :--- |
| **1** | Table creation, inserts, basic `SELECT` | `assignment1_db` | [Q1](Assignment_1/Q1/Q1_create_tables.sql) · [Q2](Assignment_1/Q2/Q2_insert_data.sql) · [Q3](Assignment_1/Q3/Q3_queries.sql) | [Q1](Assignment_1/Q1/Q1_expected_output.txt) · [Q2](Assignment_1/Q2/Q2_expected_output.txt) · [Q3](Assignment_1/Q3/Q3_expected_output.txt) |
| **2** | Hardware store queries, joins, aggregates | `assignment2_db` | [Queries](Assignment_2/Assignment_2_queries.sql) | [Output](Assignment_2/Assignment_2_expected_output.txt) |
| **3** | Employee–project relational queries and updates | `assignment3_db` | [Schema & Data](Assignment_3/Assignment_3_schema_and_data.sql) · [Queries](Assignment_3/Assignment_3_queries.sql) | [Output](Assignment_3/Assignment_3_expected_output.txt) |
| **4** | DDL: `ALTER`, `DROP`, CTAS, constraint errors | `assignment4_db` | [DDL](Assignment_4/Assignment_4_ddl.sql) | [Output](Assignment_4/Assignment_4_expected_output.txt) |
| **5** | DML: `INSERT`, `UPDATE`, `DELETE` | `assignment3_db` | [DML](Assignment_5/Assignment_5_dml.sql) | [Output](Assignment_5/Assignment_5_expected_output.txt) |

---

## Prerequisites

- MySQL **8.0.16 or newer** — `CHECK` constraints are enforced from this version.
- Linux or WSL Ubuntu terminal.
- A MySQL account with `CREATE`, `ALTER`, `DROP`, `INSERT`, `UPDATE`, and `DELETE` privileges.
- On Ubuntu, `sudo mysql` normally works through the `auth_socket` plugin.

Check your version:

```sql
SELECT VERSION();
```

---

## Quick Start

Start MySQL and open the client:

```bash
sudo service mysql start
sudo mysql
```

Then load any assignment with `SOURCE`:

```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q1/Q1_create_tables.sql;
```

> Adjust `/mnt/c/Users/Dev/Desktop/DBMS/` if your repository is stored elsewhere.

---

## Run by Assignment

### Assignment 1 — Tables, Inserts, Queries

Run in this order:

```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q1/Q1_create_tables.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q2/Q2_insert_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q3/Q3_queries.sql;
```

Expected rows:

| Table | Rows |
| :--- | :---: |
| `Client_Master` | 6 |
| `Product_Master` | 9 |
| `Salesman_Master` | 4 |

See [Assignment 1 README](Assignment_1/README.md) for details.

### Assignment 2 — Hardware Store Queries

```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_2/Assignment_2_queries.sql;
```

### Assignment 3 — Employee–Project Database

```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_3/Assignment_3_schema_and_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_3/Assignment_3_queries.sql;
```

### Assignment 4 — DDL and Constraint Errors

Assignment 4 intentionally triggers some errors for analysis. Run from bash with `-f` so MySQL prints each error and continues:

```bash
sudo mysql -f -t < /mnt/c/Users/Dev/Desktop/DBMS/Assignment_4/Assignment_4_ddl.sql
```

### Assignment 5 — DML on Assignment 3 Database

Assignment 5 modifies `assignment3_db`. Reset it first for clean initial data:

> **Warning:** the `DROP DATABASE` below deletes all current data in `assignment3_db`.

```sql
DROP DATABASE IF EXISTS assignment3_db;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_3/Assignment_3_schema_and_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_5/Assignment_5_dml.sql;
```

---

## Verification

Check that a database exists:

```sql
SHOW DATABASES LIKE 'assignment1_db';
```

Check tables:

```sql
SHOW TABLES FROM assignment1_db;
```

Check row counts:

```sql
USE assignment1_db;
SELECT COUNT(*) AS clients  FROM Client_Master;
SELECT COUNT(*) AS products FROM Product_Master;
SELECT COUNT(*) AS salesmen FROM Salesman_Master;
```

Each assignment folder includes an `*_expected_output.txt` file with the expected results.

---

## MySQL Notes

| Oracle | MySQL |
| :--- | :--- |
| `VARCHAR2(n)` | `VARCHAR(n)` |
| `NUMBER(p,s)` | `DECIMAL(p,s)` |
| `NUMBER(p)` | `INT` or `DECIMAL(p,0)` |
| `SYSDATE` | `CURRENT_DATE` |

Important details:

- `INT(8)` does **not** restrict values to 8 digits. The width is display-only and deprecated in MySQL 8.0.19+.
- Use `DECIMAL(8,0)` when exact 8-digit numeric precision matters.
- Use `CHAR(6)` for PIN codes so leading zeroes are preserved.
- Foreign key columns must use compatible types. Do not mix `VARCHAR` and `DECIMAL` on the two sides of a foreign key.
- `CHECK` constraints are enforced only on MySQL 8.0.16+.

---

## Reset Databases

> **Warning:** these commands permanently delete all tables and data in the listed databases.

```sql
DROP DATABASE IF EXISTS assignment1_db;
DROP DATABASE IF EXISTS assignment2_db;
DROP DATABASE IF EXISTS assignment3_db;
DROP DATABASE IF EXISTS assignment4_db;
```

`Assignment 5` uses `assignment3_db`; reset that database if you want to rerun Assignment 5 from clean data.

---

## Troubleshooting

| Error | Cause | Fix |
| :--- | :--- | :--- |
| `ERROR 1049 Unknown database` | Schema file not run, or wrong database selected | Run the schema file first, then `USE <database>;` |
| `ERROR 1050 Table already exists` | Re-running a create script on an existing database | Drop the database or use a clean database |
| `ERROR 1062 Duplicate entry` | Re-running an insert script | Reset the database, then run schema and data scripts again |
| `ERROR 1215 Cannot add foreign key constraint` | Mismatched FK column types or missing parent table | Check both column types and creation order |
| `ERROR 1832 Cannot change column used in a foreign key` | Altering a column referenced by a FK | Drop the FK, alter the column, then re-add the FK |
| `Access denied for user` | Wrong MySQL login method | Try `sudo mysql` |
| `mysql: command not found` | Client not installed | `sudo apt install mysql-client -y` |

---

<div align="center">

**Author:** [deba608](https://github.com/deba608)

MySQL 8.x · DBMS Lab · Assignments 1–5

</div>
