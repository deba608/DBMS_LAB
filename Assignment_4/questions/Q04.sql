-- Assignment_4 - Question 4
USE assignment4_db;

-- 4. Add Mobile_number (numeric 10 digit) to EMPLOYEE with NOT NULL constraint.
-- Note: Works on an empty table; fails if rows already exist without a DEFAULT value.
ALTER TABLE EMPLOYEE ADD Mobile_number DECIMAL(10,0) NOT NULL;
DESCRIBE EMPLOYEE;
