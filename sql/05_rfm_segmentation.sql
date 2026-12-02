-- 05_rfm_segmentation.sql
-- Project: Customer Segmentation & Retention Analysis
-- Database table: customer_analysis
-- Run this query in DB Browser for SQLite.
-- Reference date: maximum transaction date + one day.
-- Export as: rfm_customer_metrics.csv

WITH reference AS (
    SELECT DATE(MAX(InvoiceDate), '+1 day') AS reference_date
    FROM customer_analysis
),

rfm AS (
    SELECT
        "Customer ID",
        CAST(
            JULIANDAY((SELECT reference_date FROM reference))
            - JULIANDAY(MAX(InvoiceDate))
            AS INTEGER
        ) AS Recency,
        COUNT(DISTINCT Invoice) AS Frequency,
        ROUND(SUM(Revenue), 2) AS Monetary
    FROM customer_analysis
    GROUP BY "Customer ID"
)

SELECT *
FROM rfm
ORDER BY Monetary DESC;
