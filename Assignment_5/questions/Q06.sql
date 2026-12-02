-- Assignment_5 - Question 6
USE assignment3_db;

-- 6. Add dependent information of "K.K. Till" (using INSERT since E012 has no existing dependents).
INSERT INTO DEPENDENT (DepID, EmpID, DepName, Relation, PhoneNo)
VALUES
  ('DEP01', 'E012', 'J. K. Till', 'BROTHER', '9861020380'),
  ('DEP02', 'E012', 'N.M. Till',  'MOTHER',  NULL);
SELECT * FROM DEPENDENT WHERE EmpID = 'E012';
