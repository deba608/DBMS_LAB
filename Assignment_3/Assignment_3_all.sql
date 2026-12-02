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

-- ============================================================================
-- Queries (1-20)
-- ============================================================================

-- Assignment 3 - Queries
-- Prerequisite: Run Assignment_3_schema_and_data.sql first.

USE assignment3_db;

-- 1. List all employees' name, their salary, phone numbers who are working in Production-I ordered by basic salary.
SELECT e.EName, e.Basic, (e.Basic + e.GradePay) AS TotalSalary, e.PhoneNo
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.DeptID = d.DeptID
WHERE d.DeptName = 'Production-I'
ORDER BY e.Basic;

-- 2. Display the name of employee who is the boss of the entire system.
SELECT EName
FROM EMPLOYEE
WHERE BossID IS NULL OR BossID = '---';

-- 3. Display Project name and no. of employees working under it.
-- LEFT JOIN ensures projects with 0 employees are still shown.
SELECT p.ProjName, COUNT(ep.EmpID) AS NoOfEmployees
FROM PROJECT p
LEFT JOIN EMPLOYEE_PROJECT ep ON p.ProjID = ep.ProjID
GROUP BY p.ProjID, p.ProjName;

-- 4. Display the Employee name and no. of employees working under them.
-- Self-join matches each manager (b) with their subordinates (e).
SELECT b.EName AS ManagerName, COUNT(e.EmpID) AS SubordinatesCount
FROM EMPLOYEE b
JOIN EMPLOYEE e ON b.EmpID = e.BossID
GROUP BY b.EmpID, b.EName;

-- 5. List employees' name who are principal investigator of at least two Projects.
SELECT e.EName
FROM EMPLOYEE e
JOIN PROJECT p ON e.EmpID = p.PrinInvstID
GROUP BY e.EmpID, e.EName
HAVING COUNT(p.ProjID) >= 2;

-- 6. Display the name of all employees who don't have any dependent.
SELECT EName
FROM EMPLOYEE
WHERE EmpID NOT IN (SELECT DISTINCT EmpID FROM DEPENDENT);

-- 7. List the department names and sum of cost of all projects running under it.
SELECT d.DeptName, SUM(p.CostOfProj) AS TotalRunningCost
FROM DEPARTMENT d
LEFT JOIN PROJECT p ON d.DeptID = p.DeptID AND p.Status = 'Running'
GROUP BY d.DeptID, d.DeptName;

-- 8. List all department names, their location and their HOD's name.
SELECT d.DeptName, d.Location, e.EName AS HOD_Name
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.HOD = e.EmpID;

-- 9. List the name of all employees who are HOD of different departments, their dependents and relationship.
SELECT e.EName, dep.DepName, dep.Relation
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.HOD = e.EmpID
LEFT JOIN DEPENDENT dep ON e.EmpID = dep.EmpID;

-- 10. List the names of all the employees who are not associated with any project.
SELECT EName
FROM EMPLOYEE
WHERE EmpID NOT IN (SELECT DISTINCT EmpID FROM EMPLOYEE_PROJECT);

-- 11. List the names of all the employees, their boss name and department name where they work.
SELECT e.EName AS Employee, b.EName AS Boss, d.DeptName
FROM EMPLOYEE e
LEFT JOIN EMPLOYEE b ON e.BossID = b.EmpID
JOIN DEPARTMENT d ON e.DeptID = d.DeptID;

-- 12. List principal investigators, their project name, funding agency, cost and status.
SELECT e.EName, p.ProjName, p.FundingAgency, p.CostOfProj, p.Status
FROM EMPLOYEE e
JOIN PROJECT p ON e.EmpID = p.PrinInvstID;

-- 13. List employees working in Project 1 who joined later than the project start date.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 1' AND ep.DateOfJoin > p.DateOfStart;

-- 14. List employees working in Project 2 who joined on the same date when the project starts.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 2' AND ep.DateOfJoin = p.DateOfStart;

-- 15. List employees working in Project 3 who don't belong to the same department.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 3' AND e.DeptID <> p.DeptID;

-- 16. Display the name of Employee and dependent's name whose surname is 'Pati'.
SELECT e.EName, d.DepName
FROM EMPLOYEE e
JOIN DEPENDENT d ON e.EmpID = d.EmpID
WHERE e.EName LIKE '%Pati' AND d.DepName LIKE '%Pati';

-- 17. Display employee and dependent with phone number where dependent's phone starts with 98.
SELECT e.EName, d.DepName, d.PhoneNo
FROM EMPLOYEE e
JOIN DEPENDENT d ON e.EmpID = d.EmpID
WHERE d.PhoneNo LIKE '98%';

-- 18. Display all employees and their Father's name or Mother's name (if records are available).
SELECT e.EName, d.DepName, d.Relation
FROM EMPLOYEE e
LEFT JOIN DEPENDENT d
  ON e.EmpID = d.EmpID AND d.Relation IN ('FATHER', 'MOTHER');

-- 19. Update/Change the location of department to 'South Block' where 'P.K. Patra' works.
UPDATE DEPARTMENT
SET Location = 'South Block'
WHERE DeptID = (SELECT DeptID FROM EMPLOYEE WHERE EName = 'P.K. Patra');
SELECT * FROM DEPARTMENT;

-- 20. Add 200 extra to all 'Jr. Manager' who work in a department whose HOD is 'B.P. Nag'.
-- Note: MySQL does not allow updating EMPLOYEE while selecting from EMPLOYEE in a WHERE subquery.
-- Using a JOIN is the simplest standard MySQL way to update based on another row in EMPLOYEE.
UPDATE EMPLOYEE e
JOIN DEPARTMENT d ON e.DeptID = d.DeptID
JOIN EMPLOYEE h ON d.HOD = h.EmpID
SET e.Basic = e.Basic + 200
WHERE e.Specialization = 'Jr. Manager'
  AND h.EName = 'B.P. Nag';
SELECT EmpID, EName, Specialization, Basic FROM EMPLOYEE WHERE Specialization = 'Jr. Manager';
