-- Assignment_3 - Question 5
USE assignment3_db;

-- 5. List employees' name who are principal investigator of at least two Projects.
SELECT e.EName
FROM EMPLOYEE e
JOIN PROJECT p ON e.EmpID = p.PrinInvstID
GROUP BY e.EmpID, e.EName
HAVING COUNT(p.ProjID) >= 2;
