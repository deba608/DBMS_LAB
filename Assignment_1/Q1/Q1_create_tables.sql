-- Assignment 1 - Q1
-- Question: Create the tables Client_Master, Product_Master, and Salesman_Master.

CREATE DATABASE IF NOT EXISTS assignment1_db;
USE assignment1_db;

-- Create Client_Master table with Client_no as Primary Key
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

-- Create Product_Master table with Product_no as Primary Key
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

-- Create Salesman_Master table with Sales_man_no as Primary Key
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

-- Show created tables and their structures
SHOW TABLES;
DESCRIBE Client_Master;
DESCRIBE Product_Master;
DESCRIBE Salesman_Master;
