-- Assignment_3 - Question 16
USE assignment3_db;

-- 16. Display the name of Employee and dependent's name whose surname is 'Pati'.
SELECT e.EName, d.DepName
FROM EMPLOYEE e
JOIN DEPENDENT d ON e.EmpID = d.EmpID
WHERE e.EName LIKE '%Pati' AND d.DepName LIKE '%Pati';
