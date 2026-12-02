-- Assignment_3 - Question 11
USE assignment3_db;

-- 11. List the names of all the employees, their boss name and department name where they work.
SELECT e.EName AS Employee, b.EName AS Boss, d.DeptName
FROM EMPLOYEE e
LEFT JOIN EMPLOYEE b ON e.BossID = b.EmpID
JOIN DEPARTMENT d ON e.DeptID = d.DeptID;
