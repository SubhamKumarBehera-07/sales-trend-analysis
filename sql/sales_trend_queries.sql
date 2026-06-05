1.
-- View Sales Table
SELECT * FROM online_sales;


2.
-- Monthly Revenue
SELECT
    strftime('%Y', order_date) AS Year,
    strftime('%m', order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY Year, Month
ORDER BY Year, Month;


3.
-- Monthly Order Volume
SELECT
    strftime('%Y', order_date) AS Year,
    strftime('%m', order_date) AS Month,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM online_sales
GROUP BY Year, Month
ORDER BY Year, Month;


4.
-- Revenue by Product
SELECT
    product_id,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY product_id
ORDER BY Revenue DESC;


5.
-- Highest Revenue Month
SELECT
    strftime('%m', order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
GROUP BY Month
ORDER BY Revenue DESC
LIMIT 1;


6.
-- Specific Time Period Analysis
SELECT
    strftime('%m', order_date) AS Month,
    SUM(amount) AS Revenue
FROM online_sales
WHERE order_date BETWEEN '2024-01-01'
                    AND '2024-03-31'
GROUP BY Month
ORDER BY Month;