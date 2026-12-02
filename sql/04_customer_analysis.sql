-- 04_customer_analysis.sql
-- Project: Customer Segmentation & Retention Analysis
-- Database table: customer_analysis
-- Run each query separately in DB Browser for SQLite.

-- QUERY 1: Top 10 customers by revenue
-- Business question: Which customers generate the highest revenue?
-- Export as: top_10_customers.csv

SELECT
    "Customer ID",
    COUNT(DISTINCT Invoice) AS total_orders,
    ROUND(SUM(Revenue), 2) AS total_revenue,
    ROUND(AVG(Revenue), 2) AS avg_line_revenue
FROM customer_analysis
GROUP BY "Customer ID"
ORDER BY total_revenue DESC
LIMIT 10;


-- QUERY 2: Repeat customer analysis
-- Business question: How many customers purchase more than once?
-- Export as: repeat_customer_analysis.csv

WITH customer_orders AS (
    SELECT
        "Customer ID",
        COUNT(DISTINCT Invoice) AS total_orders
    FROM customer_analysis
    GROUP BY "Customer ID"
)

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders = 1 THEN 1 ELSE 0 END) AS one_time_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM customer_orders;
