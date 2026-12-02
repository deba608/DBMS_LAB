-- Assignment_3 - Question 10
USE assignment3_db;

-- 10. List the names of all the employees who are not associated with any project.
SELECT EName
FROM EMPLOYEE
WHERE EmpID NOT IN (SELECT DISTINCT EmpID FROM EMPLOYEE_PROJECT);
