
USE RISE_DB;

-- 1. SECTOR
INSERT INTO SECTOR VALUES
(1, 'Technology', 'Technology companies', 'Bullish'),
(2, 'Banking', 'Banking and financial services', 'Stable'),
(3, 'Automobile', 'Automobile manufacturing companies', 'Bullish');

-- 2. STOCK_EXCHANGE
INSERT INTO STOCK_EXCHANGE VALUES
(1, 'National Stock Exchange', 'India', 'NSE', '09:15:00', '15:30:00'),
(2, 'Bombay Stock Exchange', 'India', 'BSE', '09:15:00', '15:30:00');

-- 3. COMPANY
INSERT INTO COMPANY VALUES
(101, 'Infosys', 'INFY', 'IT services company', 'Electronic City', 'Bengaluru', 'Karnataka', '560100', 'www.infosys.com', 1),
(102, 'HDFC Bank', 'HDFCBANK', 'Private sector bank', 'HDFC House', 'Mumbai', 'Maharashtra', '400020', 'www.hdfcbank.com', 2),
(103, 'Tata Motors', 'TATAMOTORS', 'Automobile manufacturer', 'Bombay House', 'Mumbai', 'Maharashtra', '400001', 'www.tatamotors.com', 3),
(104, 'TCS', 'TCS', 'IT consulting company', 'TCS House', 'Mumbai', 'Maharashtra', '400001', 'www.tcs.com', 1);

-- 4. STOCK
INSERT INTO STOCK VALUES
(201, 101, 1, 'INFY', 1850.50, 'INR', 765000000000.00, 'Active'),
(202, 102, 1, 'HDFCBANK', 1720.25, 'INR', 1310000000000.00, 'Active'),
(203, 103, 1, 'TATAMOTORS', 820.75, 'INR', 300000000000.00, 'Active'),
(204, 104, 1, 'TCS', 4100.00, 'INR', 1480000000000.00, 'Active'),
(205, 101, 2, 'INFY', 1852.00, 'INR', 765000000000.00, 'Active');

-- 5. MARKET_DATA
INSERT INTO MARKET_DATA VALUES
(301, 201, '2026-11-10 10:00:00', 1830.00, 1860.00, 1820.00, 1850.50, 1000000),
(302, 202, '2026-11-10 10:00:00', 1700.00, 1730.00, 1690.00, 1720.25, 800000),
(303, 203, '2026-11-10 10:00:00', 810.00, 830.00, 800.00, 820.75, 600000),
(304, 204, '2026-11-10 10:00:00', 4050.00, 4120.00, 4030.00, 4100.00, 500000);

-- 6. FINANCIAL_INDICATOR
INSERT INTO FINANCIAL_INDICATOR VALUES
(401, 201, '2026-11-10', 25.50, 72.50, 30.20, 2.10, 0.10),
(402, 202, '2026-11-10', 18.40, 85.20, 16.50, 1.50, 1.20),
(403, 203, '2026-11-10', 12.60, 65.30, 20.10, 1.80, 0.80),
(404, 204, '2026-11-10', 29.20, 140.00, 45.00, 1.20, 0.05);

-- 7. MARKET_ANALYSIS
INSERT INTO MARKET_ANALYSIS VALUES
(501, 201, '2026-11-10', 'Bullish', 'Medium', 85.50, 'Positive market trend'),
(502, 202, '2026-11-10', 'Stable', 'Low', 78.00, 'Stable financial performance'),
(503, 203, '2026-11-10', 'Bearish', 'High', 60.00, 'Price volatility observed'),
(504, 204, '2026-11-10', 'Bullish', 'Low', 90.00, 'Strong market performance');

-- 8. MARKET_INDEX
INSERT INTO MARKET_INDEX VALUES
(601, 'Nifty 50', 'NIFTY50', 1, 24500.50, 'Major Indian stock market index'),
(602, 'Sensex', 'SENSEX', 2, 80500.75, 'Major Bombay stock market index');

-- 9. INDEX_CONSTITUENT
INSERT INTO INDEX_CONSTITUENT VALUES
(701, 601, 201, 5.250, '2020-01-01'),
(702, 601, 202, 8.100, '2020-01-01'),
(703, 601, 203, 2.500, '2020-01-01'),
(704, 601, 204, 4.800, '2020-01-01'),
(705, 602, 201, 4.900, '2020-01-01'),
(706, 602, 202, 7.800, '2020-01-01');
