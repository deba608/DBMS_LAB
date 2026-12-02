-- Assignment_3 - Question 4
USE assignment3_db;

-- 4. Display the Employee name and no. of employees working under them.
-- Self-join matches each manager (b) with their subordinates (e).
SELECT b.EName AS ManagerName, COUNT(e.EmpID) AS SubordinatesCount
FROM EMPLOYEE b
JOIN EMPLOYEE e ON b.EmpID = e.BossID
GROUP BY b.EmpID, b.EName;
