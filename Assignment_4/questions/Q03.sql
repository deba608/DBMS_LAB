-- Assignment_4 - Question 3
USE assignment4_db;

-- 3. Suppose each department has a fixed/single location. Modify the schema accordingly.
ALTER TABLE DEPARTMENT ADD Dlocation VARCHAR(20);
DROP TABLE DEPARTMENT_LOCATION;
DESCRIBE DEPARTMENT;
SHOW TABLES;
