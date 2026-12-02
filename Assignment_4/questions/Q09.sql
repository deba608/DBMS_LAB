-- Assignment_4 - Question 9
USE assignment4_db;

-- 9. Remove the primary key of DEPARTMENT table.
-- Expected Error: Fails while EMPLOYEE.Dno and PROJECT.Dnum still reference DEPARTMENT.Dnumber.
ALTER TABLE DEPARTMENT DROP PRIMARY KEY;
DESCRIBE DEPARTMENT;
