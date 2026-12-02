-- Assignment_2 - Question 8
USE assignment2_db;

-- 8. Find those manufacturers that sell laptops but not PCs.
SELECT DISTINCT maker
FROM Product
WHERE type = 'Laptop'
  AND maker NOT IN (SELECT maker FROM Product WHERE type = 'PC');
