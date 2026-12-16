
USE RISE_DB;



CREATE TABLE STOCK_DETAILS_UNF (
    Stock_ID INT,
    Company_ID INT,
    Company_Name VARCHAR(150),
    Sector_ID INT,
    Sector_Name VARCHAR(100),
    Exchange_ID INT,
    Exchange_Name VARCHAR(100),
    Stock_Symbol VARCHAR(30),
    Current_Price DECIMAL(12,2)
);



INSERT INTO STOCK_DETAILS_UNF VALUES
(201, 101, 'Infosys', 1, 'Technology', 1, 'National Stock Exchange', 'INFY', 1850.50),
(202, 102, 'HDFC Bank', 2, 'Banking', 1, 'National Stock Exchange', 'HDFCBANK', 1720.25),
(203, 103, 'Tata Motors', 3, 'Automobile', 1, 'National Stock Exchange', 'TATAMOTORS', 820.75),
(204, 104, 'TCS', 1, 'Technology', 1, 'National Stock Exchange', 'TCS', 4100.00);

-- View initial table
SELECT * FROM STOCK_DETAILS_UNF;


-- STEP 2: Demonstrate 1NF
-- Each column contains atomic values.
-- The initial table already satisfies 1NF.


-- STEP 3: Demonstrate 2NF
-- Separate exchange information from stock information.

CREATE TABLE NORMALIZED_EXCHANGE (
    Exchange_ID INT PRIMARY KEY,
    Exchange_Name VARCHAR(100)
);

INSERT INTO NORMALIZED_EXCHANGE
SELECT DISTINCT Exchange_ID, Exchange_Name
FROM STOCK_DETAILS_UNF;

CREATE TABLE NORMALIZED_STOCK (
    Stock_ID INT PRIMARY KEY,
    Company_ID INT,
    Exchange_ID INT,
    Stock_Symbol VARCHAR(30),
    Current_Price DECIMAL(12,2)
);

INSERT INTO NORMALIZED_STOCK
SELECT Stock_ID, Company_ID, Exchange_ID,
       Stock_Symbol, Current_Price
FROM STOCK_DETAILS_UNF;


-- STEP 4: Demonstrate 3NF
-- Separate company and sector information.

CREATE TABLE NORMALIZED_SECTOR (
    Sector_ID INT PRIMARY KEY,
    Sector_Name VARCHAR(100)
);

INSERT INTO NORMALIZED_SECTOR
SELECT DISTINCT Sector_ID, Sector_Name
FROM STOCK_DETAILS_UNF;

CREATE TABLE NORMALIZED_COMPANY (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(150),
    Sector_ID INT,
    FOREIGN KEY (Sector_ID)
    REFERENCES NORMALIZED_SECTOR(Sector_ID)
);

INSERT INTO NORMALIZED_COMPANY
SELECT DISTINCT Company_ID, Company_Name, Sector_ID
FROM STOCK_DETAILS_UNF;


-- STEP 5: Verify normalized tables

SELECT * FROM NORMALIZED_EXCHANGE;
SELECT * FROM NORMALIZED_STOCK;
SELECT * FROM NORMALIZED_SECTOR;
SELECT * FROM NORMALIZED_COMPANY;


-- STEP 6: Verify data using JOIN

SELECT
    S.Stock_ID,
    C.Company_Name,
    SE.Sector_Name,
    E.Exchange_Name,
    S.Stock_Symbol,
    S.Current_Price
FROM NORMALIZED_STOCK S
JOIN NORMALIZED_COMPANY C
    ON S.Company_ID = C.Company_ID
JOIN NORMALIZED_SECTOR SE
    ON C.Sector_ID = SE.Sector_ID
JOIN NORMALIZED_EXCHANGE E
    ON S.Exchange_ID = E.Exchange_ID;
