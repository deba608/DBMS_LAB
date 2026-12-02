-- Assignment_2 - Question 11
USE assignment2_db;

-- 11. Find the model number, speed and hard disk size for all PCs whose price is under 1200.
SELECT model, speed, hd
FROM Pc
WHERE price < 1200;
