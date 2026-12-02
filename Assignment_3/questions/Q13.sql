-- Assignment_3 - Question 13
USE assignment3_db;

-- 13. List employees working in Project 1 who joined later than the project start date.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 1' AND ep.DateOfJoin > p.DateOfStart;
