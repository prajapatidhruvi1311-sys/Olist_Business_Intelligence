# Olist Brazilian E-Commerce Business Intelligence Project

## Project Overview
An end-to-end Business Intelligence and SQL Analytics project using the Olist Brazilian E-Commerce dataset.

The project analyzes revenue trends, customer retention, cohort behavior, data quality, and payment anomalies using PostgreSQL, Python, Pandas, and data visualization.

## Tools & Technologies
- PostgreSQL
- pgAdmin 4
- Python
- Jupyter Notebook
- Pandas
- SQL
- Matplotlib
- Seaborn

## Dataset Overview
The project uses nine Olist dataset tables:

- Customers: 99,441 records
- Orders: 99,441 records
- Order Items: 112,650 records
- Order Payments: 103,886 records
- Order Reviews: 99,224 records
- Products: 32,951 records
- Sellers: 3,095 records
- Geolocation: 1,000,163 records
- Category Translation: 71 records

## Key Business Findings

### Revenue Analysis
- November 2017 recorded the highest monthly delivered-order revenue: R$1,153,528.05.
- Credit cards represented approximately 78.34% of recorded payment value.

### Customer Retention
- Unique customers: 96,096.
- Repeat customers: 2,997.
- Repeat purchase rate: 3.12%.

### Anomaly Analysis
- Nine zero-value payment records were identified across eight orders.
- These records require investigation rather than automatic deletion.

### Customer Inactivity
- 90.14% of delivered customers had no subsequent delivered purchase within the 90-day inactivity window.
- This is an inactivity indicator, not confirmed permanent churn.

## Project Structure
- `notebooks/`: Python EDA notebook.
- `sql/`: SQL analytics queries.
- `visuals/`: Project charts.
- `requirements.txt`: Python dependencies.

## Business Recommendations
1. Investigate customer retention opportunities through targeted repeat-purchase campaigns.
2. Analyze seasonal sales patterns to improve inventory planning.
3. Investigate zero-value payment records.
4. Monitor payment methods and category-level revenue.
5. Improve customer engagement after the first purchase.

## Author
Business Intelligence & SQL Analytics Capstone Project.