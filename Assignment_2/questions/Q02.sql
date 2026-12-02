-- Assignment_2 - Question 2
USE assignment2_db;

-- 2. Find the products costing more than 2000.
-- Combines matching columns from Pc, Laptop, and Printer using UNION.
SELECT model, price FROM Pc WHERE price > 2000
UNION
SELECT model, price FROM Laptop WHERE price > 2000
UNION
SELECT model, price FROM Printer WHERE price > 2000;
