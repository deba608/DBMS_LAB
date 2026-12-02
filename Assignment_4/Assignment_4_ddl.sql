-- Assignment 4 - Basic DDL & Constraint Error Analysis

CREATE DATABASE IF NOT EXISTS assignment4_db;
USE assignment4_db;

-- 1. Create the database schema (DEPARTMENT first so EMPLOYEE can reference Dnumber).
-- Note: Matching types are used for all PK/FK pairs:
--   DEPARTMENT.Dnumber = DECIMAL(6,0) <-> EMPLOYEE.Dno, PROJECT.Dnum, DEPARTMENT_LOCATION.Dnumber
--   EMPLOYEE.SSN       = DECIMAL(8,0) <-> DEPENDENT.Essn, WORKS_ON.Essn
--   PROJECT.Pnumber    = DECIMAL(10,0)<-> WORKS_ON.Pno
-- Note: Older MySQL versions do not support DEFAULT (CURRENT_DATE) on DATE columns,
-- so Mgr_start_date is left as DATE and provided during INSERT.

CREATE TABLE DEPARTMENT (
  Dnumber        DECIMAL(6,0) PRIMARY KEY,
  Dname          VARCHAR(15)  NOT NULL,
  Mgrssn         VARCHAR(8)   NOT NULL,
  Mgr_start_date DATE
);

CREATE TABLE EMPLOYEE (
  SSN      DECIMAL(8,0)  PRIMARY KEY,
  Name     VARCHAR(25)   NOT NULL,
  Bdate    DATE          NOT NULL,
  Address  VARCHAR(25),
  Sex      CHAR(1)       CHECK (Sex IN ('M', 'F')),
  Salary   DECIMAL(10,2) DEFAULT 0.0,
  Superssn VARCHAR(8),
  Dno      DECIMAL(6,0),
  FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber)
);

CREATE TABLE DEPENDENT (
  Essn           DECIMAL(8,0),
  Dependent_Name VARCHAR(20),
  Sex            CHAR(1)     CHECK (Sex IN ('M', 'F')),
  Bdate          DATE,
  Relationship   VARCHAR(15) NOT NULL,
  PRIMARY KEY (Essn, Dependent_Name),
  FOREIGN KEY (Essn) REFERENCES EMPLOYEE(SSN)
);

CREATE TABLE PROJECT (
  Pname     VARCHAR(20)   NOT NULL,
  Pnumber   DECIMAL(10,0) PRIMARY KEY,
  Plocation VARCHAR(20)   NOT NULL,
  Dnum      DECIMAL(6,0),
  FOREIGN KEY (Dnum) REFERENCES DEPARTMENT(Dnumber)
);

CREATE TABLE WORKS_ON (
  Essn DECIMAL(8,0),
  Pno  DECIMAL(10,0),
  Hour DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (Essn, Pno),
  FOREIGN KEY (Essn) REFERENCES EMPLOYEE(SSN),
  FOREIGN KEY (Pno)  REFERENCES PROJECT(Pnumber)
);

CREATE TABLE DEPARTMENT_LOCATION (
  Dnumber   DECIMAL(6,0),
  Dlocation VARCHAR(20),
  PRIMARY KEY (Dnumber, Dlocation),
  FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber)
);

SHOW TABLES;

-- 2. Remove the attributes Sex and Bdate from DEPENDENT.
ALTER TABLE DEPENDENT DROP COLUMN Sex;
ALTER TABLE DEPENDENT DROP COLUMN Bdate;
DESCRIBE DEPENDENT;

-- 3. Suppose each department has a fixed/single location. Modify the schema accordingly.
ALTER TABLE DEPARTMENT ADD Dlocation VARCHAR(20);
DROP TABLE DEPARTMENT_LOCATION;
DESCRIBE DEPARTMENT;
SHOW TABLES;

-- 4. Add Mobile_number (numeric 10 digit) to EMPLOYEE with NOT NULL constraint.
-- Note: Works on an empty table; fails if rows already exist without a DEFAULT value.
ALTER TABLE EMPLOYEE ADD Mobile_number DECIMAL(10,0) NOT NULL;
DESCRIBE EMPLOYEE;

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

-- 6. Change the size of SSN from 8 to 6 in EMPLOYEE.
-- Expected Error: Fails because DEPENDENT.Essn and WORKS_ON.Essn reference EMPLOYEE.SSN as DECIMAL(8,0).
ALTER TABLE EMPLOYEE MODIFY SSN DECIMAL(6,0);
DESCRIBE EMPLOYEE;

-- 7. Change the size of Dnumber from 6 to 7.
-- Expected Error: Fails because EMPLOYEE.Dno, PROJECT.Dnum, and DEPARTMENT_MANAGER.Dnumber reference it as DECIMAL(6,0).
ALTER TABLE DEPARTMENT MODIFY Dnumber DECIMAL(7,0);
DESCRIBE DEPARTMENT;

-- 8. Remove the Foreign Key constraint on Dnumber of DEPARTMENT_MANAGER.
ALTER TABLE DEPARTMENT_MANAGER DROP FOREIGN KEY fk_dm_dept;
SHOW CREATE TABLE DEPARTMENT_MANAGER;

-- 9. Remove the primary key of DEPARTMENT table.
-- Expected Error: Fails while EMPLOYEE.Dno and PROJECT.Dnum still reference DEPARTMENT.Dnumber.
ALTER TABLE DEPARTMENT DROP PRIMARY KEY;
DESCRIBE DEPARTMENT;

-- 10. Insert a sample record into DEPARTMENT and EMPLOYEE.
INSERT INTO DEPARTMENT (Dnumber, Dname, Mgrssn, Mgr_start_date, Dlocation)
VALUES (1, 'Research', '12345678', '2024-01-01', 'East Block');

INSERT INTO EMPLOYEE (SSN, Name, Bdate, Address, Sex, Salary, Superssn, Dno, Mobile_number)
VALUES (12345678, 'John Doe', '1990-05-10', '123 Main St', 'M', 50000.00, NULL, 1, 9876543210);

SELECT * FROM DEPARTMENT;
SELECT * FROM EMPLOYEE;

-- 11. Drop the schema (drop tables in reverse dependency order using basic DROP TABLE).
DROP TABLE DEPARTMENT_MANAGER;
DROP TABLE WORKS_ON;
DROP TABLE DEPENDENT;
DROP TABLE PROJECT;
DROP TABLE EMPLOYEE;
DROP TABLE DEPARTMENT;
SHOW TABLES;
