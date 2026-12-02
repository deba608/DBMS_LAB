-- Assignment 1 - Q2
-- Question:
--   Q.2 Insert the following data into their respective tables:
--     A) Data for CLIENT_MASTER table (6 rows)
--     B) Data for PRODUCT_MASTER table (9 rows)
--     C) Data for SALESMAN_MASTER table (4 rows)
--
-- Prerequisite: Run Q1_create_tables.sql first.

USE assignment1_db;

-- A) Data for CLIENT_MASTER table
INSERT IGNORE INTO Client_Master
  (Client_no, Name, City, Pincode, State, Baldue)
VALUES
  ('C00001', 'Rashmi Dash',    'Sundargarh',  '700054', 'Odisha', 15000.00),
  ('C00002', 'Surya Nanda',    'Sambalpur',   '780001', 'Odisha',     0.00),
  ('C00003', 'Golu Acharya',   'Rourkela',    '400057', 'Odisha',  5000.00),
  ('C00004', 'Mukesh Sharma',  'Bhubaneswar', '560001', 'Odisha',     0.00),
  ('C00005', 'Bhawani Bansal', 'Cuttack',     '400060', 'Odisha',  2000.00),
  ('C00006', 'Kamal Thaty',    'Bolangir',    '560050', 'Odisha',     0.00);

-- B) Data for PRODUCT_MASTER table
INSERT IGNORE INTO Product_Master
  (Product_no, Description, Profit_percent, Unit_measure,
   Qty_on_Hand, Re_order_lvl, Sell_price, Cost_price)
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

-- C) Data for SALESMAN_MASTER table
INSERT IGNORE INTO Salesman_Master
  (Sales_man_no, Sales_man_name, Address1, Address2, City,
   Pincode, State, Sal_amt, TGTTOGET, Ytd_sales, Remarks)
VALUES
  ('S00001', 'Aman',   'A/14', 'Sahid nagar', 'BBSR', '400002', 'Odisha', 3000.00, 100.00,  50.00, 'Good'),
  ('S00002', 'Omkar',  '65',   'Burla',       'SBP',  '400001', 'Odisha', 3000.00, 200.00, 100.00, 'Good'),
  ('S00003', 'Raj',    'P-7',  'Ainthapali',  'SBP',  '400032', 'Odisha', 3000.00, 200.00, 100.00, 'Good'),
  ('S00004', 'Ashish', 'A/5',  'Sect.-2',     'RKL',  '400044', 'Odisha', 3500.00, 200.00, 150.00, 'Good');
