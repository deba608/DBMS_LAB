-- Assignment 4 - DDL & Constraint Analysis (MySQL 8.x syntax)

-- 1. Create the database schema.
CREATE DATABASE IF NOT EXISTS assignment4_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE assignment4_db;

CREATE TABLE DEPARTMENT (
  Dnumber        DECIMAL(6,0) PRIMARY KEY,
  Dname          VARCHAR(15)  NOT NULL,
  Mgrssn         VARCHAR(8)   NOT NULL,
  Mgr_start_date DATE         DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB;

CREATE TABLE EMPLOYEE (
  SSN      DECIMAL(8,0)  PRIMARY KEY,
  Name     VARCHAR(25)   NOT NULL,
  Bdate    DATE          NOT NULL,
  Address  VARCHAR(25),
  Sex      CHAR(1)       CHECK (Sex IN ('M', 'F')),
  Salary   DECIMAL(10,2) DEFAULT 0.0,
  Superssn VARCHAR(8),
  Dno      DECIMAL(6,0),
  CONSTRAINT fk_emp_dept FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber)
) ENGINE=InnoDB;

CREATE TABLE DEPENDENT (
  Essn           DECIMAL(8,0),
  Dependent_Name VARCHAR(20),
  Sex            CHAR(1)     CHECK (Sex IN ('M', 'F')),
  Bdate          DATE,
  Relationship   VARCHAR(15) NOT NULL,
  PRIMARY KEY (Essn, Dependent_Name),
  CONSTRAINT fk_dep_emp FOREIGN KEY (Essn) REFERENCES EMPLOYEE(SSN)
) ENGINE=InnoDB;

CREATE TABLE PROJECT (
  Pname     VARCHAR(20)   NOT NULL,
  Pnumber   DECIMAL(10,0) PRIMARY KEY,
  Plocation VARCHAR(20)   NOT NULL,
  Dnum      DECIMAL(6,0),
  CONSTRAINT fk_proj_dept FOREIGN KEY (Dnum) REFERENCES DEPARTMENT(Dnumber)
) ENGINE=InnoDB;

CREATE TABLE WORKS_ON (
  Essn DECIMAL(8,0),
  Pno  DECIMAL(10,0),
  Hour DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (Essn, Pno),
  CONSTRAINT fk_wo_emp  FOREIGN KEY (Essn) REFERENCES EMPLOYEE(SSN),
  CONSTRAINT fk_wo_proj FOREIGN KEY (Pno)  REFERENCES PROJECT(Pnumber)
) ENGINE=InnoDB;

CREATE TABLE DEPARTMENT_LOCATION (
  Dnumber   DECIMAL(6,0),
  Dlocation VARCHAR(20),
  PRIMARY KEY (Dnumber, Dlocation),
  CONSTRAINT fk_dl_dept FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber)
) ENGINE=InnoDB;

-- 2. Remove the attributes Sex and Bdate from DEPENDENT.
ALTER TABLE DEPENDENT DROP COLUMN Sex, DROP COLUMN Bdate;

-- 3. Suppose each department has a fixed/single location. Modify the schema accordingly.
ALTER TABLE DEPARTMENT ADD COLUMN Dlocation VARCHAR(20);
DROP TABLE DEPARTMENT_LOCATION;

-- 4. Add Mobile_number (numeric 10 digit) to EMPLOYEE with NOT NULL constraint.
-- Error note: Fails if EMPLOYEE already has rows and no DEFAULT is provided.
ALTER TABLE EMPLOYEE ADD COLUMN Mobile_number DECIMAL(10,0) NOT NULL;

-- 5. Create DEPARTMENT_MANAGER from DEPARTMENT and EMPLOYEE, rename Name -> Mgr_Name, add constraints.
CREATE TABLE DEPARTMENT_MANAGER AS
SELECT d.Dnumber, d.Dname, d.Mgr_start_date AS Start_date, e.Name
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.Mgrssn = e.SSN;

ALTER TABLE DEPARTMENT_MANAGER CHANGE COLUMN Name Mgr_Name VARCHAR(25) NOT NULL;
ALTER TABLE DEPARTMENT_MANAGER MODIFY COLUMN Start_date DATE NOT NULL;
ALTER TABLE DEPARTMENT_MANAGER
  ADD CONSTRAINT fk_dm_dept FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber);

-- 6. Change the size of SSN from 8 to 6 in EMPLOYEE.
-- Expected error on MySQL 8.4: ERROR 1833 (HY000) - Cannot change column 'SSN':
-- used in a foreign key constraint 'fk_wo_emp' of table 'WORKS_ON'.
-- DEPENDENT.Essn also references SSN. Drop both FKs first if this must succeed.
ALTER TABLE EMPLOYEE MODIFY COLUMN SSN DECIMAL(6,0);

-- 7. Change the size of Dnumber from 6 to 7.
-- Expected error on MySQL 8.4: ERROR 1833 (HY000) - Cannot change column 'Dnumber':
-- used in a foreign key constraint 'fk_proj_dept' of table 'PROJECT'.
-- EMPLOYEE.Dno and DEPARTMENT_MANAGER.Dnumber also reference it.
ALTER TABLE DEPARTMENT MODIFY COLUMN Dnumber DECIMAL(7,0);

-- 8. Remove the Foreign Key constraint on Dnumber of DEPARTMENT_MANAGER.
ALTER TABLE DEPARTMENT_MANAGER DROP FOREIGN KEY fk_dm_dept;

-- 9. Remove the primary key of DEPARTMENT table.
-- Expected error on MySQL 8.4: ERROR 1553 (HY000) - Cannot drop index 'PRIMARY':
-- needed in a foreign key constraint.
-- Fails while EMPLOYEE.Dno or PROJECT.Dnum still reference DEPARTMENT.Dnumber.
ALTER TABLE DEPARTMENT DROP PRIMARY KEY;

-- 10. Insert any record into DEPARTMENT and EMPLOYEE.
INSERT INTO DEPARTMENT (Dnumber, Dname, Mgrssn, Mgr_start_date, Dlocation)
VALUES (1, 'Research', '12345678', '2024-01-01', 'East Block');

INSERT INTO EMPLOYEE (SSN, Name, Bdate, Address, Sex, Salary, Superssn, Dno, Mobile_number)
VALUES (12345678, 'John Doe', '1990-05-10', '123 Main St', 'M', 50000.00, NULL, 1, 9876543210);

-- 11. Drop the schema.
DROP DATABASE assignment4_db;
