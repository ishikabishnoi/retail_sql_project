# Retail Sales Analytics | SQL + Power BI

An end-to-end retail sales analytics project that uses **MySQL** for data analysis and **Power BI** for interactive visualization. The project answers real business questions related to sales performance, customer behavior, regional trends, and customer retention.

## Project Overview
This project analyzes a synthetic retail dataset to help a business understand:

* Revenue trends over time
* Best-selling products and categories
* Regional sales performance
* High-value customers
* Customer retention and churn risk

The analysis is performed using SQL, and the results are visualized through Power BI dashboard.

## Dataset
The project uses a synthetic e-commerce dataset consisting of four related tables:

| Table         | Description                             |
| ------------- | --------------------------------------- |
| `customers`   | Customer details and signup information |
| `products`    | Product information and pricing         |
| `orders`      | Order details                           |
| `order_items` | Product-level order information         |

> The dataset is synthetically generated for learning and portfolio purposes.

## Tools Used
* MySQL
* Power BI
* Python (Synthetic Data Generation)

## The Power BI dashboard includes:

* Monthly Revenue Trend
* Monthly Orders
* Revenue by Product Category
* Revenue by Region
* Top 5 Products by Revenue
* Top 10 Customers by Lifetime Spend
* Repeat Customer Rate
* Month-over-Month Revenue Growth

## Business Questions Answered
* How do revenue and orders change over time?
* Which products generate the highest revenue?
* Which product categories contribute the most to sales?
* Which regions perform the best?
* Who are the highest-value customers?
* What percentage of customers are repeat buyers?
* How is revenue growing month over month?
* Which product ranks highest within each category?
* How do customer cohorts compare?
* Which customers are at risk of churning?

## SQL Concepts Used
* JOINs
* Aggregate Functions (`SUM`, `COUNT`, `AVG`)
* Window Functions (`LAG`, `RANK`)
* Common Table Expressions (CTEs)
* Subqueries
* Date Functions
* Grouping & Sorting
  
## Future Improvements
* Add RFM customer segmentation
* Build interactive dashboard filters
* Forecast future sales trends
* Expand the dashboard with additional KPIs
