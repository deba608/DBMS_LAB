-- Assignment 3 - Schema and Sample Data

CREATE DATABASE IF NOT EXISTS assignment3_db;
USE assignment3_db;

-- Create DEPARTMENT table first because EMPLOYEE and PROJECT reference DeptID
CREATE TABLE DEPARTMENT (
  DeptID   VARCHAR(5)  PRIMARY KEY,
  DeptName VARCHAR(20) NOT NULL,
  Location VARCHAR(20),
  HOD      VARCHAR(5)
);

-- Create EMPLOYEE table (DeptID matches DEPARTMENT.DeptID type VARCHAR(5))
CREATE TABLE EMPLOYEE (
  EmpID          VARCHAR(5)    PRIMARY KEY,
  EName          VARCHAR(30)   NOT NULL,
  BossID         VARCHAR(5),
  DeptID         VARCHAR(5),
  Basic          DECIMAL(10,2),
  GradePay       DECIMAL(10,2),
  Specialization VARCHAR(25),
  PhoneNo        VARCHAR(15),
  FOREIGN KEY (DeptID) REFERENCES DEPARTMENT(DeptID)
);

-- Create PROJECT table (PrinInvstID matches EMPLOYEE.EmpID, DeptID matches DEPARTMENT.DeptID)
CREATE TABLE PROJECT (
  ProjID        VARCHAR(5)    PRIMARY KEY,
  ProjName      VARCHAR(20)   NOT NULL,
  FundingAgency VARCHAR(30),
  PrinInvstID   VARCHAR(5),
  DeptID        VARCHAR(5),
  CostOfProj    DECIMAL(12,2),
  DateOfStart   DATE,
  Status        VARCHAR(15),
  FOREIGN KEY (PrinInvstID) REFERENCES EMPLOYEE(EmpID),
  FOREIGN KEY (DeptID)      REFERENCES DEPARTMENT(DeptID)
);

-- Create EMPLOYEE_PROJECT junction table with composite Primary Key (EmpID, ProjID)
CREATE TABLE EMPLOYEE_PROJECT (
  EmpID      VARCHAR(5),
  ProjID     VARCHAR(5),
  DateOfJoin DATE,
  PRIMARY KEY (EmpID, ProjID),
  FOREIGN KEY (EmpID)  REFERENCES EMPLOYEE(EmpID),
  FOREIGN KEY (ProjID) REFERENCES PROJECT(ProjID)
);

-- Create DEPENDENT table with composite Primary Key (DepID, EmpID)
CREATE TABLE DEPENDENT (
  DepID    VARCHAR(10),
  EmpID    VARCHAR(5),
  DepName  VARCHAR(30) NOT NULL,
  Relation VARCHAR(15),
  PhoneNo  VARCHAR(15),
  PRIMARY KEY (DepID, EmpID),
  FOREIGN KEY (EmpID) REFERENCES EMPLOYEE(EmpID)
);

-- Insert sample departments
INSERT INTO DEPARTMENT (DeptID, DeptName, Location, HOD) VALUES
  ('D01', 'Production-I',   'East Block', 'E001'),
  ('D02', 'Design',         'West Block', 'E005'),
  ('D03', 'Production-II',  'SE Block',   'E006'),
  ('D04', 'Production-III', 'NE-Block',   'E010');

-- Insert sample employees (NULL used for A. Nanda who has no boss)
INSERT INTO EMPLOYEE (EmpID, EName, BossID, DeptID, Basic, GradePay, Specialization, PhoneNo) VALUES
  ('E001', 'R. K Pati',     'E004', 'D01', 27000, 2000, 'Sr. Manager',     '9338250001'),
  ('E002', 'D. K. Mallick', 'E001', 'D01', 12000, 1000, 'Ex. Officer',     '9338250002'),
  ('E003', 'P.K. Patra',    'E005', 'D02', 12000, 1000, 'Ex. Officer',     '9338250003'),
  ('E004', 'A. Nanda',      NULL,   'D01', 50000, 2000, 'General Mgr.',    '9338250004'),
  ('E005', 'A. Bag',        'E004', 'D02', 26000, 2000, 'Sr. Manager',     '9338250005'),
  ('E006', 'B.P. Nag',      'E004', 'D03', 28000, 2000, 'Sr. Manager',     '9338250006'),
  ('E007', 'S.K. Souri',    'E001', 'D01', 16000, 1200, 'Sr. Ex. Officer', '9338250007'),
  ('E008', 'D.J. Das',      'E005', 'D02', 18000, 1200, 'Sr. Ex. Officer', '9338250008'),
  ('E009', 'R.K. Jadon',    'E006', 'D03', 20000, 1200, 'Jr. Manager',     '9338250009'),
  ('E010', 'R.R. Suman',    'E006', 'D04', 25000, 2000, 'Jr. Manager',     '9338250010'),
  ('E011', 'S.J. Kumar',    'E010', 'D04', 17000, 1200, 'Ex. Officer',     '9338250011'),
  ('E012', 'K.K Till',      'E006', 'D03', 11000,  800, 'Finance Offcr.',  '9338250012');

-- Insert sample projects
INSERT INTO PROJECT (ProjID, ProjName, FundingAgency, PrinInvstID, DeptID, CostOfProj, DateOfStart, Status) VALUES
  ('P001', 'Project 1', 'AM Steels',     'E001', 'D01',  650000, '2009-06-13', 'Running'),
  ('P002', 'Project 2', 'KP Production', 'E005', 'D02', 1040000, '2009-01-15', 'Running'),
  ('P003', 'Project 3', 'RP Traders',    'E006', 'D03',  820000, '2010-08-20', 'Complete'),
  ('P004', 'Project 4', 'AM Steels',     'E006', 'D03', 1510000, '2011-12-21', 'Running'),
  ('P005', 'Project 5', 'KP Traders',    'E010', 'D04', 2020000, '2012-10-10', 'Running'),
  ('P006', 'Project 6', 'RP Traders',    'E005', 'D02', 1840000, NULL,         'Proposed');

-- Insert employee-project assignments
INSERT INTO EMPLOYEE_PROJECT (EmpID, ProjID, DateOfJoin) VALUES
  ('E001', 'P001', '2009-06-13'),
  ('E002', 'P001', '2009-06-13'),
  ('E007', 'P001', '2009-08-10'),
  ('E006', 'P001', '2009-08-10'),
  ('E005', 'P002', '2009-01-15'),
  ('E008', 'P002', '2009-01-15'),
  ('E003', 'P002', '2009-03-15'),
  ('E007', 'P002', '2009-03-15'),
  ('E001', 'P002', '2009-04-01'),
  ('E006', 'P003', '2010-08-20'),
  ('E002', 'P003', '2010-09-20'),
  ('E007', 'P003', '2010-09-20'),
  ('E008', 'P003', '2010-09-20'),
  ('E006', 'P004', '2011-12-21'),
  ('E005', 'P004', '2011-12-25'),
  ('E001', 'P004', '2011-12-25'),
  ('E010', 'P005', '2012-08-10'),
  ('E011', 'P005', '2012-08-20'),
  ('E009', 'P005', '2012-08-20'),
  ('E008', 'P005', '2012-09-10');

-- Insert dependents
INSERT INTO DEPENDENT (DepID, EmpID, DepName, Relation, PhoneNo) VALUES
  ('DEP01', 'E001', 'S. Saha',      'WIFE',   '9861303628'),
  ('DEP02', 'E001', 'R. K Pati',    'FATHER', '9861313628'),
  ('DEP03', 'E001', 'G. Pati',      'MOTHER', '9896312620'),
  ('DEP01', 'E003', 'S. Devi',      'WIFE',   '9437303628'),
  ('DEP01', 'E004', 'S. Nanda',     'FATHER', '9737363628'),
  ('DEP01', 'E006', 'K. Nag',       'WIFE',   '9777363629'),
  ('DEP02', 'E006', 'G. Nag',       'SON',    '9077003649'),
  ('DEP01', 'E008', 'B.K. Mohanty', 'WIFE',   NULL),
  ('DEP02', 'E008', 'G. Das',       'FATHER', '8877883669'),
  ('DEP01', 'E010', 'V. Susheela',  'MOTHER', '9090003669'),
  ('DEP01', 'E011', 'S. Naik',      'WIFE',   '9977883669'),
  ('DEP02', 'E011', 'P. Naik',      'MOTHER', NULL),
  ('DEP03', 'E011', 'R.Naik',       'SON',    NULL);

-- Show created tables and row counts
SHOW TABLES;
SELECT COUNT(*) AS departments FROM DEPARTMENT;
SELECT COUNT(*) AS employees   FROM EMPLOYEE;
SELECT COUNT(*) AS projects    FROM PROJECT;
SELECT COUNT(*) AS emp_proj    FROM EMPLOYEE_PROJECT;
SELECT COUNT(*) AS dependents  FROM DEPENDENT;
