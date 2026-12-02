-- Assignment_5 - Question 7
USE assignment3_db;

-- 7. Remove all related people from the project whose status is "Complete" / "Completed".
DELETE FROM EMPLOYEE_PROJECT
WHERE ProjID IN (
  SELECT ProjID FROM PROJECT WHERE Status IN ('Complete', 'Completed')
);
SELECT * FROM EMPLOYEE_PROJECT;
