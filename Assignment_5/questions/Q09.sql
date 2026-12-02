-- Assignment_5 - Question 9
USE assignment3_db;

-- 9. Add extra 10% to Basic and 30% to GradePay of Finance Officer.
UPDATE EMPLOYEE
SET Basic    = Basic * 1.10,
    GradePay = GradePay * 1.30
WHERE Specialization = 'Finance Offcr.';
SELECT EmpID, EName, Specialization, Basic, GradePay
FROM EMPLOYEE
WHERE Specialization = 'Finance Offcr.';
