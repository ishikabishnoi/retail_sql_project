/*
=========================================================
RETAIL SALES ANALYSIS — SQL PORTFOLIO PROJECT (MySQL)
=========================================================
Run mysql_schema_and_data.sql FIRST to create the database
and load the data, then run these queries against it.

Tables: customers, products, orders, order_items
=========================================================
*/

USE retail_analysis;


-- ============================================
-- Q1. What is the total revenue and order count
--     by month? (Trend analysis)
-- ============================================
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- Insight: Revenue trend over time reveals seasonality and growth/decline
-- periods — useful for spotting which months need promotional support.


-- ============================================
-- Q2. Which are the top 5 best-selling products
--     by revenue?
-- ============================================
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;

-- Insight: Identifies the products driving the most revenue —
-- useful for inventory prioritization and marketing focus.


-- ============================================
-- Q3. Which product category generates the
--     most revenue overall?
-- ============================================
SELECT
    p.category,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS category_revenue,
    ROUND(100.0 * SUM(oi.quantity * p.unit_price) /
        (SELECT SUM(oi2.quantity * p2.unit_price)
         FROM order_items oi2 JOIN products p2 ON oi2.product_id = p2.product_id), 2) AS pct_of_total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Insight: Shows revenue concentration by category — helps decide
-- where to expand the catalog vs. where demand is weak.


-- ============================================
-- Q4. What is the revenue performance by region?
-- ============================================
SELECT
    o.region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_revenue,
    ROUND(SUM(oi.quantity * p.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.region
ORDER BY total_revenue DESC;

-- Insight: Compares regional performance and average order value (AOV) —
-- flags regions that order frequently but spend less per order.


-- ============================================
-- Q5. Who are the top 10 customers by total
--     lifetime spend? (Customer value ranking)
-- ============================================
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS lifetime_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY lifetime_spend DESC
LIMIT 10;

-- Insight: Surfaces the highest-value customers — candidates for
-- loyalty programs or personalized retention campaigns.


-- ============================================
-- Q6. What percentage of customers are
--     "repeat customers" (more than 1 order)?
-- ============================================
SELECT
    COUNT(*) AS total_customers_with_orders,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_customer_pct
FROM (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) AS customer_order_counts;

-- Insight: A core retention metric — low repeat-purchase rate signals
-- a need for retention/re-engagement strategy, not just acquisition.


-- ============================================
-- Q7. Month-over-month revenue growth rate
--     (window function)
-- ============================================
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(oi.quantity * p.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY month
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(revenue - LAG(revenue) OVER (ORDER BY month), 2) AS revenue_change,
    ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month), 2) AS pct_growth
FROM monthly_revenue
ORDER BY month;

-- Insight: Demonstrates use of window functions (LAG) to calculate
-- period-over-period growth — a key skill BI tools rely on under the hood.
-- Note: requires MySQL 8.0+ (window functions not available in 5.7 or earlier).


-- ============================================
-- Q8. Rank products within each category by
--     revenue (window function: RANK)
-- ============================================
SELECT
    category,
    product_name,
    total_revenue,
    RANK() OVER (PARTITION BY category ORDER BY total_revenue DESC) AS rank_in_category
FROM (
    SELECT
        p.category,
        p.product_name,
        ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.product_id, p.category, p.product_name
) AS category_product_revenue
ORDER BY category, rank_in_category;

-- Insight: Identifies the #1 performing product in every category,
-- not just overall — useful for category-level merchandising decisions.


-- ============================================
-- Q9. Customer segmentation: spend comparison
--     by signup cohort month
-- ============================================
SELECT
    DATE_FORMAT(c.signup_date, '%Y-%m') AS signup_month,
    COUNT(DISTINCT c.customer_id) AS customers_acquired,
    ROUND(AVG(customer_spend.total_spend), 2) AS avg_lifetime_spend_per_customer
FROM customers c
JOIN (
    SELECT o.customer_id, SUM(oi.quantity * p.unit_price) AS total_spend
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY o.customer_id
) AS customer_spend ON c.customer_id = customer_spend.customer_id
GROUP BY signup_month
ORDER BY signup_month;

-- Insight: A simple cohort view — tracks whether customers acquired
-- in later months are spending more or less than earlier cohorts.


-- ============================================
-- Q10. Which customers have NOT ordered in the
--      last 90 days? (Churn risk identification)
-- ============================================
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF((SELECT MAX(order_date) FROM orders), MAX(o.order_date)) AS days_since_last_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
HAVING days_since_last_order > 90
ORDER BY days_since_last_order DESC
LIMIT 15;

-- Insight: Flags at-risk/lapsed customers for a win-back campaign —
-- directly actionable for a marketing or retention team.
