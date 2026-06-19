# Retail Sales SQL Analysis

A SQL portfolio project analyzing transactional retail data to answer
real business questions around revenue trends, product performance,
customer value, and churn risk.

## Problem Statement

A mid-sized e-commerce retailer wants to understand:
- Where their revenue is coming from (products, categories, regions)
- Who their most valuable customers are
- Whether growth is accelerating or slowing month over month
- Which customers are at risk of churning

This project answers those questions using only SQL — no external
BI tool required, though the output is structured to plug directly
into Power BI / Tableau / Excel for visualization.

## Dataset

Synthetic but realistic retail transaction data, generated to mimic
a real e-commerce schema:

| Table | Rows | Description |
|---|---|---|
| `customers` | 200 | Customer ID, name, city, region, signup date |
| `products` | 24 | Product ID, name, category, unit price |
| `orders` | 1,560 | Order ID, customer, date, region |
| `order_items` | 3,840 | Line-item level: order, product, quantity |

Spans Jan 2024 – mid 2025. Five product categories: Electronics,
Home & Kitchen, Apparel, Beauty, Stationery.

> Note: data is synthetically generated (see `generate_data.py`) to
> avoid licensing issues with public datasets, while preserving a
> realistic schema and realistic business patterns (seasonality,
> repeat customers, churn).

## Tools Used
- **MySQL 8.0+** for the database and queries (tested on MariaDB 10.11,
  fully compatible with MySQL 8.0+ — window functions require MySQL
  8.0 or MariaDB 10.2+)
- **Python** for synthetic data generation
- **CSV exports** included for direct use in Excel / Power BI / Tableau

## Files
- `mysql_schema_and_data.sql` — **run this first.** Creates the
  database, tables, and loads all the data
- `analysis_queries_mysql.sql` — 10 business-question SQL queries,
  run this after the schema/data file
- `generate_data.py` — Python script that originally generated the
  synthetic dataset (shows schema design thinking)
- `customers.csv`, `products.csv`, `orders.csv`, `order_items.csv` —
  flat exports for direct use in Excel / Power BI / Tableau

## Key Queries & Insights

1. **Monthly revenue & order trend** — tracks growth/decline over time
2. **Top 5 products by revenue** — Cotton T-Shirt, Notebook Set, and
   Power Bank are the top revenue drivers
3. **Revenue by category** — Electronics leads at ~30% of total revenue
4. **Regional performance** — South region leads in order volume;
   West has the highest average order value
5. **Top 10 customers by lifetime spend** — surfaces highest-value
   customers for retention targeting
6. **Repeat customer rate** — measures how much revenue comes from
   repeat vs one-time buyers
7. **Month-over-month growth rate** — uses `LAG()` window function to
   calculate % growth between consecutive months
8. **Top product per category** — uses `RANK()` to find category
   leaders, not just overall bestsellers
9. **Cohort analysis by signup month** — compares average spend across
   acquisition cohorts
10. **Churn risk identification** — flags customers with no orders in
    90+ days for win-back campaigns

## Skills Demonstrated
- Multi-table joins (`JOIN` across 4 tables)
- Aggregation (`SUM`, `COUNT`, `AVG`)
- Window functions (`LAG`, `RANK`, `PARTITION BY`)
- Subqueries and CTEs (`WITH`)
- Date functions (`strftime`, `julianday`)
- Business-question framing (translating a vague ask into a query)

## How to Run
```bash
# Step 1: create the database and load data
mysql -u root -p < mysql_schema_and_data.sql

# Step 2: run the analysis queries
mysql -u root -p retail_analysis < analysis_queries_mysql.sql

# Or open both files in MySQL Workbench and run them in order
```

## Possible Extensions
- Build a Power BI / Tableau dashboard on top of the CSV exports
- Add RFM (Recency, Frequency, Monetary) customer segmentation
- Forecast next month's revenue using a simple moving average
