-- Assignment_4 - Question 7
USE assignment4_db;

-- 7. Change the size of Dnumber from 6 to 7.
-- Expected Error: Fails because EMPLOYEE.Dno, PROJECT.Dnum, and DEPARTMENT_MANAGER.Dnumber reference it as DECIMAL(6,0).
ALTER TABLE DEPARTMENT MODIFY Dnumber DECIMAL(7,0);
DESCRIBE DEPARTMENT;
