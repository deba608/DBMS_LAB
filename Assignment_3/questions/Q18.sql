-- Assignment_3 - Question 18
USE assignment3_db;

-- 18. Display all employees and their Father's name or Mother's name (if records are available).
SELECT e.EName, d.DepName, d.Relation
FROM EMPLOYEE e
LEFT JOIN DEPENDENT d
  ON e.EmpID = d.EmpID AND d.Relation IN ('FATHER', 'MOTHER');
