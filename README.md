Customer Segmentation & Retention Analysis
An end-to-end e-commerce analytics project using Python, SQL, SQLite, and Jupyter Notebook to understand sales performance, customer purchasing behaviour, customer value, and retention.

Live dashboard: https://commerce-compass-insight-studio.lovable.app/
GitHub repository: https://github.com/NeelaRuthvik/customer-segmentation-analysis
Project Overview
This project analyzes the UCI Online Retail II transaction dataset. It covers data preparation, exploratory data analysis, SQL-based business analysis, RFM customer segmentation, and cohort retention analysis.

The goal is to turn raw transaction records into useful business insights that can support customer relationship management, retention initiatives, and sales decisions.
Business Questions
- How much revenue is generated, and how does it change over time?
- Which products generate the most revenue and sales volume?
- Who are the highest-value customers?
- What proportion of customers make repeat purchases?
- Which customers are Champions, Loyal, New, At Risk, or Lost?
- How does customer retention change after a customer's first purchase?
Dataset
- Source: UCI Machine Learning Repository – Online Retail II
- Original size: approximately 1.07 million transaction records
- Period: December 2009 to December 2011
- Original columns: Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer ID, Country
The original dataset contains cancellations, returns, missing values, and duplicate records. These characteristics were examined during data preparation rather than assuming every row represented a valid sale.
The raw and cleaned transaction files and SQLite database are excluded from this repository. Download the original dataset from the UCI source above to reproduce the preparation workflow.

Tools & Technologies
Tool	Purpose
Python	Data preparation and analysis
Pandas, NumPy	Data cleaning and manipulation
Matplotlib, Seaborn	Data visualization
SQL	Business queries and aggregations
SQLite	Local analytical database
Jupyter Notebook	Analysis workflow and documentation
Lovable	Interactive dashboard


Project Workflow
1. Data preparation: Loaded the source workbook, inspected data quality, handled duplicates and invalid transaction records, and created analysis-ready data.
2. Database development: Stored transaction data in SQLite and created indexes to support analytical queries.
3. Exploratory data analysis: Examined revenue trends, product performance, and customer purchasing behaviour.
4. SQL analysis: Queried sales KPIs, monthly and yearly revenue, product rankings, customer metrics, RFM metrics, and cohort retention.
5. RFM segmentation: Calculated Recency, Frequency, and Monetary values and grouped customers into actionable segments.
6. Cohort analysis: Grouped customers by first purchase month and measured subsequent monthly activity.
7. Dashboard: Presented key performance indicators and business trends in an interactive dashboard.
Key Results
The following results are based on the prepared customer-analysis dataset:
Metric	Result
Customers	5,878
Orders	36,969
Revenue	£17,374,804.27
Quantity sold	10,513,952
Average order value	£469.98
Average revenue per customer	£2,955.90
Repeat customers	4,255 (72.39%)
One-time customers	1,623 (27.61%)


RFM Customer Segmentation
Customers were grouped using Recency, Frequency, and Monetary scores.
Customer segment	Customers	Share
Champions	1,813	30.84%
At Risk	1,284	21.84%
Lost Customers	934	15.89%
Others	875	14.89%
Potential Loyalists	430	7.32%
New Customers	321	5.46%
Loyal Customers	221	3.76%


Champions contributed approximately 75.7% of total revenue in the analysis.
Sales and Retention Observations
- November 2010 was the highest-revenue month in the analyzed monthly results, at approximately £1.17 million.
- Revenue increased strongly during September to November in both 2010 and 2011.
- The December 2011 data is partial, ending on December 9, and should not be compared directly with complete months.
- Cohort analysis measures customer activity after the month of first purchase. Unavailable future cohort periods are treated as missing values, not zero retention.
Repository Structure
customer-segmentation-analysis/
├── data/
│   └── processed/
│       ├── cohort_customer_counts.csv
│       ├── cohort_retention_matrix.csv
│       └── rfm_customer_segments.csv
├── notebooks/
│   ├── 01_data_preparation_and_database.ipynb
│   ├── 02_eda_and_business_analysis.ipynb
│   ├── 03_rfm_customer_segmentation.ipynb
│   └── 04_business_insights.ipynb
├── reports/
│   └── SQL outputs/
├── sql/
│   ├── 02_sales_analysis.sql
│   ├── 03_product_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_rfm_segmentation.sql
│   └── 06_cohort_analysis.sql
├── .gitignore
├── requirements.txt
└── README.md
How to Run the Project
1. Clone the repository
git clone https://github.com/NeelaRuthvik/customer-segmentation-analysis.git
cd customer-segmentation-analysis
2. Create and activate a virtual environment
Windows PowerShell:
python -m venv .venv
.\.venv\Scripts\Activate.ps1
3. Install dependencies
pip install -r requirements.txt
4. Download the dataset
Download the Online Retail II dataset from the UCI dataset page and place the workbook in:
data/raw/
5. Run the notebooks
Open Jupyter Notebook:
jupyter notebook
Run the notebooks in numerical order, beginning with 01_data_preparation_and_database.ipynb.
The notebooks use relative paths. Run them from the project structure shown above. The data preparation notebook creates the local database and cleaned data files required by later analysis steps.

Dashboard
Explore the interactive dashboard:

Commerce Compass Insight Studio

The dashboard presents sales and customer KPIs, revenue trends, and customer analysis.
Limitations & Notes
- The analysis is based on historical transactions and does not forecast future customer behaviour.
- Revenue and customer metrics depend on the transaction filters applied during preparation.
- The source includes unusual high-quantity transactions. These should be investigated and interpreted carefully rather than removed without evidence.
- December 2011 is incomplete in the source data.
- The local SQLite database and raw/cleaned datasets are not included in GitHub; they can be recreated by following the notebook workflow.
Author
Neela Ruthvik Chandra
- GitHub: NeelaRuthvik
- Project repository: Customer Segmentation & Retention Analysis
- Dashboard: Commerce Compass Insight Stu
