# Indian Food Delivery Analytics

**End-to-End Data Analytics Project | Excel · MySQL · Power BI**

## Project Overview

The Indian food delivery industry is highly competitive, with platforms competing on order volume, revenue, customer experience and operational efficiency.

This project analyses **1 million food delivery records** to explore ordering trends, platform performance, revenue contribution, customer preferences, payment behaviour and order cancellations.

The objective is to transform raw data into meaningful business insights through data cleaning, SQL-based analysis and interactive Power BI dashboards.

> **Dataset Disclaimer:** This dataset was synthetically generated and may not reflect real-world data. The analysis and findings are intended for educational and portfolio demonstration purposes only.

## Problem Statement

Food delivery platforms operate in a competitive environment where understanding customer preferences, revenue patterns and operational performance is essential for making informed business decisions.

However, analysing order volume alone does not provide a complete picture of business performance. Revenue contribution, profitability, customer behaviour, payment preferences and order cancellations must also be evaluated.

This project aims to address the following business problems:

1. **Sales Performance:** How do order volume, gross order value and average order value vary over time?
2. **Platform Performance:** Which delivery platforms contribute the most to order volume, revenue and net profit?
3. **Customer Behaviour:** What are the most preferred cuisines, meal slots and payment methods?
4. **Geographical Performance:** Which cities contribute the most to overall gross order value?
5. **Operational Efficiency:** What percentage of orders are cancelled, and how do cancellation rates differ across platforms?
6. **Subscription Impact:** How do Pro subscribers and non-subscribers differ in average order value and discount usage?

**Project Objective:** Use Excel, MySQL and Power BI to investigate these questions, identify meaningful patterns and translate the findings into business-oriented insights.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| MySQL | Data storage, SQL queries and exploratory data analysis |
| Power BI | Data modelling, DAX measures and dashboard development |
| VS Code | SQL development and project management |

## Dataset Information

- **Total Records:** 1,000,000
- **Total Columns:** 22
- **Analysis Period:** January 2025 – November 2026
- **Data Format:** CSV
- **Database:** MySQL

### Key Data Categories

- **Order information:** Order ID and order date
- **Customer information:** Name, age, gender, city and state
- **Platform information:** Delivery platform and cuisine preference
- **Transaction information:** Food bill, discounts, delivery fee and gross order value
- **Operational information:** Payment method, delivery time, customer rating and cancellation status

## Project Workflow

1. **Data Cleaning:** Prepared the raw CSV dataset using Excel, including standardising identifiers and correcting data inconsistencies.
2. **Database Setup:** Created a MySQL database and imported the cleaned dataset.
3. **Data Quality Checks:** Examined missing values, duplicate records, date ranges and data consistency.
4. **SQL Analysis:** Performed exploratory analysis to investigate platform performance, revenue, customer behaviour and cancellations.
5. **Power BI Development:** Created interactive dashboards using DAX measures, charts, KPI cards and date filters.
6. **Business Insights:** Interpreted analytical findings to identify performance patterns and potential areas for further investigation.

## SQL Analysis & Queries

MySQL was used to perform data validation, data cleaning, exploratory data analysis and business performance comparisons.

### SQL Concepts & Techniques Used

- Database and table creation
- Data import and data type management
- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`
- Grouping and sorting: `GROUP BY`, `ORDER BY`
- Conditional analysis using `CASE WHEN`
- Filtering and conditional aggregation
- Joins for data correction and validation
- Date functions and date-based analysis
- Subqueries and analytical comparisons

### Key Business Questions Explored Using SQL

| Business Question | SQL Analysis |
|---|---|
| Which platforms generate the highest order volume? | Order count grouped by delivery platform |
| Which cities contribute the most revenue? | City-wise gross order value |
| What is the cancellation rate across platforms? | Cancelled orders compared with total orders |
| Which payment methods are most popular? | Transaction count and gross order value by payment method |
| How do subscribers and non-subscribers differ? | Average order value and discount comparison |
| Which cuisines receive the most orders? | Cuisine-wise order distribution |
| Which platforms generate the highest net profit? | Aggregated platform net profit |

### SQL Scripts

The repository contains four SQL scripts covering the analysis workflow:

1. [`01_database_setup.sql`](./01_database_setup.sql) – Database and table creation.
2. [`02_data_quality_checks.sql`](./02_data_quality_checks.sql) – Data validation and quality checks.
3. [`03_data_cleaning.sql`](./03_data_cleaning.sql) – Data cleaning operations.
4. [`04_eda.sql`](./04_eda.sql) – Exploratory data analysis and business insights.

## Key Findings & Analytical Outcomes

The analysis of 1 million synthetic food delivery records revealed the following patterns:

| Metric | Analytical Finding |
|---|---|
| Total Orders | 1,000,000 |
| Gross Order Value | Approximately ₹878.98 million |
| Average Order Value | Approximately ₹878.98 |
| Overall Cancellation Rate | 3.01% |
| UPI Transaction Share | 67.98% |
| Top Platform by Orders | Zomato |
| Top Platform by Gross Order Value | Zomato |
| Highest Platform Net Profit | Zomato |
| Lowest Platform Cancellation Rate | Eatsure |

### Customer Subscription Analysis

- Pro subscribers recorded an average discount of approximately ₹240.03 per order.
- Non-subscribers recorded an average discount of approximately ₹72.08 per order.
- Non-subscribers had a higher average order value of approximately ₹971.21, compared with ₹751.96 for Pro subscribers.

### Business Takeaways

- **Platform Performance:** Order volume, revenue contribution and profitability should be evaluated together rather than independently.
- **Payment Behaviour:** UPI is the dominant payment method in the dataset, accounting for approximately 68% of transactions.
- **Subscription Behaviour:** Pro subscribers received higher average discounts, while non-subscribers recorded a higher average order value.
- **Operational Performance:** The overall cancellation rate was approximately 3%, with some variation across delivery platforms.
- **Geographical Performance:** City-level analysis helps identify locations contributing the most to gross order value.

These findings demonstrate how SQL analysis and interactive dashboards can help organise large datasets and support data-driven business discussions.

## Power BI Dashboards

### 1. Insights Overview

This dashboard provides a consolidated view of overall business performance.

<img width="578" height="320" alt="Insights Overview Dashboard" src="https://github.com/user-attachments/assets/783ec92e-2d2b-4d14-acaf-b24624c1247f" />

**Key metrics include:**

- Total Orders
- Gross Order Value
- Average Order Value
- Platform Net Profit
- Cancellation Rate
- Monthly Order Trends
- City-wise Gross Order Value
- Orders by Platform and Payment Method
- Cuisine-wise Order Distribution

### 2. Delivery Platform Performance

This dashboard compares delivery platforms across key performance indicators.

<img width="574" height="313" alt="Delivery Platform Performance Dashboard" src="https://github.com/user-attachments/assets/bf03fa21-d29c-4e68-952a-6ba3e2c758d8" />

**Key metrics include:**

- Total Platforms
- Highest Platform Profit
- Top Platform by Orders
- Lowest Cancellation Rate
- Orders by Delivery Platform
- Gross Order Value by Platform
- Platform Net Profit
- Order Share by Platform
- Average Order Value
- Cancellation Rate by Platform

## Important Analytical Limitations

### 1. Synthetic Dataset

The dataset was synthetically generated and may not reflect actual market conditions, customer behaviour, platform performance or financial results. All findings should be interpreted as analytical demonstrations rather than verified industry insights.

### 2. Customer Identification

The dataset does not contain a unique Customer ID. Customer-level analysis therefore uses customer names as a proxy identifier.

As a result, customer counts and related metrics may not represent distinct real-world individuals. Customers sharing the same name may be counted together, while name variations may cause the same individual to be counted separately.

## Repository Structure

```text
Indian-Food-Delivery-Analytics/
│
├── dashboard/
│   ├── Indian-Food-Delivery-Analytics.pbix
│   └── README.md
│
├── documentation/
│   └── data_dictionary.md
│
├── 01_database_setup.sql
├── 02_data_quality_checks.sql
├── 03_data_cleaning.sql
├── 04_eda.sql
│
└── README.md
```

## Key Learning Outcomes

- Working with a large dataset containing one million records.
- Cleaning and preparing data for analysis using Excel.
- Importing and managing large datasets using MySQL.
- Writing SQL queries for data validation and exploratory analysis.
- Comparing business performance across multiple dimensions.
- Developing DAX measures and interactive Power BI dashboards.
- Translating analytical results into business-oriented insights.
- Understanding the importance of data quality and analytical limitations.

## Disclaimer

This project is an independent educational and portfolio project. The dataset was synthetically generated and may not reflect actual market conditions, customer behaviour, or the financial performance of any food delivery platform. The analysis and findings are intended solely for learning and portfolio demonstration purposes.
