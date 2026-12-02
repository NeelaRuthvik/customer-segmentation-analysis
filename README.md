
# Customer Segmentation & Retention Analysis

An end-to-end e-commerce analytics project using **Python, SQL, SQLite, and Jupyter Notebook** to understand sales performance, customer purchasing behaviour, customer value, and retention.

**Live Dashboard:** https://commerce-compass-insight-studio.lovable.app/

**GitHub Repository:** https://github.com/NeelaRuthvik/customer-segmentation-analysis

---

## 1. Project Overview

This project analyzes the **UCI Online Retail II** transaction dataset. It covers data preparation, exploratory data analysis (EDA), SQL-based business analysis, RFM customer segmentation, and cohort retention analysis.

The objective is to transform raw transaction data into meaningful business insights that support customer relationship management, retention strategies, and data-driven decision-making.

## 2. Business Questions

- How much revenue is generated, and how does it change over time?
- Which products generate the highest revenue and sales volume?
- Who are the highest-value customers?
- What percentage of customers make repeat purchases?
- Which customers are Champions, Loyal, New, At Risk, or Lost?
- How does customer retention change after the first purchase?

## 3. Dataset

- **Source:** [UCI Machine Learning Repository – Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
- **Original records:** Approximately 1.07 million transactions
- **Period:** December 2009 – December 2011
- **Original columns:** Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer ID, Country

The dataset contains cancellations, returns, missing values, and duplicate records. These were examined during the data preparation process.

**Note:** Raw and cleaned transaction files and the SQLite database are excluded from this repository. Download the original dataset from UCI to reproduce the workflow.

## 4. Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data preparation and analysis |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SQL | Business analysis and querying |
| SQLite | Database management |
| Jupyter Notebook | Analysis and documentation |
| Lovable | Interactive dashboard |

## 5. Project Workflow

1. **Data Preparation:** Loaded the source workbook, examined data quality, handled duplicates and invalid transactions, and prepared analysis-ready data.
2. **Database Development:** Stored transaction data in SQLite and created indexes for analytical queries.
3. **Exploratory Data Analysis:** Analyzed revenue trends, product performance, and customer purchasing behaviour.
4. **SQL Analysis:** Performed sales, product, customer, RFM, and cohort analysis using SQL.
5. **RFM Segmentation:** Calculated Recency, Frequency, and Monetary metrics to classify customers into meaningful segments.
6. **Cohort Analysis:** Grouped customers by their first purchase month and measured subsequent monthly activity.
7. **Dashboard Development:** Created an interactive dashboard to present important business KPIs and insights.

## 6. Key Business Results

The following results are based on the prepared customer-analysis dataset.

| KPI | Result |
|---|---:|
| Total Customers | 5,878 |
| Total Orders | 36,969 |
| Total Revenue | £17,374,804.27 |
| Total Quantity Sold | 10,513,952 |
| Average Order Value | £469.98 |
| Average Revenue per Customer | £2,955.90 |
| Repeat Customers | 4,255 |
| One-Time Customers | 1,623 |
| Repeat Purchase Rate | 72.39% |

## 7. RFM Customer Segmentation

RFM analysis was used to classify customers based on:

- **Recency:** How recently a customer made a purchase.
- **Frequency:** How often a customer made purchases.
- **Monetary:** How much revenue a customer generated.

### Customer Segments

| Customer Segment | Customers | Percentage |
|---|---:|---:|
| Champions | 1,813 | 30.84% |
| At Risk | 1,284 | 21.84% |
| Lost Customers | 934 | 15.89% |
| Others | 875 | 14.89% |
| Potential Loyalists | 430 | 7.32% |
| New Customers | 321 | 5.46% |
| Loyal Customers | 221 | 3.76% |

**Key Insight:** Champions contributed approximately 75.7% of total revenue, highlighting the importance of retaining high-value customers.

## 8. Sales and Retention Insights

- November 2010 recorded the highest monthly revenue at approximately £1.17 million.
- Revenue increased significantly between September and November in both 2010 and 2011.
- Approximately 72.39% of customers made repeat purchases.
- Cohort analysis was used to understand customer retention over time.
- December 2011 contains only partial-month data, ending on December 9.

## 9. Repository Structure

```text
customer-segmentation-analysis/
│
├── data/
│   └── processed/
│       ├── cohort_customer_counts.csv
│       ├── cohort_retention_matrix.csv
│       └── rfm_customer_segments.csv
│
├── notebooks/
│   ├── 01_data_preparation_and_database.ipynb
│   ├── 02_eda_and_business_analysis.ipynb
│   ├── 03_rfm_customer_segmentation.ipynb
│   └── 04_business_insights.ipynb
│
├── reports/
│   └── SQL outputs/
│
├── sql/
│   ├── 02_sales_analysis.sql
│   ├── 03_product_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_rfm_segmentation.sql
│   └── 06_cohort_analysis.sql
│
├── requirements.txt
├── .gitignore
└── README.md
```

## 10. How to Run the Project

### Step 1: Clone the Repository

```bash
git clone https://github.com/NeelaRuthvik/customer-segmentation-analysis.git

cd customer-segmentation-analysis
```

### Step 2: Create a Virtual Environment

```bash
python -m venv .venv
```

### Step 3: Activate the Environment

For Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

### Step 4: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 5: Download the Dataset

Download the Online Retail II dataset from:

https://archive.ics.uci.edu/dataset/502/online+retail+ii

Place the downloaded workbook inside:

```text
data/raw/
```

### Step 6: Run Jupyter Notebook

```bash
jupyter notebook
```

Run the notebooks in numerical order, starting with:

`01_data_preparation_and_database.ipynb`

**Note:** The data preparation notebook creates the local database and cleaned data files required by later notebooks. Run the notebooks using the project directory structure.

## 11. Interactive Dashboard

Explore the interactive dashboard built using Lovable:

**[Commerce Compass Insight Studio – View Dashboard](https://commerce-compass-insight-studio.lovable.app/)**

The dashboard presents:

- Revenue and sales KPIs
- Customer metrics
- Monthly revenue trends
- Repeat customer analysis
- Business performance insights

## 12. Limitations

- The analysis uses historical transaction data and does not predict future customer behaviour.
- Revenue and customer metrics depend on the filters applied during data preparation.
- Unusual high-quantity transactions require further investigation before being treated as errors.
- December 2011 contains incomplete data.
- Raw datasets, cleaned datasets, and the SQLite database are excluded from GitHub and must be recreated locally.

## 13. Author

**Neela Ruthvik Chandra**

GitHub: https://github.com/NeelaRuthvik

Project Repository: https://github.com/NeelaRuthvik/customer-segmentation-analysis

Live Dashboard: https://commerce-compass-insight-studio.lovable.app/
