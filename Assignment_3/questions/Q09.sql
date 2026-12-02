-- Assignment_3 - Question 9
USE assignment3_db;

-- 9. List the name of all employees who are HOD of different departments, their dependents and relationship.
SELECT e.EName, dep.DepName, dep.Relation
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.HOD = e.EmpID
LEFT JOIN DEPENDENT dep ON e.EmpID = dep.EmpID;
