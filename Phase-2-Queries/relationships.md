
# Phase 2 – ER Modelling
# RISE – Stock Market Analysis System

## 1. Introduction

ER Modelling represents the entities, attributes and relationships in a database.

The RISE database uses nine main entities to manage stock market information.

## 2. Entities

### 1. SECTOR
- Sector_ID (Primary Key)
- Sector_Name
- Description
- Market_Trend

### 2. STOCK_EXCHANGE
- Exchange_ID (Primary Key)
- Exchange_Name
- Country
- Exchange_Code
- Opening_Time
- Closing_Time

### 3. COMPANY
- Company_ID (Primary Key)
- Company_Name
- Ticker_Name
- Description
- Street
- City
- State
- PIN_Code
- Website
- Sector_ID (Foreign Key)

### 4. STOCK
- Stock_ID (Primary Key)
- Company_ID (Foreign Key)
- Exchange_ID (Foreign Key)
- Stock_Symbol
- Current_Price
- Currency
- Market_Cap
- Status

### 5. MARKET_DATA
- Market_Data_ID (Primary Key)
- Stock_ID (Foreign Key)
- Data_DateTime
- Open_Price
- High_Price
- Low_Price
- Close_Price
- Volume

### 6. FINANCIAL_INDICATOR
- Indicator_ID (Primary Key)
- Stock_ID (Foreign Key)
- Indicator_Date
- PE_Ratio
- EPS
- ROE
- Dividend_Yield
- Debt_to_Equity

### 7. MARKET_ANALYSIS
- Analysis_ID (Primary Key)
- Stock_ID (Foreign Key)
- Analysis_Date
- Trend_Type
- Risk_Level
- Score
- Summary

### 8. MARKET_INDEX
- Index_ID (Primary Key)
- Index_Name
- Index_Code
- Exchange_ID (Foreign Key)
- Current_Value
- Description

### 9. INDEX_CONSTITUENT
- Constituent_ID (Primary Key)
- Index_ID (Foreign Key)
- Stock_ID (Foreign Key)
- Weight_Percentage
- Added_Date

## 3. Relationships and Cardinality

| Relationship | Cardinality | Explanation |
|---|---|---|
| SECTOR – COMPANY | 1:M | One sector can have many companies. |
| COMPANY – STOCK | 1:M | One company can have multiple stocks. |
| STOCK_EXCHANGE – STOCK | 1:M | One exchange can list many stocks. |
| STOCK – MARKET_DATA | 1:M | One stock can have multiple market data records. |
| STOCK – FINANCIAL_INDICATOR | 1:M | One stock can have multiple financial records. |
| STOCK – MARKET_ANALYSIS | 1:M | One stock can have multiple analysis records. |
| STOCK_EXCHANGE – MARKET_INDEX | 1:M | One exchange can have multiple indices. |
| MARKET_INDEX – INDEX_CONSTITUENT | 1:M | One index can have multiple constituent records. |
| STOCK – INDEX_CONSTITUENT | 1:M | One stock can appear in multiple constituent records. |

## 4. Many-to-Many Relationship

MARKET_INDEX and STOCK have a many-to-many relationship.

- One market index can contain many stocks.
- One stock can belong to multiple market indices.

This relationship is resolved using the INDEX_CONSTITUENT entity.

## 5. Primary Keys and Foreign Keys

Primary keys uniquely identify each record.

Foreign keys connect related entities.

Examples:
- COMPANY.Sector_ID references SECTOR.Sector_ID.
- STOCK.Company_ID references COMPANY.Company_ID.
- STOCK.Exchange_ID references STOCK_EXCHANGE.Exchange_ID.
- MARKET_DATA.Stock_ID references STOCK.Stock_ID.
- INDEX_CONSTITUENT.Index_ID references MARKET_INDEX.Index_ID.
- INDEX_CONSTITUENT.Stock_ID references STOCK.Stock_ID.

## 6. Conclusion

The ER model represents the structure of the RISE database.

It identifies all nine entities, their attributes, primary keys, foreign keys and relationships.

The model is used as the foundation for relational database implementation.
