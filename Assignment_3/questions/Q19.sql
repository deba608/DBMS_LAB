-- Assignment_3 - Question 19
USE assignment3_db;

-- 19. Update/Change the location of department to 'South Block' where 'P.K. Patra' works.
UPDATE DEPARTMENT
SET Location = 'South Block'
WHERE DeptID = (SELECT DeptID FROM EMPLOYEE WHERE EName = 'P.K. Patra');
SELECT * FROM DEPARTMENT;
