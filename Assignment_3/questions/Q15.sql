-- Assignment_3 - Question 15
USE assignment3_db;

-- 15. List employees working in Project 3 who don't belong to the same department.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 3' AND e.DeptID <> p.DeptID;
