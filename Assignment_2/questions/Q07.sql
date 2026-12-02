-- Assignment_2 - Question 7
USE assignment2_db;

-- 7. Find the model number and price of all products made by manufacturers.
SELECT Product.maker, Product.model, Pc.price
FROM Product, Pc
WHERE Product.model = Pc.model
UNION
SELECT Product.maker, Product.model, Laptop.price
FROM Product, Laptop
WHERE Product.model = Laptop.model
UNION
SELECT Product.maker, Product.model, Printer.price
FROM Product, Printer
WHERE Product.model = Printer.model;
