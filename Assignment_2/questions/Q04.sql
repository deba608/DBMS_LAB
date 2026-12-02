-- Assignment_2 - Question 4
USE assignment2_db;

-- 4. Find the model number, memory size and screen size for laptops costing more than 2000.
SELECT model, ram, screen
FROM Laptop
WHERE price > 2000;
