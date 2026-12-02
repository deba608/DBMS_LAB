-- Assignment_5 - Question 3
USE assignment3_db;

-- 3. Update the basic salary of the boss of the company by 15%.
UPDATE EMPLOYEE
SET Basic = Basic * 1.15
WHERE BossID IS NULL OR BossID = '---';
SELECT EmpID, EName, BossID, Basic FROM EMPLOYEE WHERE BossID IS NULL OR BossID = '---';
