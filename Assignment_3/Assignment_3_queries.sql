-- Assignment 3 - Queries
-- Prerequisite: Run Assignment_3_schema_and_data.sql first.

USE assignment3_db;

-- 1. List all employees' name, their salary, phone numbers who are working in Production-I ordered by basic salary.
SELECT e.EName, e.Basic, (e.Basic + e.GradePay) AS TotalSalary, e.PhoneNo
FROM EMPLOYEE e
JOIN DEPARTMENT d ON e.DeptID = d.DeptID
WHERE d.DeptName = 'Production-I'
ORDER BY e.Basic;

-- 2. Display the name of employee who is the boss of the entire system.
SELECT EName
FROM EMPLOYEE
WHERE BossID IS NULL OR BossID = '---';

-- 3. Display Project name and no. of employees working under it.
-- LEFT JOIN ensures projects with 0 employees are still shown.
SELECT p.ProjName, COUNT(ep.EmpID) AS NoOfEmployees
FROM PROJECT p
LEFT JOIN EMPLOYEE_PROJECT ep ON p.ProjID = ep.ProjID
GROUP BY p.ProjID, p.ProjName;

-- 4. Display the Employee name and no. of employees working under them.
-- Self-join matches each manager (b) with their subordinates (e).
SELECT b.EName AS ManagerName, COUNT(e.EmpID) AS SubordinatesCount
FROM EMPLOYEE b
JOIN EMPLOYEE e ON b.EmpID = e.BossID
GROUP BY b.EmpID, b.EName;

-- 5. List employees' name who are principal investigator of at least two Projects.
SELECT e.EName
FROM EMPLOYEE e
JOIN PROJECT p ON e.EmpID = p.PrinInvstID
GROUP BY e.EmpID, e.EName
HAVING COUNT(p.ProjID) >= 2;

-- 6. Display the name of all employees who don't have any dependent.
SELECT EName
FROM EMPLOYEE
WHERE EmpID NOT IN (SELECT DISTINCT EmpID FROM DEPENDENT);

-- 7. List the department names and sum of cost of all projects running under it.
SELECT d.DeptName, SUM(p.CostOfProj) AS TotalRunningCost
FROM DEPARTMENT d
LEFT JOIN PROJECT p ON d.DeptID = p.DeptID AND p.Status = 'Running'
GROUP BY d.DeptID, d.DeptName;

-- 8. List all department names, their location and their HOD's name.
SELECT d.DeptName, d.Location, e.EName AS HOD_Name
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.HOD = e.EmpID;

-- 9. List the name of all employees who are HOD of different departments, their dependents and relationship.
SELECT e.EName, dep.DepName, dep.Relation
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.HOD = e.EmpID
LEFT JOIN DEPENDENT dep ON e.EmpID = dep.EmpID;

-- 10. List the names of all the employees who are not associated with any project.
SELECT EName
FROM EMPLOYEE
WHERE EmpID NOT IN (SELECT DISTINCT EmpID FROM EMPLOYEE_PROJECT);

-- 11. List the names of all the employees, their boss name and department name where they work.
SELECT e.EName AS Employee, b.EName AS Boss, d.DeptName
FROM EMPLOYEE e
LEFT JOIN EMPLOYEE b ON e.BossID = b.EmpID
JOIN DEPARTMENT d ON e.DeptID = d.DeptID;

-- 12. List principal investigators, their project name, funding agency, cost and status.
SELECT e.EName, p.ProjName, p.FundingAgency, p.CostOfProj, p.Status
FROM EMPLOYEE e
JOIN PROJECT p ON e.EmpID = p.PrinInvstID;

-- 13. List employees working in Project 1 who joined later than the project start date.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 1' AND ep.DateOfJoin > p.DateOfStart;

-- 14. List employees working in Project 2 who joined on the same date when the project starts.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 2' AND ep.DateOfJoin = p.DateOfStart;

-- 15. List employees working in Project 3 who don't belong to the same department.
SELECT e.EName
FROM EMPLOYEE e
JOIN EMPLOYEE_PROJECT ep ON e.EmpID = ep.EmpID
JOIN PROJECT p ON ep.ProjID = p.ProjID
WHERE p.ProjName = 'Project 3' AND e.DeptID <> p.DeptID;

-- 16. Display the name of Employee and dependent's name whose surname is 'Pati'.
SELECT e.EName, d.DepName
FROM EMPLOYEE e
JOIN DEPENDENT d ON e.EmpID = d.EmpID
WHERE e.EName LIKE '%Pati' AND d.DepName LIKE '%Pati';

-- 17. Display employee and dependent with phone number where dependent's phone starts with 98.
SELECT e.EName, d.DepName, d.PhoneNo
FROM EMPLOYEE e
JOIN DEPENDENT d ON e.EmpID = d.EmpID
WHERE d.PhoneNo LIKE '98%';

-- 18. Display all employees and their Father's name or Mother's name (if records are available).
SELECT e.EName, d.DepName, d.Relation
FROM EMPLOYEE e
LEFT JOIN DEPENDENT d
  ON e.EmpID = d.EmpID AND d.Relation IN ('FATHER', 'MOTHER');

-- 19. Update/Change the location of department to 'South Block' where 'P.K. Patra' works.
UPDATE DEPARTMENT
SET Location = 'South Block'
WHERE DeptID = (SELECT DeptID FROM EMPLOYEE WHERE EName = 'P.K. Patra');
SELECT * FROM DEPARTMENT;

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
