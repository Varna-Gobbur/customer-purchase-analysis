# Customer Purchase Behavior Analysis

## Overview
Analyzed 541,909 retail transactions from a UK-based online
store to identify revenue drivers, top customers, and 
purchasing patterns across 38 countries.

## Business Question
Who are our best customers, which countries drive the most 
revenue, and what products sell the most?

## Dataset
- Source: Online Retail Dataset (Kaggle)
- 541,909 transactions | 4,372 customers | 25,900 orders
- 38 countries | 2010-2011
- Link: kaggle.com/datasets/vijayuv/onlineretail

## Tools Used
- SQL (SQLite) — data querying and analysis
- DB Browser for SQLite — query execution
- Git & GitHub — version control

## Key Findings
1. Total revenue of $10,666,684 across 25,900 orders
   with an average order value of $20.12
2. United Kingdom dominates revenue as expected for a
   UK-based retailer — but Singapore has the highest
   average order value at $3,039 per order
3. Top customer (ID 14646) spent $280,206 across 73
   orders — high value customers are critical to retain
4. Netherlands and Australia follow Singapore for highest
   average order value, suggesting premium buying behavior
   in these markets
5. December is the peak revenue month — Christmas shopping
   season drives a significant spike in transactions
6. Top selling products are low cost, high volume gift
   items — Paper Craft, Storage Jars and Novelty Gliders

## Recommendations
1. Build a VIP retention program for top 10 customers
   who contribute a disproportionate share of revenue
2. Expand marketing investment in Singapore, Netherlands
   and Australia — they have the highest order values
   despite fewer total orders
3. Plan inventory and promotions around December peak
   to maximize the Christmas shopping season
4. Bundle top selling products into gift sets to increase
   average order value across all markets

## Query Results
![Revenue by Country](images/revenue_by_country.png)
![Top Customers](images/top_customers.png)
![Avg Order by Country](images/avg_order_by_country.png)

## SQL Queries
All queries are saved in the queries/ folder.

### Sample query — top customers
SELECT 
    CustomerID,
    COUNT(DISTINCT InvoiceNo) as total_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) as total_spent
FROM sales
WHERE Quantity > 0 
AND UnitPrice > 0
AND CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10

## Project Structure
retail_store_data/
├── data/
│   └── OnlineRetail.csv        ← raw data
├── queries/
│   └── analysis_queries.sql    ← all SQL queries
├── images/
│   ├── revenue_by_country.png
│   ├── top_customers.png
│   └── avg_order_by_country.png
└── README.md

## How to Run
1. Download the dataset from Kaggle
2. Install DB Browser for SQLite: sqlitebrowser.org
3. Open DB Browser → New Database → Import CSV
4. Copy queries from queries/analysis_queries.sql
5. Run each query in the Execute SQL tab

## Skills Demonstrated
- SQL querying from scratch
- Aggregations, GROUP BY, ORDER BY, LIMIT
- Revenue and customer analysis
- Multi-country retail domain knowledge
- Business insight communication# customer-purchase-analysis
