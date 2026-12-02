-- Assignment_3 - Question 17
USE assignment3_db;

-- 17. Display employee and dependent with phone number where dependent's phone starts with 98.
SELECT e.EName, d.DepName, d.PhoneNo
FROM EMPLOYEE e
JOIN DEPENDENT d ON e.EmpID = d.EmpID
WHERE d.PhoneNo LIKE '98%';
