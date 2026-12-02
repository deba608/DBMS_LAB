-- Assignment_3 - Question 3
USE assignment3_db;

-- 3. Display Project name and no. of employees working under it.
-- LEFT JOIN ensures projects with 0 employees are still shown.
SELECT p.ProjName, COUNT(ep.EmpID) AS NoOfEmployees
FROM PROJECT p
LEFT JOIN EMPLOYEE_PROJECT ep ON p.ProjID = ep.ProjID
GROUP BY p.ProjID, p.ProjName;
