-- Assignment_3 - Question 8
USE assignment3_db;

-- 8. List all department names, their location and their HOD's name.
SELECT d.DeptName, d.Location, e.EName AS HOD_Name
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.HOD = e.EmpID;
