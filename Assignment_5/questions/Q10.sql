-- Assignment_5 - Question 10
USE assignment3_db;

-- 10. Increase Basic of Manager specialization by 5%, decrease Officer specialization by 2%.
UPDATE EMPLOYEE
SET Basic = Basic * 1.05
WHERE Specialization LIKE '%Manager%';

UPDATE EMPLOYEE
SET Basic = Basic * 0.98
WHERE Specialization LIKE '%Officer%' OR Specialization LIKE '%Offcr.%';

SELECT EmpID, EName, Specialization, Basic FROM EMPLOYEE;
