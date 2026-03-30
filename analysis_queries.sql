-- Query 1: Basic overview
SELECT 
    COUNT(*) as total_rows,
    COUNT(DISTINCT CustomerID) as total_customers,
    COUNT(DISTINCT InvoiceNo) as total_orders,
    COUNT(DISTINCT Country) as total_countries
FROM sales;

-- Query 2: Revenue summary
SELECT 
    ROUND(SUM(Quantity * UnitPrice), 2) as total_revenue,
    ROUND(AVG(Quantity * UnitPrice), 2) as avg_order_value,
    ROUND(MAX(Quantity * UnitPrice), 2) as max_order_value
FROM sales
WHERE Quantity > 0 
AND UnitPrice > 0;

-- Query 3: Revenue by country
SELECT 
    Country,
    ROUND(SUM(Quantity * UnitPrice), 2) as revenue,
    COUNT(DISTINCT CustomerID) as customers
FROM sales
WHERE Quantity > 0 
AND UnitPrice > 0
GROUP BY Country
ORDER BY revenue DESC
LIMIT 10;

-- Query 4: Top 10 best selling products
SELECT 
    Description,
    SUM(Quantity) as total_units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) as total_revenue
FROM sales
WHERE Quantity > 0 
AND UnitPrice > 0
AND Description IS NOT NULL
GROUP BY Description
ORDER BY total_units_sold DESC
LIMIT 10;

-- Query 5: Best customers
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
LIMIT 10;

-- Query 6: Average order value by country
SELECT 
    Country,
    COUNT(DISTINCT InvoiceNo) as total_orders,
    ROUND(SUM(Quantity * UnitPrice) / COUNT(DISTINCT InvoiceNo), 2) as avg_order_value
FROM sales
WHERE Quantity > 0 
AND UnitPrice > 0
GROUP BY Country
ORDER BY avg_order_value DESC
LIMIT 10;