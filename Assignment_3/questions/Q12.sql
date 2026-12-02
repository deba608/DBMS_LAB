-- Assignment_3 - Question 12
USE assignment3_db;

-- 12. List principal investigators, their project name, funding agency, cost and status.
SELECT e.EName, p.ProjName, p.FundingAgency, p.CostOfProj, p.Status
FROM EMPLOYEE e
JOIN PROJECT p ON e.EmpID = p.PrinInvstID;
