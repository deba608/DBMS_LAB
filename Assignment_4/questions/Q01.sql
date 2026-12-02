-- Assignment_4 - Question 1
USE assignment4_db;

CREATE TABLE DEPARTMENT (
  Dnumber        DECIMAL(6,0) PRIMARY KEY,
  Dname          VARCHAR(15)  NOT NULL,
  Mgrssn         VARCHAR(8)   NOT NULL,
  Mgr_start_date DATE
);

CREATE TABLE EMPLOYEE (
  SSN      DECIMAL(8,0)  PRIMARY KEY,
  Name     VARCHAR(25)   NOT NULL,
  Bdate    DATE          NOT NULL,
  Address  VARCHAR(25),
  Sex      CHAR(1)       CHECK (Sex IN ('M', 'F')),
  Salary   DECIMAL(10,2) DEFAULT 0.0,
  Superssn VARCHAR(8),
  Dno      DECIMAL(6,0),
  FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber)
);

CREATE TABLE DEPENDENT (
  Essn           DECIMAL(8,0),
  Dependent_Name VARCHAR(20),
  Sex            CHAR(1)     CHECK (Sex IN ('M', 'F')),
  Bdate          DATE,
  Relationship   VARCHAR(15) NOT NULL,
  PRIMARY KEY (Essn, Dependent_Name),
  FOREIGN KEY (Essn) REFERENCES EMPLOYEE(SSN)
);

CREATE TABLE PROJECT (
  Pname     VARCHAR(20)   NOT NULL,
  Pnumber   DECIMAL(10,0) PRIMARY KEY,
  Plocation VARCHAR(20)   NOT NULL,
  Dnum      DECIMAL(6,0),
  FOREIGN KEY (Dnum) REFERENCES DEPARTMENT(Dnumber)
);

CREATE TABLE WORKS_ON (
  Essn DECIMAL(8,0),
  Pno  DECIMAL(10,0),
  Hour DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (Essn, Pno),
  FOREIGN KEY (Essn) REFERENCES EMPLOYEE(SSN),
  FOREIGN KEY (Pno)  REFERENCES PROJECT(Pnumber)
);

CREATE TABLE DEPARTMENT_LOCATION (
  Dnumber   DECIMAL(6,0),
  Dlocation VARCHAR(20),
  PRIMARY KEY (Dnumber, Dlocation),
  FOREIGN KEY (Dnumber) REFERENCES DEPARTMENT(Dnumber)
);

SHOW TABLES;
