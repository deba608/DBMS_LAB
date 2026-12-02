-- Assignment_3 - Question 20
USE assignment3_db;

-- 20. Add 200 extra to all 'Jr. Manager' who work in a department whose HOD is 'B.P. Nag'.
-- Note: MySQL does not allow updating EMPLOYEE while selecting from EMPLOYEE in a WHERE subquery.
-- Using a JOIN is the simplest standard MySQL way to update based on another row in EMPLOYEE.
UPDATE EMPLOYEE e
JOIN DEPARTMENT d ON e.DeptID = d.DeptID
JOIN EMPLOYEE h ON d.HOD = h.EmpID
SET e.Basic = e.Basic + 200
WHERE e.Specialization = 'Jr. Manager'
  AND h.EName = 'B.P. Nag';
SELECT EmpID, EName, Specialization, Basic FROM EMPLOYEE WHERE Specialization = 'Jr. Manager';
