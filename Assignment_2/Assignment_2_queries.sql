-- Assignment 2: Basic SQL Queries
-- Schema: Product, Pc, Laptop, Printer
-- Note: Run "USE your_database;" first if you have not selected a database yet.

-- Create tables with matching Primary Key (model) and Foreign Key (model) types
CREATE TABLE Product (
  maker VARCHAR(20),
  model VARCHAR(20) PRIMARY KEY,
  type  VARCHAR(20)
);

CREATE TABLE Pc (
  model VARCHAR(20) PRIMARY KEY,
  speed DECIMAL(5,2),
  ram   INT,
  hd    INT,
  rd    VARCHAR(10),
  price DECIMAL(10,2),
  FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE Laptop (
  model  VARCHAR(20) PRIMARY KEY,
  speed  DECIMAL(5,2),
  ram    INT,
  hd     INT,
  screen DECIMAL(4,1),
  price  DECIMAL(10,2),
  FOREIGN KEY (model) REFERENCES Product(model)
);

CREATE TABLE Printer (
  model  VARCHAR(20) PRIMARY KEY,
  colour VARCHAR(10),
  type   VARCHAR(20),
  price  DECIMAL(10,2),
  FOREIGN KEY (model) REFERENCES Product(model)
);

-- 1. Find the model number, speed and hard disk size for all PCs whose price is under 12000.
SELECT model, speed, hd
FROM Pc
WHERE price < 12000;

-- 2. Find the products costing more than 2000.
-- Combines matching columns from Pc, Laptop, and Printer using UNION.
SELECT model, price FROM Pc WHERE price > 2000
UNION
SELECT model, price FROM Laptop WHERE price > 2000
UNION
SELECT model, price FROM Printer WHERE price > 2000;

-- 3. Find the manufacturers of printers.
SELECT DISTINCT maker
FROM Product
WHERE type = 'Printer';

-- 4. Find the model number, memory size and screen size for laptops costing more than 2000.
SELECT model, ram, screen
FROM Laptop
WHERE price > 2000;

-- 5. Find the model number, speed and hard-disk size for PCs with 12x or 16x DVD and price < 2000.
SELECT model, speed, hd
FROM Pc
WHERE rd IN ('12x', '16x') AND price < 2000;

-- 6. Give the manufacturer and speed of laptops with a hard disk of at least 30 GB.
SELECT Product.maker, Laptop.speed
FROM Product, Laptop
WHERE Product.model = Laptop.model
  AND Laptop.hd >= 30;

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

-- 8. Find those manufacturers that sell laptops but not PCs.
SELECT DISTINCT maker
FROM Product
WHERE type = 'Laptop'
  AND maker NOT IN (SELECT maker FROM Product WHERE type = 'PC');

-- 9. Find the average speed of PCs.
SELECT AVG(speed) AS avg_pc_speed
FROM Pc;

-- 10. Find the average speed of laptops costing over 2000.
SELECT AVG(speed) AS avg_laptop_speed
FROM Laptop
WHERE price > 2000;

-- 11. Find the model number, speed and hard disk size for all PCs whose price is under 1200.
SELECT model, speed, hd
FROM Pc
WHERE price < 1200;

-- 12. Find the printer with the highest price.
SELECT *
FROM Printer
WHERE price = (SELECT MAX(price) FROM Printer);

-- 13. Find the laptops whose speed is slower than that of any PC.
-- ALL checks that the laptop speed is slower than every PC speed.
SELECT *
FROM Laptop
WHERE speed < ALL (SELECT speed FROM Pc);

-- 14. Find the maker of the color printer with the lowest price.
SELECT DISTINCT Product.maker
FROM Product, Printer
WHERE Product.model = Printer.model
  AND Printer.colour = 'true'
  AND Printer.price = (SELECT MIN(price) FROM Printer WHERE colour = 'true');
