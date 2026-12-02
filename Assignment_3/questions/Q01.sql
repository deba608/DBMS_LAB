-- Assignment_3 - Question 1
USE assignment3_db;

-- 1. List all employees' name, their salary, phone numbers who are working in Production-I ordered by basic salary.
SELECT e.EName, e.Basic, (e.Basic + e.GradePay) AS TotalSalary, e.PhoneNo
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.DeptID = d.DeptID
WHERE d.DeptName = 'Production-I'
ORDER BY e.Basic;
