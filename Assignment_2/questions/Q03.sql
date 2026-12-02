-- Assignment_2 - Question 3
USE assignment2_db;

-- 3. Find the manufacturers of printers.
SELECT DISTINCT maker
FROM Product
WHERE type = 'Printer';
