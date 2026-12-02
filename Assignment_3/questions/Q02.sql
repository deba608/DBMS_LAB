-- Assignment_3 - Question 2
USE assignment3_db;

-- 2. Display the name of employee who is the boss of the entire system.
SELECT EName
FROM EMPLOYEE
WHERE BossID IS NULL OR BossID = '---';
