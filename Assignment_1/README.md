# DBMS Lab - Assignment 1

MySQL 8.x solutions for **Assignment 1** (`Client_Master`, `Product_Master`, `Salesman_Master`).

---

## 📁 Folder Layout

```text
Assignment_1/
├── README.md
├── Q1/
│   ├── Q1_create_tables.sql
│   └── Q1_expected_output.txt
├── Q2/
│   ├── Q2_insert_data.sql
│   └── Q2_expected_output.txt
└── Q3/
    ├── Q3_queries.sql
    └── Q3_expected_output.txt
```

---

## 🚀 How to Run (Linux / WSL Terminal)

Open MySQL:
```bash
sudo mysql
```

Paste inside `mysql>`:
```sql
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q1/Q1_create_tables.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q2/Q2_insert_data.sql;
SOURCE /mnt/c/Users/Dev/Desktop/DBMS/Assignment_1/Q3/Q3_queries.sql;
```

---

## 📊 Expected Row Counts

| Table | Rows | Verify Query |
| :--- | :---: | :--- |
| `Client_Master` | `6` | `SELECT COUNT(*) FROM Client_Master;` |
| `Product_Master` | `9` | `SELECT COUNT(*) FROM Product_Master;` |
| `Salesman_Master` | `4` | `SELECT COUNT(*) FROM Salesman_Master;` |

---

## 📝 Notes

- **Q3(e):** `Client_Master` stores `Sambalpur` (not `SBP`), so `WHERE City = 'SBP'` returns an empty set; [Q3_queries.sql](Q3/Q3_queries.sql) includes both for reference.
- **Re-running:** Q1 uses plain `CREATE TABLE` and Q2 uses plain `INSERT`, so re-running on an existing database fails with table-exists or duplicate-key errors. Drop `assignment1_db` first if you need a clean rerun.
- **Reset database:**
  ```sql
  DROP DATABASE IF EXISTS assignment1_db;
  ```
