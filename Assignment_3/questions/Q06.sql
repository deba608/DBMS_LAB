-- Assignment_3 - Question 6
USE assignment3_db;

-- 6. Display the name of all employees who don't have any dependent.
SELECT EName
FROM EMPLOYEE
WHERE EmpID NOT IN (SELECT DISTINCT EmpID FROM DEPENDENT);
