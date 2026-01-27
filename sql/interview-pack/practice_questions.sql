-- SQL Interview Pack — Practice Questions (PostgreSQL)
-- Dataset: Superstore-style Orders table
-- Table: orders
-- Columns commonly used: order_id, order_date, region, segment, category, sub_category, sales, profit, discount, customer_id

/* ============================================================
   SECTION A — Fundamentals (DA/BI)
   ============================================================ */

-- Q1) Monthly Sales and Profit by Region
-- For each month and region, return total sales and total profit.
-- Output: month, region, total_sales, total_profit
-- Sort: month asc, total_sales desc


-- Q2) Bottom 10 Sub-Categories by Total Sales (overall)
-- Return the bottom 10 sub-categories by total sales across the full dataset.
-- Output: sub_category, total_sales
-- Sort: total_sales asc


-- Q3) Bottom 10 Sub-Categories by Sales for a Selected Month
-- Parameter: pick a month (e.g., '2011-01-01' to '2011-01-31').
-- Return the bottom 10 sub-categories by sales for that month only.
-- Output: month, sub_category, total_sales
-- Sort: total_sales asc


-- Q4) Profit Margin % by Sub-Category (monthly)
-- Compute profit margin = total_profit / total_sales for each month and sub-category.
-- Output: month, sub_category, total_sales, total_profit, profit_margin_pct
-- Note: handle divide-by-zero safely.


-- Q5) % Orders Discounted (binary discount) by Month
-- discount is 0/1. Compute:
-- %_orders_discounted = (# distinct orders with discount=1) / (# distinct orders)
-- Output: month, pct_orders_discounted
-- Note: use distinct order_id to avoid double counting order lines.


/* ============================================================
   SECTION B — Windows / MoM (Screening-style)
   ============================================================ */

-- Q6) MoM Sales by Sub-Category
-- For each month and sub-category:
-- total_sales, prev_month_sales, mom_sales_pct
-- MoM% = (sales - prev) / prev
-- If prev is null or 0, return null for MoM%.


-- Q7) Rank Sub-Categories by Sales Within Each Month
-- For each month, rank sub-categories by total_sales (descending).
-- Output: month, sub_category, total_sales, sales_rank
-- Use dense_rank.


-- Q8) Biggest MoM Drop Per Month
-- For each month, identify the sub-category with the lowest MoM sales % (most negative).
-- Output: month, sub_category, mom_sales_pct
-- Note: exclude rows where MoM% is null.


/* ============================================================
   SECTION C — Data Quality / DE-flavoured
   ============================================================ */

-- Q9) Find Potential Duplicate Order Lines
-- Find duplicates based on (order_id, product_id) occurring more than once.
-- Output: order_id, product_id, dup_count


-- Q10) Null Rate Profiling (key columns)
-- For each of these columns: order_date, sales, profit, customer_id, order_id
-- return count of nulls and total rows.
-- Output: column_name, null_count, total_rows
