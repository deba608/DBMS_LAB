-- Assignment_4 - Question 5
USE assignment4_db;

-- 5. Create DEPARTMENT_MANAGER from DEPARTMENT and EMPLOYEE, rename Name -> Mgr_Name, add constraints.
-- Simplest standard SQL way: alias e.Name AS Mgr_Name directly in CREATE TABLE ... AS SELECT
-- (avoids MySQL-specific CHANGE COLUMN or version-specific RENAME COLUMN).
CREATE TABLE DEPARTMENT_MANAGER AS
SELECT d.Dnumber, d.Dname, d.Mgr_start_date AS Start_date, e.Name AS Mgr_Name
FROM DEPARTMENT d, EMPLOYEE e
WHERE d.Mgrssn = e.SSN;

ALTER TABLE DEPARTMENT_MANAGER MODIFY Mgr_Name VARCHAR(25) NOT NULL;
ALTER TABLE DEPARTMENT_MANAGER MODIFY Start_date DATE NOT NULL;
ALTER TABLE DEPARTMENT_MANAGER
  ADD CONSTRAINT fk_dm_dept FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber);
DESCRIBE DEPARTMENT_MANAGER;
