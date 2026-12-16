
USE RISE_DB;

-- 1. Display all companies
SELECT * FROM COMPANY;

-- 2. Display stocks with their company names
SELECT 
    S.Stock_ID,
    C.Company_Name,
    S.Stock_Symbol,
    S.Current_Price,
    S.Currency
FROM STOCK S
JOIN COMPANY C
ON S.Company_ID = C.Company_ID;

-- 3. Display companies with their sector names
SELECT 
    C.Company_Name,
    S.Sector_Name
FROM COMPANY C
JOIN SECTOR S
ON C.Sector_ID = S.Sector_ID;

-- 4. Display stock market data with stock symbols
SELECT 
    S.Stock_Symbol,
    M.Data_DateTime,
    M.Open_Price,
    M.High_Price,
    M.Low_Price,
    M.Close_Price,
    M.Volume
FROM STOCK S
JOIN MARKET_DATA M
ON S.Stock_ID = M.Stock_ID;

-- 5. Display financial indicators with company names
SELECT 
    C.Company_Name,
    S.Stock_Symbol,
    F.PE_Ratio,
    F.EPS,
    F.ROE,
    F.Dividend_Yield
FROM FINANCIAL_INDICATOR F
JOIN STOCK S
ON F.Stock_ID = S.Stock_ID
JOIN COMPANY C
ON S.Company_ID = C.Company_ID;

-- 6. Display market index constituents
SELECT 
    MI.Index_Name,
    S.Stock_Symbol,
    IC.Weight_Percentage,
    IC.Added_Date
FROM INDEX_CONSTITUENT IC
JOIN MARKET_INDEX MI
ON IC.Index_ID = MI.Index_ID
JOIN STOCK S
ON IC.Stock_ID = S.Stock_ID;

-- 7. Display market analysis
SELECT 
    C.Company_Name,
    S.Stock_Symbol,
    MA.Trend_Type,
    MA.Risk_Level,
    MA.Score,
    MA.Summary
FROM MARKET_ANALYSIS MA
JOIN STOCK S
ON MA.Stock_ID = S.Stock_ID
JOIN COMPANY C
ON S.Company_ID = C.Company_ID;

-- 8. Count stocks in each sector
SELECT 
    SE.Sector_Name,
    COUNT(S.Stock_ID) AS Total_Stocks
FROM SECTOR SE
LEFT JOIN COMPANY C
ON SE.Sector_ID = C.Sector_ID
LEFT JOIN STOCK S
ON C.Company_ID = S.Company_ID
GROUP BY SE.Sector_Name;


-- CONSTRAINT TESTS
-- These are intentionally invalid INSERT statements.
-- Run them separately to test database constraints.
-- Do not run them with the normal sample data.

-- 9. Test Primary Key Constraint
INSERT INTO SECTOR
VALUES (1, 'Healthcare', 'Healthcare sector', 'Stable');

-- 10. Test UNIQUE constraint
INSERT INTO STOCK
VALUES (206, 101, 1, 'INFY', 1900, 'INR', 700000000000, 'Active');

-- 11. Test Foreign Key constraint
INSERT INTO COMPANY
VALUES (105, 'Test Company', 'TEST', 'Testing',
        'Test Street', 'Delhi', 'Delhi', '110001',
        'www.test.com', 999);

-- 12. Test CHECK constraint
INSERT INTO MARKET_DATA
VALUES (305, 201, '2026-11-11 10:00:00',
        1800, 1700, 1750, 1780, 500000);
