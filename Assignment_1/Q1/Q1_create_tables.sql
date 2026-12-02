-- Assignment 1 - Q1
-- Question:
--   Q.1 Create the tables described below:
--     1) Client_Master
--     2) Product_Master
--     3) Salesman_Master

CREATE DATABASE IF NOT EXISTS assignment1_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE assignment1_db;

-- Table 1: Client_Master
CREATE TABLE IF NOT EXISTS Client_Master (
  Client_no  VARCHAR(6)    NOT NULL,
  Name       VARCHAR(20)   NOT NULL,
  Address1   VARCHAR(30),
  Address2   VARCHAR(30),
  City       VARCHAR(15),
  Pincode    CHAR(6),
  State      VARCHAR(15),
  Baldue     DECIMAL(10,2) DEFAULT 0.00,
  CONSTRAINT pk_client_master PRIMARY KEY (Client_no)
) ENGINE=InnoDB;

-- Table 2: Product_Master
CREATE TABLE IF NOT EXISTS Product_Master (
  Product_no      VARCHAR(6)   NOT NULL,
  Description     VARCHAR(15)  NOT NULL,
  Profit_percent  DECIMAL(4,2),
  Unit_measure    VARCHAR(10),
  Qty_on_Hand     INT,
  Re_order_lvl    INT,
  Sell_price      DECIMAL(8,2),
  Cost_price      DECIMAL(8,2),
  CONSTRAINT pk_product_master PRIMARY KEY (Product_no)
) ENGINE=InnoDB;

-- Table 3: Salesman_Master
CREATE TABLE IF NOT EXISTS Salesman_Master (
  Sales_man_no    VARCHAR(6)   NOT NULL,
  Sales_man_name  VARCHAR(20)  NOT NULL,
  Address1        VARCHAR(30),
  Address2        VARCHAR(30),
  City            VARCHAR(20),
  Pincode         CHAR(6),
  State           VARCHAR(20),
  Sal_amt         DECIMAL(8,2),
  TGTTOGET        DECIMAL(6,2),
  Ytd_sales       DECIMAL(6,2),
  Remarks         VARCHAR(60),
  CONSTRAINT pk_salesman_master PRIMARY KEY (Sales_man_no)
) ENGINE=InnoDB;
