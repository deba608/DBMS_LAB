-- Assignment_2 - Question 13
USE assignment2_db;

-- 13. Find the laptops whose speed is slower than that of any PC.
-- ALL checks that the laptop speed is slower than every PC speed.
SELECT *
FROM Laptop
WHERE speed < ALL (SELECT speed FROM Pc);
