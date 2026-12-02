-- Assignment_4 - Question 8
USE assignment4_db;

-- 8. Remove the Foreign Key constraint on Dnumber of DEPARTMENT_MANAGER.
ALTER TABLE DEPARTMENT_MANAGER DROP FOREIGN KEY fk_dm_dept;
SHOW CREATE TABLE DEPARTMENT_MANAGER;
