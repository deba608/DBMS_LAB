-- Assignment_3 - Question 7
USE assignment3_db;

-- 7. List the department names and sum of cost of all projects running under it.
SELECT d.DeptName, SUM(p.CostOfProj) AS TotalRunningCost
FROM DEPARTMENT d
LEFT JOIN PROJECT p ON d.DeptID = p.DeptID AND p.Status = 'Running'
GROUP BY d.DeptID, d.DeptName;
