-- Assignment 1 - Q3: Exercise on retrieving record from table
-- Prerequisite: Run Q1_create_tables.sql and Q2_insert_data.sql first.

USE assignment1_db;

-- a) Find out the names of all the clients.
SELECT Name
FROM Client_Master;

-- b) Retrieve the entire contents of the Client_Master table.
SELECT *
FROM Client_Master;

-- c) Retrieve the list of names, city and the state of all the clients.
SELECT Name, City, State
FROM Client_Master;

-- d) List the various products available from the Product_Master table.
SELECT Product_no, Description, Unit_measure, Sell_price
FROM Product_Master;

-- e) List all the clients who are located in SBP.
-- NOTE: Client_Master stores 'Sambalpur' (not 'SBP'), so WHERE City = 'SBP' returns 0 rows.
SELECT *
FROM Client_Master
WHERE City = 'SBP';

-- Corrected query matching the stored data ('Sambalpur'):
SELECT *
FROM Client_Master
WHERE City = 'Sambalpur';

-- f) Find the names of salesmen who have a salary equals or more than Rs.3000.
SELECT Sales_man_name
FROM Salesman_Master
WHERE Sal_amt >= 3000;
