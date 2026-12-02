-- Assignment_2 - Question 14
USE assignment2_db;

-- 14. Find the maker of the color printer with the lowest price.
SELECT DISTINCT Product.maker
FROM Product, Printer
WHERE Product.model = Printer.model
  AND Printer.colour = 'true'
  AND Printer.price = (SELECT MIN(price) FROM Printer WHERE colour = 'true');
