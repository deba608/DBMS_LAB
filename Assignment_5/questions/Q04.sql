-- Assignment_5 - Question 4
USE assignment3_db;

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
