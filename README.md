# Task 6: Sales Trend Analysis Using Aggregations

## Objective
Analyze monthly revenue and order volume from an online sales dataset.

## Tools Used
SQLite (via DB Browser for SQLite)

## Dataset
`orders` table with columns: order_id, order_date, amount, product_id
(Sample data manually inserted for demonstration — 15 orders across Jan–May 2024)

## What I Did
1. Created an `orders` table.
2. Inserted sample order data.
3. Grouped orders by year and month using `strftime()` (SQLite's equivalent of `EXTRACT()`).
4. Calculated total revenue per month using `SUM(amount)`.
5. Calculated order volume per month using `COUNT(DISTINCT order_id)`.
6. Sorted results by year/month using `ORDER BY`.
7. Found the top 3 months by revenue using `ORDER BY total_revenue DESC LIMIT 3`.

## Files in this Repo
- `sales_trend_analysis.sql` — full SQL script
- `online_sales.db` — SQLite database file
- `monthly_revenue_results.png` — screenshot of monthly revenue/volume results
- `top3_months_results.png` — screenshot of top 3 months by sales

## Outcome
Learned how to group data by time periods and analyze sales trends using SQL aggregate functions.