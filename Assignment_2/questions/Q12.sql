-- Assignment_2 - Question 12
USE assignment2_db;

-- 12. Find the printer with the highest price.
SELECT *
FROM Printer
WHERE price = (SELECT MAX(price) FROM Printer);
