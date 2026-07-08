-- Task 6: Sales Trend Analysis Using Aggregations

-- Step 1: Create table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INTEGER
);

-- Step 2: Insert sample data
INSERT INTO orders (order_id, order_date, amount, product_id) VALUES
(1, '2024-01-05', 250.00, 101),
(2, '2024-01-15', 400.50, 102),
(3, '2024-01-25', 150.00, 101),
(4, '2024-02-03', 300.00, 103),
(5, '2024-02-10', 220.00, 104),
(6, '2024-02-20', 450.00, 101),
(7, '2024-03-05', 500.00, 102),
(8, '2024-03-12', 350.00, 103),
(9, '2024-03-18', 275.00, 104),
(10, '2024-03-25', 600.00, 101),
(11, '2024-04-02', 320.00, 102),
(12, '2024-04-15', 410.00, 103),
(13, '2024-04-22', 180.00, 104),
(14, '2024-05-05', 700.00, 101),
(15, '2024-05-18', 390.00, 102);

-- Step 3: Monthly revenue and order volume
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY year, month
ORDER BY year, month;

-- Step 4: Top 3 months by sales
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;