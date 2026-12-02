-- 03_product_analysis.sql
-- Project: Customer Segmentation & Retention Analysis
-- Database: retail.db
-- Source table: customer_analysis
--
-- Run each query separately in DB Browser for SQLite.
-- Export each result to reports/sql_outputs/ using the filename shown.

-- QUERY 1: Top 10 products by revenue
-- Business question: Which products generate the highest sales revenue?
-- Export as: top_10_products_by_revenue.csv

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS total_quantity_sold,
    COUNT(DISTINCT Invoice) AS total_orders,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_analysis
WHERE StockCode NOT IN ('M', 'POST')
GROUP BY StockCode, Description
ORDER BY total_revenue DESC
LIMIT 10;


-- QUERY 2: Top 10 products by quantity sold
-- Business question: Which products are purchased in the highest quantities?
-- Export as: top_10_products_by_quantity.csv

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS total_quantity_sold,
    COUNT(DISTINCT Invoice) AS total_orders,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_analysis
WHERE StockCode NOT IN ('M', 'POST')
GROUP BY StockCode, Description
ORDER BY total_quantity_sold DESC
LIMIT 10;
