-- Assignment_3 - Question 14
USE assignment3_db;

-- 14. List employees working in Project 2 who joined on the same date when the project starts.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 2' AND ep.DateOfJoin = p.DateOfStart;
