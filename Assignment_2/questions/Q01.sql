-- Assignment_2 - Question 1
USE assignment2_db;

-- 1. Find the model number, speed and hard disk size for all PCs whose price is under 12000.
SELECT model, speed, hd
FROM Pc
WHERE price < 12000;
