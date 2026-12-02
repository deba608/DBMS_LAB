-- Assignment_2 - Question 10
USE assignment2_db;

-- 10. Find the average speed of laptops costing over 2000.
SELECT AVG(speed) AS avg_laptop_speed
FROM Laptop
WHERE price > 2000;
