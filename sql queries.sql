-- =====================================================
-- Pizza Sales Data Analysis
-- Author: Askar Deen
-- Description: SQL queries used for KPI extraction,
-- sales analysis, and business insights.
-- =====================================================


-- 1. Total Revenue
SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;


-- 2. Average Order Value (AOV)
SELECT 
    SUM(total_price) / COUNT(DISTINCT order_id) AS avg_order_value
FROM pizza_sales;


-- 3. Total Pizzas Sold
SELECT COUNT(pizza_id) AS total_pizza_sold
FROM pizza_sales;


-- 4. Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;


-- 5. Average Pizzas per Order
SELECT 
    COUNT(pizza_id) / COUNT(DISTINCT order_id) AS avg_pizzas_per_order
FROM pizza_sales;


-- 6. Total Pizzas Sold by Category
SELECT 
    pizza_category,
    COUNT(pizza_id) AS pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY pizzas_sold DESC;


-- 7. Percentage of Sales by Category
SELECT 
    pizza_category,
    ROUND(COUNT(pizza_id) * 100.0 / 
        (SELECT COUNT(order_id) FROM pizza_sales), 2
    ) AS percentage_of_sales
FROM pizza_sales
GROUP BY pizza_category
ORDER BY percentage_of_sales DESC;


-- 8. Percentage of Sales by Pizza Size
SELECT 
    pizza_size,
    ROUND(COUNT(pizza_size) * 100.0 / 
        (SELECT COUNT(order_id) FROM pizza_sales), 2
    ) AS percentage_of_sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY percentage_of_sales DESC;


-- 9. Top 5 Best-Selling Pizzas
SELECT 
    pizza_name,
    COUNT(pizza_id) AS total_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_sold DESC
LIMIT 5;


-- 10. Bottom 5 Lowest-Selling Pizzas
SELECT 
    pizza_name,
    COUNT(pizza_id) AS total_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_sold ASC
LIMIT 5;


-- 11. Total Orders by Day of Week
SELECT 
    DAYNAME(order_date) AS day_of_week,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(order_date), DAYOFWEEK(order_date)
ORDER BY DAYOFWEEK(order_date);


-- 12. Total Orders by Hour of Day
SELECT 
    HOUR(order_time) AS hour_of_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY hour_of_day;