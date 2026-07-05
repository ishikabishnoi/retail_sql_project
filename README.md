# Retail Sales Analysis | SQL + Power BI

**End-to-end analytics project** combining SQL data analysis with interactive Power BI dashboards to uncover actionable business insights from retail operations.

---

## 📊 Project Overview

This project demonstrates a complete analytics workflow:
1. **Synthetic data generation** using Python
2. **SQL-based exploratory analysis** of sales, customers, products, and regional performance  
3. **Power BI dashboards** for stakeholder communication

**Real-world business questions answered:**
- What are revenue trends and month-over-month growth patterns? (24.07M total, declining trend visible)
- Which products and categories drive the most revenue? (Electronics #1 at 29.69%; Cotton T-Shirt leads products)
- How do regions compare in sales performance? (South > West > North)
- Who are the highest-value customers? (Top 10 identified; 100% repeat purchase rate)
- What is customer retention like? (100% of tracked customers made repeat purchases)
- How does average order value compare to total order count? (15.47K avg, 2K orders)

---

## 🛠️ Tech Stack

| Component | Tools |
|-----------|-------|
| **Database** | MySQL 8.0+ |
| **Analysis** | SQL (Window Functions, CTEs, Aggregations) |
| **Visualization** | Power BI Desktop |
| **Data Generation** | Python 3.x (Pandas, NumPy, Faker) |

---

## 📈 Key Analyses & Insights

### 1. **Revenue & Volume Trends**
- **Monthly Revenue Trend:** Shows declining revenue from ~20M (early 2024) to ~9M (late 2025)
- **Total Revenue:** 24.07M across dataset
- **Month-over-Month Growth %:** Tracks both revenue and growth percentage changes year-over-year
- **Finding:** Clear seasonality with declining trend suggests market saturation or seasonal downturn

**SQL Concepts Used:** Window Functions (`LAG`), `SUM()`, `DATE_TRUNC()`, `DATE_FORMAT()`

### 2. **Product Performance (Top 5)**
- Cotton T-Shirt leads with highest revenue
- Notebook Set, Power Bank, Wireless Earbuds, and Sunscreen SPF round out top 5
- **Top Product Revenue:** 2.11M for single best-performing product

**SQL Concepts Used:** CTEs, `RANK()`, `JOIN`, `GROUP BY`, `ORDER BY ... LIMIT 5`

### 3. **Regional Performance**
- **South Region** leads in sales volume
- **West Region** shows strong secondary performance
- **North Region** represents smallest market segment
- Regional distribution relatively balanced (South > West > North)

**SQL Concepts Used:** Aggregations, `GROUP BY`, Multi-table `JOIN`

### 4. **Customer Segmentation**
- **Top 10 Customers:** Lifetime spend visualization shows concentration of value
- **Repeat Customers:** 100% repeat purchase rate indicates strong customer retention
- **Avg Order Value:** 15.47K shows high transaction values typical of B2B or premium retail

**SQL Concepts Used:** Subqueries, Window Functions, CTEs, `COUNT(DISTINCT)`

### 5. **Category Analysis (5 Categories)**
- **Electronics** dominates at 29.69% of revenue
- **Apparel** second at 22.16%
- **Home & Kitchen** at 17.5%
- **Beauty** at 16.36%
- **Stationery** at 14.29%
- Categories fairly distributed with no extreme skew

**SQL Concepts Used:** `HAVING`, Aggregations, `GROUP BY`

---

## 📊 Dashboard 
<img width="1315" height="726" alt="Screenshot (284)" src="https://github.com/user-attachments/assets/a1e49cf7-334d-43d7-b3c4-899ff27dde69" />

---

## 💡 SQL Techniques Demonstrated

This project applies a range of SQL skills relevant to data analyst roles:

| Technique | Example Use Case |
|-----------|------------------|
| **Window Functions** (`LAG`, `RANK`, `ROW_NUMBER`) | MoM growth, product ranking, customer cohorts |
| **CTEs (WITH clause)** | Simplifying complex multi-step queries |
| **Joins** (INNER, LEFT) | Linking customers → orders → products |
| **Subqueries** | Nested filtering (churn risk, top segments) |
| **Aggregations** (`SUM`, `COUNT`, `AVG`, `MAX`) | Revenue, volume, averages |
| **Date Functions** | Bucketing by month/quarter, cohort analysis |
| **GROUP BY / HAVING** | Segment filtering and aggregation |

---

## 🎯 Learning Outcomes

This project demonstrates:

✅ **SQL Proficiency:** Complex queries, window functions, performance optimization   
✅ **Business Analytics:** KPI definition, metric calculation, trend analysis  
✅ **Data Visualization:** Dashboard design, storytelling with data  
✅ **End-to-End Workflow:** Data → Analysis → Visualization → Insight  
✅ **Documentation:** Clear project structure, reproducible methodology
