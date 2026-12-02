-- Assignment_2 - Question 6
USE assignment2_db;

-- 6. Give the manufacturer and speed of laptops with a hard disk of at least 30 GB.
SELECT Product.maker, Laptop.speed
FROM Product, Laptop
WHERE Product.model = Laptop.model
  AND Laptop.hd >= 30;
