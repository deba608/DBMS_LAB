-- Assignment_5 - Question 1
USE assignment3_db;

-- 1. Change the boss of "R. K. Pati" from "A. Nanda" to "D.K. Mahallik" ('D. K. Mallick').
-- Note: MySQL does not allow selecting directly from EMPLOYEE inside UPDATE EMPLOYEE.
-- Wrapping the subquery in a temporary derived table (AS t) works in all MySQL versions.
UPDATE EMPLOYEE
SET BossID = (SELECT EmpID FROM (SELECT EmpID FROM EMPLOYEE WHERE EName = 'D. K. Mallick') AS t)
WHERE EName = 'R. K Pati';
SELECT EmpID, EName, BossID FROM EMPLOYEE WHERE EName = 'R. K Pati';
