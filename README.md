# Indian Food Delivery Analytics

**End-to-End Data Analytics Project | Excel · MySQL · Power BI**

## Project Overview

The Indian food delivery industry is highly competitive, with platforms competing on order volume, revenue, customer experience and operational efficiency.

This project analyses **1 million food delivery records** to explore ordering trends, platform performance, revenue contribution, payment preferences and order cancellations.

The objective is to transform raw data into meaningful business insights through data cleaning, SQL-based analysis and interactive Power BI dashboards.

> **Dataset Disclaimer:** This dataset was synthetically generated and may not reflect real-world data. The analysis and findings are intended for educational and portfolio demonstration purposes only.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| MySQL | Data storage, SQL queries and exploratory analysis |
| Power BI | Data modelling, DAX measures and dashboard development |
| VS Code | SQL development and project management |

## Dataset Information

- **Total Records:** 1,000,000
- **Total Columns:** 22
- **Analysis Period:** January 2025 – November 2026
- **Data Format:** CSV
- **Database:** MySQL

### Key Data Categories

- **Order information:** Order ID, order date
- **Customer information:** Name, age, gender, city and state
- **Platform information:** Delivery platform and cuisine preference
- **Transaction information:** Food bill, discounts, delivery fee and gross order value
- **Operational information:** Payment method, customer rating and cancellation status

## Project Workflow

1. **Data Cleaning:** Prepared the raw CSV dataset using Excel, including standardising identifiers and correcting data inconsistencies.
2. **Database Setup:** Created a MySQL database and imported the cleaned dataset.
3. **Data Quality Checks:** Examined missing values, duplicate records, date ranges and data consistency.
4. **SQL Analysis:** Performed exploratory analysis to investigate platform performance, revenue, customer behaviour and cancellations.
5. **Power BI Development:** Created interactive dashboards using DAX measures, charts, KPI cards and date filters.

## Power BI Dashboards

### 1. Insights Overview

This dashboard provides a consolidated view of overall business performance.

<img width="578" height="320" alt="image" src="https://github.com/user-attachments/assets/783ec92e-2d2b-4d14-acaf-b24624c1247f" />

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

<img width="574" height="313" alt="image" src="https://github.com/user-attachments/assets/bf03fa21-d29c-4e68-952a-6ba3e2c758d8" />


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

## Important Analytical Limitation

The dataset does not contain a unique Customer ID. Customer-level analysis therefore uses customer names as a proxy identifier.

As a result, customer counts and related metrics may not represent distinct real-world individuals. Customers sharing the same name may be counted together, while name variations may cause the same individual to be counted separately.

## Repository Structure

```text
Indian-Food-Delivery-Analytics/
│
├── dataset/
│   ├── original_data.csv
│   └── original_data - Cleaned.csv
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_data_cleaning.sql
│   └── 04_eda.sql
│
├── documentation/
│   └── data_dictionary.md
│
├── dashboard/
│   └── Indian_Food_Delivery_Analytics.pbix
│
└── README.md
```

## Key Learning Outcomes

- Working with a large dataset containing one million records.
- Cleaning and preparing data for analysis.
- Importing and managing datasets using MySQL.
- Writing SQL queries for exploratory data analysis.
- Developing DAX measures and interactive Power BI dashboards.
- Translating analytical results into business-oriented insights.

## Disclaimer

This project is an independent educational and portfolio project. The dataset was synthetically generated and may not reflect actual market conditions, customer behaviour, or the financial performance of any food delivery platform.
