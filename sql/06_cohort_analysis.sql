-- 06_cohort_analysis.sql
-- Project: Customer Segmentation & Retention Analysis
-- Database table: customer_analysis
-- Run this query in DB Browser for SQLite.
-- Export as: cohort_retention_sql.csv

WITH customer_first_month AS (
    -- Find each customer's first purchase month
    SELECT
        "Customer ID",
        MIN(STRFTIME('%Y-%m', InvoiceDate)) AS cohort_month
    FROM customer_analysis
    GROUP BY "Customer ID"
),

customer_activity AS (
    -- Find each customer's active purchase months
    SELECT DISTINCT
        "Customer ID",
        STRFTIME('%Y-%m', InvoiceDate) AS activity_month
    FROM customer_analysis
),

cohort_data AS (
    -- Connect each active month to the customer's first purchase month
    SELECT
        a."Customer ID",
        f.cohort_month,
        a.activity_month,
        (
            (CAST(SUBSTR(a.activity_month, 1, 4) AS INTEGER)
             - CAST(SUBSTR(f.cohort_month, 1, 4) AS INTEGER)) * 12
            +
            (CAST(SUBSTR(a.activity_month, 6, 2) AS INTEGER)
             - CAST(SUBSTR(f.cohort_month, 6, 2) AS INTEGER))
            + 1
        ) AS cohort_index
    FROM customer_activity a
    JOIN customer_first_month f
        ON a."Customer ID" = f."Customer ID"
)

SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT "Customer ID") AS active_customers,
    FIRST_VALUE(COUNT(DISTINCT "Customer ID")) OVER (
        PARTITION BY cohort_month
        ORDER BY cohort_index
    ) AS cohort_size,
    ROUND(
        100.0 * COUNT(DISTINCT "Customer ID")
        / FIRST_VALUE(COUNT(DISTINCT "Customer ID")) OVER (
            PARTITION BY cohort_month
            ORDER BY cohort_index
        ),
        2
    ) AS retention_percentage
FROM cohort_data
GROUP BY cohort_month, cohort_index
ORDER BY cohort_month, cohort_index;
