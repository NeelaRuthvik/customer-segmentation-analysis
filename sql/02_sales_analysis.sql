/*
PROJECT: Customer Segmentation and Retention Analysis
FILE: 02_sales_analysis.sql
DATABASE: SQLite (retail.db)
PURPOSE: Sales KPIs, average order value, monthly/yearly sales,
         month-over-month revenue growth, and top revenue months.

HOW TO USE IN DB BROWSER FOR SQLITE:
1. Open database/retail.db.
2. Open the Execute SQL tab.
3. Open this file and paste its contents into the SQL editor.
4. Execute each SELECT statement separately to export each result set.
   (You can also use Execute All SQL to view all result sets, but export
    each query's result grid separately.)
5. Save CSV outputs in reports/sql_outputs/.

SOURCE TABLE: customer_analysis
Revenue is based on the valid customer purchase records in this table.
It excludes records filtered out during customer-analysis preparation.
*/

-- ============================================================
-- 1. OVERALL SALES KPIs
-- Export as: sales_kpis.csv
-- ============================================================

SELECT
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT "Customer ID") AS Total_Customers,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(AVG(Revenue), 2) AS Average_Line_Revenue
FROM customer_analysis;


-- ============================================================
-- 2. AVERAGE ORDER VALUE (AOV)
-- Export as: average_order_value.csv
-- ============================================================

SELECT
    ROUND(AVG(Order_Revenue), 2) AS Average_Order_Value
FROM (
    SELECT
        Invoice,
        SUM(Revenue) AS Order_Revenue
    FROM customer_analysis
    GROUP BY Invoice
);


-- ============================================================
-- 3. MONTHLY REVENUE ANALYSIS
-- Export as: monthly_revenue.csv
-- ============================================================

SELECT
    strftime('%Y-%m', InvoiceDate) AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM customer_analysis
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY Sales_Month;


-- ============================================================
-- 4. YEARLY REVENUE ANALYSIS
-- Export as: yearly_revenue.csv
-- NOTE: 2009 and 2011 are partial years in this dataset.
-- ============================================================

SELECT
    strftime('%Y', InvoiceDate) AS Sales_Year,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    COUNT(DISTINCT Invoice) AS Total_Orders,
    COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM customer_analysis
GROUP BY strftime('%Y', InvoiceDate)
ORDER BY Sales_Year;


-- ============================================================
-- 5. MONTH-OVER-MONTH REVENUE GROWTH
-- Export as: monthly_revenue_growth.csv
-- SQL concepts: CTE, LAG(), window function
-- ============================================================

WITH MonthlySales AS (
    SELECT
        strftime('%Y-%m', InvoiceDate) AS Sales_Month,
        SUM(Revenue) AS Monthly_Revenue
    FROM customer_analysis
    GROUP BY strftime('%Y-%m', InvoiceDate)
),
RevenueComparison AS (
    SELECT
        Sales_Month,
        Monthly_Revenue,
        LAG(Monthly_Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Month_Revenue
    FROM MonthlySales
)
SELECT
    Sales_Month,
    ROUND(Monthly_Revenue, 2) AS Monthly_Revenue,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Month_Revenue,
    ROUND(
        Monthly_Revenue - Previous_Month_Revenue,
        2
    ) AS Revenue_Difference,
    ROUND(
        (Monthly_Revenue - Previous_Month_Revenue) * 100.0
        / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS MoM_Growth_Percentage
FROM RevenueComparison
ORDER BY Sales_Month;


-- ============================================================
-- 6. TOP 10 REVENUE-GENERATING MONTHS
-- Export as: top_10_revenue_months.csv
-- ============================================================

SELECT
    strftime('%Y-%m', InvoiceDate) AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM customer_analysis
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY Monthly_Revenue DESC
LIMIT 10;
