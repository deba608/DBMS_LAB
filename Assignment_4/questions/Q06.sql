-- Assignment_4 - Question 6
USE assignment4_db;

-- 6. Change the size of SSN from 8 to 6 in EMPLOYEE.
-- Expected Error: Fails because DEPENDENT.Essn and WORKS_ON.Essn reference EMPLOYEE.SSN as DECIMAL(8,0).
ALTER TABLE EMPLOYEE MODIFY SSN DECIMAL(6,0);
DESCRIBE EMPLOYEE;
