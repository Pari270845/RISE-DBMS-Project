
# RISE – Stock Market Analysis System
# Database Normalization Report

## 1. Introduction

Normalization is the process of organizing database tables to reduce data redundancy and improve data integrity.

In this project, normalization is applied to stock market information by dividing a large relation into smaller related tables.

The database is designed using:
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)
- Boyce-Codd Normal Form (BCNF)

---

## 2. Initial Unnormalized Relation (UNF)

Initially, imagine storing company, sector, exchange, stock and index information in one large relation named STOCK_DETAILS.

| Stock_ID | Company_Name | Sector_Name | Exchange_Name | Stock_Symbol | Current_Price |
|---|---|---|---|---|---|
| 201 | Infosys | Technology | NSE | INFY | 1850.50 |
| 202 | HDFC Bank | Banking | NSE | HDFCBANK | 1720.25 |
| 203 | Tata Motors | Automobile | NSE | TATAMOTORS | 820.75 |
| 204 | TCS | Technology | NSE | TCS | 4100.00 |

### Problems in UNF

- Company and sector details may be repeated.
- Exchange information may be stored multiple times.
- Updating repeated information can cause inconsistencies.
- Inserting or deleting records can become difficult.

---

## 3. First Normal Form (1NF)

A relation is in 1NF when:

1. Every column contains atomic values.
2. There are no repeating groups.
3. Every record can be uniquely identified.

### Application in RISE

Each column in the RISE database stores a single value.

For example:
- Company_Name stores one company name.
- Stock_Symbol stores one stock symbol.
- Current_Price stores one stock price.

Therefore, the designed relations satisfy 1NF.

---

## 4. Second Normal Form (2NF)

A relation is in 2NF when:

1. It is already in 1NF.
2. Every non-key attribute depends on the whole candidate key.
3. There are no partial dependencies.

### Example: Stock and Exchange Information

Consider the candidate key:

(Exchange_ID, Stock_Symbol)

Functional dependencies:

- Exchange_ID → Exchange_Name, Country
- (Exchange_ID, Stock_Symbol) → Stock_ID

Exchange information depends only on Exchange_ID, which is part of the composite key.

This is a partial dependency.

### Decomposition into 2NF

The information is separated into:

**STOCK_EXCHANGE**

- Exchange_ID (Primary Key)
- Exchange_Name
- Country
- Exchange_Code
- Opening_Time
- Closing_Time

**STOCK**

- Stock_ID (Primary Key)
- Company_ID
- Exchange_ID
- Stock_Symbol
- Current_Price
- Currency
- Market_Cap
- Status

The exchange information is now stored separately.

---

## 5. Third Normal Form (3NF)

A relation is in 3NF when:

1. It is already in 2NF.
2. It has no transitive dependency of non-key attributes on a candidate key.

### Example: Company and Sector Information

Functional dependencies:

- Company_ID → Company_Name, Ticker_Name, Sector_ID
- Sector_ID → Sector_Name, Description, Market_Trend

Sector details depend on Sector_ID rather than directly on Company_ID.

This creates a transitive dependency in the combined relation.

### Decomposition into 3NF

**COMPANY**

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

**SECTOR**

- Sector_ID (Primary Key)
- Sector_Name
- Description
- Market_Trend

Sector information is now stored separately, reducing repeated data.

---

## 6. Boyce-Codd Normal Form (BCNF)

A relation is in BCNF when, for every non-trivial functional dependency X → Y, X must be a superkey.

### Example: STOCK

Functional dependencies:

- Stock_ID → Company_ID, Exchange_ID, Stock_Symbol, Current_Price, Currency, Market_Cap, Status
- (Exchange_ID, Stock_Symbol) → Stock_ID, Company_ID, Current_Price, Currency, Market_Cap, Status

Both Stock_ID and (Exchange_ID, Stock_Symbol) are candidate keys.

Therefore, these dependencies satisfy BCNF.

### Example: SECTOR

Functional dependency:

Sector_ID → Sector_Name, Description, Market_Trend

Sector_ID is the primary key and therefore a superkey.

The relation satisfies BCNF under this dependency.

---

## 7. Functional Dependencies

The important functional dependencies in RISE are:

### SECTOR
Sector_ID → Sector_Name, Description, Market_Trend

### STOCK_EXCHANGE
Exchange_ID → Exchange_Name, Country, Exchange_Code, Opening_Time, Closing_Time

### COMPANY
Company_ID → Company_Name, Ticker_Name, Description, Street, City, State, PIN_Code, Website, Sector_ID

### STOCK
Stock_ID → Company_ID, Exchange_ID, Stock_Symbol, Current_Price, Currency, Market_Cap, Status

(Exchange_ID, Stock_Symbol) → Stock_ID, Company_ID, Current_Price, Currency, Market_Cap, Status

### MARKET_DATA
Market_Data_ID → Stock_ID, Data_DateTime, Open_Price, High_Price, Low_Price, Close_Price, Volume

### FINANCIAL_INDICATOR
Indicator_ID → Stock_ID, Indicator_Date, PE_Ratio, EPS, ROE, Dividend_Yield, Debt_to_Equity

### MARKET_ANALYSIS
Analysis_ID → Stock_ID, Analysis_Date, Trend_Type, Risk_Level, Score, Summary

### MARKET_INDEX
Index_ID → Index_Name, Index_Code, Exchange_ID, Current_Value, Description

### INDEX_CONSTITUENT
Constituent_ID → Index_ID, Stock_ID, Weight_Percentage, Added_Date

(Index_ID, Stock_ID) → Constituent_ID, Weight_Percentage, Added_Date

---

## 8. Candidate Keys

| Relation | Candidate Key |
|---|---|
| SECTOR | Sector_ID |
| STOCK_EXCHANGE | Exchange_ID |
| COMPANY | Company_ID |
| STOCK | Stock_ID; (Exchange_ID, Stock_Symbol) |
| MARKET_DATA | Market_Data_ID |
| FINANCIAL_INDICATOR | Indicator_ID |
| MARKET_ANALYSIS | Analysis_ID |
| MARKET_INDEX | Index_ID |
| INDEX_CONSTITUENT | Constituent_ID; (Index_ID, Stock_ID) |

The additional candidate keys shown for STOCK and INDEX_CONSTITUENT are enforced using UNIQUE constraints.

---

## 9. Lossless Join Decomposition

Lossless decomposition means dividing a relation into smaller relations without losing information.

In RISE, tables are connected through primary keys and foreign keys.

Examples:

- COMPANY joins with SECTOR using Sector_ID.
- STOCK joins with COMPANY using Company_ID.
- STOCK joins with STOCK_EXCHANGE using Exchange_ID.
- INDEX_CONSTITUENT joins with STOCK and MARKET_INDEX using their respective IDs.

These relationships allow related information to be retrieved using SQL JOIN operations.

---

## 10. Dependency Preservation

Dependency preservation means that functional dependencies can be checked in the decomposed relations without joining all the relations.

In RISE, important dependencies are maintained using:

- PRIMARY KEY constraints
- FOREIGN KEY constraints
- UNIQUE constraints
- NOT NULL constraints
- CHECK constraints

These constraints help maintain database consistency and integrity.

---

## 11. Final Normalized Database

The final RISE database contains nine relations:

1. SECTOR
2. STOCK_EXCHANGE
3. COMPANY
4. STOCK
5. MARKET_DATA
6. FINANCIAL_INDICATOR
7. MARKET_ANALYSIS
8. MARKET_INDEX
9. INDEX_CONSTITUENT

Each relation stores information about a particular entity or relationship.

---

## 12. Conclusion

Normalization helped organize the RISE database into separate related tables.

The design reduces unnecessary duplication and improves data consistency.

The project demonstrates the practical application of 1NF, 2NF, 3NF, BCNF, functional dependencies, candidate keys, lossless decomposition and dependency preservation.

Primary keys, foreign keys and other constraints help maintain data integrity.
