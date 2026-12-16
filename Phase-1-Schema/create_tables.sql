
CREATE DATABASE RISE_DB;
USE RISE_DB;

-- 1. SECTOR
CREATE TABLE SECTOR (
    Sector_ID INT PRIMARY KEY,
    Sector_Name VARCHAR(100) UNIQUE NOT NULL,
    Description VARCHAR(500),
    Market_Trend VARCHAR(50)
);

-- 2. STOCK_EXCHANGE
CREATE TABLE STOCK_EXCHANGE (
    Exchange_ID INT PRIMARY KEY,
    Exchange_Name VARCHAR(100) NOT NULL,
    Country VARCHAR(100),
    Exchange_Code VARCHAR(20) UNIQUE,
    Opening_Time TIME,
    Closing_Time TIME
);

-- 3. COMPANY
CREATE TABLE COMPANY (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(150) NOT NULL,
    Ticker_Name VARCHAR(30),
    Description VARCHAR(500),
    Street VARCHAR(150),
    City VARCHAR(100),
    State VARCHAR(100),
    PIN_Code VARCHAR(15),
    Website VARCHAR(200),
    Sector_ID INT,
    FOREIGN KEY (Sector_ID) REFERENCES SECTOR(Sector_ID)
);

-- 4. STOCK
CREATE TABLE STOCK (
    Stock_ID INT PRIMARY KEY,
    Company_ID INT NOT NULL,
    Exchange_ID INT NOT NULL,
    Stock_Symbol VARCHAR(30) NOT NULL,
    Current_Price DECIMAL(12,2),
    Currency VARCHAR(10),
    Market_Cap DECIMAL(20,2),
    Status VARCHAR(30),
    UNIQUE (Exchange_ID, Stock_Symbol),
    FOREIGN KEY (Company_ID) REFERENCES COMPANY(Company_ID),
    FOREIGN KEY (Exchange_ID) REFERENCES STOCK_EXCHANGE(Exchange_ID)
);

-- 5. MARKET_DATA
CREATE TABLE MARKET_DATA (
    Market_Data_ID INT PRIMARY KEY,
    Stock_ID INT NOT NULL,
    Data_DateTime DATETIME NOT NULL,
    Open_Price DECIMAL(12,2),
    High_Price DECIMAL(12,2),
    Low_Price DECIMAL(12,2),
    Close_Price DECIMAL(12,2),
    Volume BIGINT,
    FOREIGN KEY (Stock_ID) REFERENCES STOCK(Stock_ID),
    CHECK (High_Price >= Low_Price)
);

-- 6. FINANCIAL_INDICATOR
CREATE TABLE FINANCIAL_INDICATOR (
    Indicator_ID INT PRIMARY KEY,
    Stock_ID INT NOT NULL,
    Indicator_Date DATE,
    PE_Ratio DECIMAL(10,2),
    EPS DECIMAL(12,2),
    ROE DECIMAL(10,2),
    Dividend_Yield DECIMAL(10,2),
    Debt_to_Equity DECIMAL(10,2),
    FOREIGN KEY (Stock_ID) REFERENCES STOCK(Stock_ID)
);

-- 7. MARKET_ANALYSIS
CREATE TABLE MARKET_ANALYSIS (
    Analysis_ID INT PRIMARY KEY,
    Stock_ID INT NOT NULL,
    Analysis_Date DATE,
    Trend_Type VARCHAR(50),
    Risk_Level VARCHAR(50),
    Score DECIMAL(5,2),
    Summary VARCHAR(1000),
    FOREIGN KEY (Stock_ID) REFERENCES STOCK(Stock_ID)
);

-- 8. MARKET_INDEX
CREATE TABLE MARKET_INDEX (
    Index_ID INT PRIMARY KEY,
    Index_Name VARCHAR(100) NOT NULL,
    Index_Code VARCHAR(30) UNIQUE,
    Exchange_ID INT NOT NULL,
    Current_Value DECIMAL(12,2),
    Description VARCHAR(500),
    FOREIGN KEY (Exchange_ID) REFERENCES STOCK_EXCHANGE(Exchange_ID)
);

-- 9. INDEX_CONSTITUENT
CREATE TABLE INDEX_CONSTITUENT (
    Constituent_ID INT PRIMARY KEY,
    Index_ID INT NOT NULL,
    Stock_ID INT NOT NULL,
    Weight_Percentage DECIMAL(6,3),
    Added_Date DATE,
    UNIQUE (Index_ID, Stock_ID),
    FOREIGN KEY (Index_ID) REFERENCES MARKET_INDEX(Index_ID),
    FOREIGN KEY (Stock_ID) REFERENCES STOCK(Stock_ID)
);
