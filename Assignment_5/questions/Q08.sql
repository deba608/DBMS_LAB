-- Assignment_5 - Question 8
USE assignment3_db;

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
