# NovaCart – E-commerce Sales Analytics

An end-to-end data analytics project focused on analyzing e-commerce sales, product performance, customer purchasing behaviour, and order returns using Python, MySQL, SQL, and Power BI.

## Project Overview

NovaCart is an e-commerce sales analytics project built to transform raw transactional data into meaningful business insights.

The project uses a dataset containing **1,200 e-commerce order records**. It involves data cleaning, preprocessing, exploratory data analysis, SQL-based business analysis, and interactive dashboard development.

The objective is to understand sales performance, identify profitable products and categories, evaluate customer purchasing patterns, compare sales channels, and monitor order returns and cancellations.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data cleaning and exploratory analysis |
| Pandas & NumPy | Data manipulation and preprocessing |
| Jupyter Notebook | Data analysis and documentation |
| MySQL | Database storage and management |
| SQL | Business queries and analytical insights |
| Power BI | Interactive dashboards and visualization |
| DAX | Measures and business KPIs |
| Git & GitHub | Version control and project management |
## Dataset Information

The project uses a synthetic e-commerce dataset containing 1,200 unique records after duplicate removal.

The dataset includes information about:

- Order IDs and order dates
- Customer IDs and geographical regions
- Sales channels and product details
- Product categories and quantities
- Unit prices, discounts, and costs
- Net sales and payment methods
- Order statuses and customer ratings

### Data Cleaning & Preprocessing

The raw dataset contained missing values, duplicate records, inconsistent formats, and invalid entries.

The following cleaning operations were performed using Python:

- Removed 35 exact duplicate records.
- Standardized product names, categories, sales channels, and payment methods.
- Handled missing and invalid customer ratings.
- Converted date columns into appropriate date formats.
- Converted financial columns into numeric data types.
- Investigated missing and inconsistent customer IDs.
- Identified invalid and suspicious quantity values and created cleaned values with tracking flags.
- Validated shipping dates against order dates.
- Preserved original values alongside cleaned columns for data traceability.

The final cleaned dataset contains **1,200 rows and 29 columns**, with no duplicate records.

### Dataset Source

The dataset used in this project is AI-generated synthetic e-commerce data created to simulate realistic retail transactions and business scenarios.

It was designed to include common data-quality challenges such as missing values, duplicate records, inconsistent formats, and invalid entries, providing an opportunity to demonstrate practical data cleaning, validation, and analytical techniques.

**Note:** This dataset is intended for educational and portfolio purposes only. It does not contain actual customer or business transaction records.

## Project Workflow

The project was completed through the following stages:

1. **Data Inspection:** Examined the raw dataset to understand its structure, identify data-quality issues, and assess missing or inconsistent values.

2. **Data Cleaning & Preprocessing:** Used Python, Pandas, and NumPy to remove duplicates, handle missing values, standardize fields, validate records, and prepare the cleaned dataset.

3. **Exploratory Data Analysis (EDA):** Analyzed sales trends, product performance, customer purchasing behaviour, regional performance, and order statuses using Python.

4. **Database Management:** Imported the cleaned dataset into MySQL for structured storage and further analysis.

5. **SQL Business Analysis:** Developed SQL queries to calculate key business metrics and investigate sales, profitability, customer behaviour, and returns.

6. **Dashboard Development:** Built a four-page interactive Power BI dashboard using DAX measures, visualizations, and interactive slicers to present key business insights.

7. **Version Control:** Organized and maintained the project using Git and GitHub.

## Key Business Insights

The analysis of qualifying delivered orders revealed the following findings:

- **Revenue & Profitability:** Generated total sales of 200,344.49 with an estimated gross profit of 98,799.49 and a gross profit margin of 49.31%.
- **Product Performance:** Monitors generated the highest product sales, while Water Bottles recorded the highest gross profit margin.
- **Category Performance:** Electronics was the leading category by sales, contributing 106,180.16 in revenue.
- **Sales Channels:** Website sales contributed the largest share of revenue, accounting for approximately 45.90% of total sales.
- **Customer Behaviour:** Identified 389 customers with valid customer IDs in the sales analysis, of whom 69.92% were repeat customers.
- **Order Returns:** The overall return rate was 11.82% when calculated against delivered and returned orders.
- **Order Cancellations:** Recorded 90 cancelled orders, representing 7.50% of all 1,200 records.

*Note: Financial metrics are based on qualifying delivered records. Gross profit is calculated before operating and other indirect expenses.*


## Power BI Dashboard

Developed a four-page interactive Power BI dashboard to explore different aspects of e-commerce performance.

### 1. Executive Overview
- Key performance indicators: Total Sales, Gross Profit, Profit Margin, Total Orders, Units Sold, and Average Order Value.
- Monthly sales trends.
- Sales breakdown by category, channel, and region.
- Order status distribution.
- Top-performing products by sales and profit.

### 2. Product Performance Analysis
- Product-level sales and gross profit comparison.
- Profit margin analysis.
- Units sold by product.
- Product performance summary.
- Top five products by profit margin.

### 3. Customer & Sales Channel Analysis
- Repeat versus one-time customer analysis.
- Customer order frequency.
- Top customers by sales.
- Sales and gross profit by channel.
- Sales channel performance summary.

### 4. Orders & Returns Analysis
- Order status distribution.
- Monthly order trends.
- Monthly return and cancellation rates.
- Return rate by product and category.

The dashboard includes interactive slicers for **Region, Category, Sales Channel, and Order Date**, allowing users to explore the data dynamically.

## Repository Structure

```text
NovaCart-Analytics/
│
├── dashboard/
│   └── NovaCart_Sales_Dashboard.pbix
│
├── data/
│   ├── raw/
│   │   └── novacart_ecommerce_messy_sales.csv
│   │
│   └── cleaned/
│       ├── novacart_after_duplicates.csv
│       ├── novacart_ecommerce_cleaned.csv
│       └── novacart_import.csv
│
├── notebooks/
│   ├── 02_data_cleaning.ipynb
│   └── 03_exploratory_analysis.ipynb
│
├── sql/
│   └── analysis.sql
│
├── .gitignore
└── README.md
```

## How to Explore the Project

To explore the project locally:

1. **Clone the Repository**
   ```bash
   git clone https://github.com/ftsanu/NovaCart-Analytics.git
   ```

2. **Explore the Jupyter Notebooks**
   - Open the project in VS Code.
   - Start with `02_data_cleaning.ipynb` to understand the data-cleaning process.
   - Open `03_exploratory_analysis.ipynb` to explore the analysis and findings.

3. **Explore SQL Analysis**
   - Import the cleaned dataset into MySQL.
   - Open `sql/analysis.sql` and execute the queries to explore business metrics and insights.

4. **Explore the Power BI Dashboard**
   - Open `dashboard/NovaCart_Sales_Dashboard.pbix` using Power BI Desktop.
   - Interact with the dashboard pages and slicers to explore the results.