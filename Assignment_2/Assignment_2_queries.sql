-- Assignment 2 (MySQL 8.x syntax)
-- Schema:
--   Product (maker, model, type)
--   Pc      (model, speed, ram, hd, rd, price)
--   Laptop  (model, speed, ram, hd, screen, price)
--   Printer (model, colour, type, price)

CREATE DATABASE IF NOT EXISTS assignment2_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE assignment2_db;

CREATE TABLE IF NOT EXISTS Product (
  maker VARCHAR(20),
  model VARCHAR(20) PRIMARY KEY,
  type  VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Pc (
  model VARCHAR(20) PRIMARY KEY,
  speed DECIMAL(5,2),
  ram   INT,
  hd    INT,
  rd    VARCHAR(10),
  price DECIMAL(10,2),
  CONSTRAINT fk_pc_prod FOREIGN KEY (model) REFERENCES Product(model)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Laptop (
  model  VARCHAR(20) PRIMARY KEY,
  speed  DECIMAL(5,2),
  ram    INT,
  hd     INT,
  screen DECIMAL(4,1),
  price  DECIMAL(10,2),
  CONSTRAINT fk_laptop_prod FOREIGN KEY (model) REFERENCES Product(model)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Printer (
  model  VARCHAR(20) PRIMARY KEY,
  colour VARCHAR(10),
  type   VARCHAR(20),
  price  DECIMAL(10,2),
  CONSTRAINT fk_printer_prod FOREIGN KEY (model) REFERENCES Product(model)
) ENGINE=InnoDB;

-- 1. Find the model number, speed and hard disk size for all PCs whose price is under 12000.
SELECT model, speed, hd
FROM Pc
WHERE price < 12000;

-- 2. Find the products costing more than 2000.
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
SELECT p.maker, l.speed
FROM Product p
JOIN Laptop l ON p.model = l.model
WHERE l.hd >= 30;

-- 7. Find the model number and price of all products made by manufacturers.
SELECT p.maker, p.model, pc.price FROM Product p JOIN Pc pc ON p.model = pc.model
UNION
SELECT p.maker, p.model, l.price  FROM Product p JOIN Laptop l ON p.model = l.model
UNION
SELECT p.maker, p.model, pr.price FROM Product p JOIN Printer pr ON p.model = pr.model;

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
SELECT *
FROM Laptop
WHERE speed < ALL (SELECT speed FROM Pc);

-- 14. Find the maker of the color printer with the lowest price.
SELECT DISTINCT p.maker
FROM Product p
JOIN Printer pr ON p.model = pr.model
WHERE pr.colour = 'true'
  AND pr.price = (SELECT MIN(price) FROM Printer WHERE colour = 'true');
