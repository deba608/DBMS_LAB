-- Assignment 5 - Basic DML (INSERT, UPDATE, DELETE)
-- Prerequisite: Run Assignment_3_schema_and_data.sql first.

USE assignment3_db;

-- 1. Change the boss of "R. K. Pati" from "A. Nanda" to "D.K. Mahallik" ('D. K. Mallick').
-- Note: MySQL does not allow selecting directly from EMPLOYEE inside UPDATE EMPLOYEE.
-- Wrapping the subquery in a temporary derived table (AS t) works in all MySQL versions.
UPDATE EMPLOYEE
SET BossID = (SELECT EmpID FROM (SELECT EmpID FROM EMPLOYEE WHERE EName = 'D. K. Mallick') AS t)
WHERE EName = 'R. K Pati';
SELECT EmpID, EName, BossID FROM EMPLOYEE WHERE EName = 'R. K Pati';

-- 2. Update the basic salary of all employees of "Design" department by raising it by 10%.
UPDATE EMPLOYEE
SET Basic = Basic * 1.10
WHERE DeptID = (SELECT DeptID FROM DEPARTMENT WHERE DeptName = 'Design');
SELECT EmpID, EName, DeptID, Basic FROM EMPLOYEE WHERE DeptID = 'D02';

-- 3. Update the basic salary of the boss of the company by 15%.
UPDATE EMPLOYEE
SET Basic = Basic * 1.15
WHERE BossID IS NULL OR BossID = '---';
SELECT EmpID, EName, BossID, Basic FROM EMPLOYEE WHERE BossID IS NULL OR BossID = '---';

-- 4. Update the basic salary raised by 4% for all employees who work in "Project 1".
UPDATE EMPLOYEE
SET Basic = Basic * 1.04
WHERE EmpID IN (
  SELECT ep.EmpID
  FROM EMPLOYEE_PROJECT ep
  JOIN PROJECT p ON ep.ProjID = p.ProjID
  WHERE p.ProjName = 'Project 1'
);
SELECT e.EmpID, e.EName, e.Basic
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
WHERE ep.ProjID = 'P001';

-- 5. Update "Project 6" and add "A. Bag" and "K.K.Till".
UPDATE PROJECT
SET FundingAgency = 'B.K.Traders',
    Status        = 'Running',
    DateOfStart   = '2014-10-10'
WHERE ProjName = 'Project 6';

INSERT INTO EMPLOYEE_PROJECT (EmpID, ProjID, DateOfJoin)
SELECT e.EmpID, p.ProjID, p.DateOfStart
FROM EMPLOYEE e, PROJECT p
WHERE e.EName = 'A. Bag' AND p.ProjName = 'Project 6';

INSERT INTO EMPLOYEE_PROJECT (EmpID, ProjID, DateOfJoin)
SELECT e.EmpID, p.ProjID, '2014-12-12'
FROM EMPLOYEE e, PROJECT p
WHERE e.EName = 'K.K Till' AND p.ProjName = 'Project 6';

SELECT * FROM PROJECT WHERE ProjName = 'Project 6';
SELECT * FROM EMPLOYEE_PROJECT WHERE ProjID = 'P006';

-- 6. Add dependent information of "K.K. Till" (using INSERT since E012 has no existing dependents).
INSERT INTO DEPENDENT (DepID, EmpID, DepName, Relation, PhoneNo)
VALUES
  ('DEP01', 'E012', 'J. K. Till', 'BROTHER', '9861020380'),
  ('DEP02', 'E012', 'N.M. Till',  'MOTHER',  NULL);
SELECT * FROM DEPENDENT WHERE EmpID = 'E012';

-- 7. Remove all related people from the project whose status is "Complete" / "Completed".
DELETE FROM EMPLOYEE_PROJECT
WHERE ProjID IN (
  SELECT ProjID FROM PROJECT WHERE Status IN ('Complete', 'Completed')
);
SELECT * FROM EMPLOYEE_PROJECT;

-- 8. Open new department "Sales" at "North Block", shift "B.P.Nag" as HOD, and add two personnel + dependents.
-- Note: 93398250013 and 93398250014 are 11 digits, which fits VARCHAR(15) in our schema.
INSERT INTO DEPARTMENT (DeptID, DeptName, Location, HOD)
VALUES ('D05', 'Sales', 'North Block', 'E006');

UPDATE EMPLOYEE SET DeptID = 'D05' WHERE EmpID = 'E006';

INSERT INTO EMPLOYEE (EmpID, EName, BossID, DeptID, Basic, GradePay, Specialization, PhoneNo)
VALUES
  ('E013', 'P. Shyam', 'E006', 'D05', 20000, 11000, 'Sales executive',   '93398250013'),
  ('E014', 'S. Reddy', 'E006', 'D05', 15000, 10000, 'Executive officer', '93398250014');

INSERT INTO DEPENDENT (DepID, EmpID, DepName, Relation, PhoneNo)
VALUES
  ('DEP01', 'E013', 'P. Kamala', 'WIFE',   '9861088766'),
  ('DEP01', 'E014', 'S. Reddy',  'FATHER', '9431055666'),
  ('DEP02', 'E014', 'S. Reddy',  'MOTHER', '9431055777');

SELECT * FROM DEPARTMENT;
SELECT * FROM EMPLOYEE WHERE DeptID = 'D05';
SELECT * FROM DEPENDENT WHERE EmpID IN ('E013', 'E014');

-- 9. Add extra 10% to Basic and 30% to GradePay of Finance Officer.
UPDATE EMPLOYEE
SET Basic    = Basic * 1.10,
    GradePay = GradePay * 1.30
WHERE Specialization = 'Finance Offcr.';
SELECT EmpID, EName, Specialization, Basic, GradePay
FROM EMPLOYEE
WHERE Specialization = 'Finance Offcr.';

-- 10. Increase Basic of Manager specialization by 5%, decrease Officer specialization by 2%.
UPDATE EMPLOYEE
SET Basic = Basic * 1.05
WHERE Specialization LIKE '%Manager%';

UPDATE EMPLOYEE
SET Basic = Basic * 0.98
WHERE Specialization LIKE '%Officer%' OR Specialization LIKE '%Offcr.%';

SELECT EmpID, EName, Specialization, Basic FROM EMPLOYEE;
