-- Assignment_5 - Question 2
USE assignment3_db;

-- 2. Update the basic salary of all employees of "Design" department by raising it by 10%.
UPDATE EMPLOYEE
SET Basic = Basic * 1.10
WHERE DeptID = (SELECT DeptID FROM DEPARTMENT WHERE DeptName = 'Design');
