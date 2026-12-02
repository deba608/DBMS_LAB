-- Assignment 1 (Merged: Q1 + Q2 + Q3)

-- ============================================================================
-- Q1: Create tables Client_Master, Product_Master, and Salesman_Master
-- ============================================================================
CREATE DATABASE IF NOT EXISTS assignment1_db;
USE assignment1_db;

CREATE TABLE Client_Master (
  Client_no  VARCHAR(6)    NOT NULL,
  Name       VARCHAR(20)   NOT NULL,
  Address1   VARCHAR(30),
  Address2   VARCHAR(30),
  City       VARCHAR(15),
  Pincode    CHAR(6),
  State      VARCHAR(15),
  Baldue     DECIMAL(10,2) DEFAULT 0.00,
  PRIMARY KEY (Client_no)
);

CREATE TABLE Product_Master (
  Product_no     VARCHAR(6)   NOT NULL,
  Description    VARCHAR(15)  NOT NULL,
  Profit_percent DECIMAL(4,2),
  Unit_measure   VARCHAR(10),
  Qty_on_Hand    INT,
  Re_order_lvl   INT,
  Sell_price     DECIMAL(8,2),
  Cost_price     DECIMAL(8,2),
  PRIMARY KEY (Product_no)
);

CREATE TABLE Salesman_Master (
  Sales_man_no   VARCHAR(6)   NOT NULL,
  Sales_man_name VARCHAR(20)  NOT NULL,
  Address1       VARCHAR(30),
  Address2       VARCHAR(30),
  City           VARCHAR(20),
  Pincode        CHAR(6),
  State          VARCHAR(20),
  Sal_amt        DECIMAL(8,2),
  TGTTOGET       DECIMAL(6,2),
  Ytd_sales      DECIMAL(6,2),
  Remarks        VARCHAR(60),
  PRIMARY KEY (Sales_man_no)
);

SHOW TABLES;

-- ============================================================================
-- Q2: Insert sample data
-- ============================================================================
INSERT INTO Client_Master (Client_no, Name, City, Pincode, State, Baldue)
VALUES
  ('C00001', 'Rashmi Dash',    'Sundargarh',  '700054', 'Odisha', 15000.00),
  ('C00002', 'Surya Nanda',    'Sambalpur',   '780001', 'Odisha',     0.00),
  ('C00003', 'Golu Acharya',   'Rourkela',    '400057', 'Odisha',  5000.00),
  ('C00004', 'Mukesh Sharma',  'Bhubaneswar', '560001', 'Odisha',     0.00),
  ('C00005', 'Bhawani Bansal', 'Cuttack',     '400060', 'Odisha',  2000.00),
  ('C00006', 'Kamal Thaty',    'Bolangir',    '560050', 'Odisha',     0.00);

INSERT INTO Product_Master
  (Product_no, Description, Profit_percent, Unit_measure, Qty_on_Hand, Re_order_lvl, Sell_price, Cost_price)
VALUES
  ('P00001', 'T-Shirts',     5.00, 'Piece', 200, 50, 350.00, 250.00),
  ('P0345',  'Shirts',       6.00, 'Piece', 150, 50, 500.00, 350.00),
  ('P06754', 'Cotton Jeans', 5.00, 'Piece', 100, 20, 600.00, 450.00),
  ('P07865', 'Jeans',        5.00, 'Piece', 100, 20, 750.00, 500.00),
  ('P07868', 'Trousers',     2.00, 'Piece', 150, 50, 850.00, 550.00),
  ('P07885', 'Pull Overs',   2.50, 'Piece',  80, 30, 700.00, 450.00),
  ('P07965', 'Denim Shirts', 4.00, 'Piece', 100, 40, 350.00, 250.00),
  ('P07975', 'Lycra Tops',   5.00, 'Piece',  70, 30, 300.00, 175.00),
  ('P08865', 'Skirts',       5.00, 'Piece',  75, 30, 450.00, 300.00);

INSERT INTO Salesman_Master
  (Sales_man_no, Sales_man_name, Address1, Address2, City, Pincode, State, Sal_amt, TGTTOGET, Ytd_sales, Remarks)
VALUES
  ('S00001', 'Aman',   'A/14', 'Sahid nagar', 'BBSR', '400002', 'Odisha', 3000.00, 100.00,  50.00, 'Good'),
  ('S00002', 'Omkar',  '65',   'Burla',       'SBP',  '400001', 'Odisha', 3000.00, 200.00, 100.00, 'Good'),
  ('S00003', 'Raj',    'P-7',  'Ainthapali',  'SBP',  '400032', 'Odisha', 3000.00, 200.00, 100.00, 'Good'),
  ('S00004', 'Ashish', 'A/5',  'Sect.-2',     'RKL',  '400044', 'Odisha', 3500.00, 200.00, 150.00, 'Good');

SELECT * FROM Client_Master;
SELECT * FROM Product_Master;
SELECT * FROM Salesman_Master;

-- ============================================================================
-- Q3: Retrieval queries
-- ============================================================================
-- a) Find out the names of all the clients.
SELECT Name FROM Client_Master;

-- b) Retrieve the entire contents of the Client_Master table.
SELECT * FROM Client_Master;

-- c) Retrieve the list of names, city and the state of all the clients.
SELECT Name, City, State FROM Client_Master;

-- d) List the various products available from the Product_Master table.
SELECT Product_no, Description, Unit_measure, Sell_price FROM Product_Master;

-- e) List all the clients who are located in SBP (table stores 'Sambalpur').
SELECT * FROM Client_Master WHERE City = 'SBP';
SELECT * FROM Client_Master WHERE City = 'Sambalpur';

-- f) Find the names of salesmen who have a salary equal to or more than Rs.3000.
SELECT Sales_man_name FROM Salesman_Master WHERE Sal_amt >= 3000;
