-- Assignment_2 - Question 5
USE assignment2_db;

-- 5. Find the model number, speed and hard-disk size for PCs with 12x or 16x DVD and price < 2000.
SELECT model, speed, hd
FROM Pc
WHERE rd IN ('12x', '16x') AND price < 2000;
