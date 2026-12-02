-- Assignment_5 - Question 5
USE assignment3_db;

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
