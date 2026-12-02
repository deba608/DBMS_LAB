-- Assignment_4 - Question 2
USE assignment4_db;

-- 2. Remove the attributes Sex and Bdate from DEPENDENT.
ALTER TABLE DEPENDENT DROP COLUMN Sex;
ALTER TABLE DEPENDENT DROP COLUMN Bdate;
DESCRIBE DEPENDENT;
