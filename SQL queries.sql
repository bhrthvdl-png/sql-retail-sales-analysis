-- UK Retail Sales Analysis
-- Table: RetailsalesCSV
-- Column mapping from imported CSV:
-- c1=InvoiceNo, c3=Description, c4=Quantity, c7=CustomerID,
-- c8=Country, c9=Revenue, c10=Month

-- 1. Total revenue
SELECT ROUND(SUM(CAST(c9 AS REAL)), 2) AS total_revenue
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo';

-- 2. Total orders and customers
SELECT
COUNT(DISTINCT c1) AS total_orders,
COUNT(DISTINCT c7) AS total_customers
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo';

-- 3. Top 10 products by revenue
SELECT
c3 AS product,
SUM(CAST(c4 AS INTEGER)) AS units_sold,
ROUND(SUM(CAST(c9 AS REAL)), 2) AS revenue
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo'
GROUP BY c3
ORDER BY revenue DESC
LIMIT 10;

-- 4. Monthly revenue
SELECT
c10 AS month,
ROUND(SUM(CAST(c9 AS REAL)), 2) AS revenue
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo'
GROUP BY c10
ORDER BY c10;

-- 5. Revenue by country
SELECT
c8 AS country,
ROUND(SUM(CAST(c9 AS REAL)), 2) AS revenue,
COUNT(DISTINCT c1) AS orders
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo'
GROUP BY c8
ORDER BY revenue DESC
LIMIT 10;

-- 6. Top 10 customers by revenue
SELECT
c7 AS customer_id,
COUNT(DISTINCT c1) AS orders,
ROUND(SUM(CAST(c9 AS REAL)), 2) AS revenue
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo'
GROUP BY c7
ORDER BY revenue DESC
LIMIT 10;

-- 7. Repeat customers
SELECT
COUNT(*) AS repeat_customers
FROM (
SELECT c7
FROM RetailsalesCSV
WHERE c1 <> 'InvoiceNo'
GROUP BY c7
HAVING COUNT(DISTINCT c1) > 1
);
