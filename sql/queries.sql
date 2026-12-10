
-- Olist E-Commerce Capstone
-- Business analysis SQL queries
-- Database: data/processed/olist/olist_cleaned.db


-- 1. Monthly revenue and order volume
-- Uses JOIN, GROUP BY and ORDER BY.

SELECT
    strftime('%Y-%m', o.order_purchase_timestamp) AS month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS item_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;


-- 2. Top product categories by revenue
-- Uses multiple JOINs and GROUP BY.

SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name) AS category,
    COUNT(oi.order_id) AS items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;


-- 3. Sellers with at least 100 items sold
-- Demonstrates GROUP BY with HAVING.

SELECT
    seller_id,
    COUNT(*) AS items_sold,
    ROUND(SUM(price), 2) AS total_revenue,
    ROUND(AVG(price), 2) AS average_item_price
FROM order_items
GROUP BY seller_id
HAVING COUNT(*) >= 100
ORDER BY total_revenue DESC
LIMIT 10;


-- 4. Delivery performance by order status
-- Uses date calculations and conditional aggregation.

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        AVG(
            julianday(order_delivered_customer_date) -
            julianday(order_purchase_timestamp)
        ), 2
    ) AS average_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY order_status
ORDER BY average_delivery_days DESC;


-- 5. Monthly revenue growth
-- Demonstrates a window function using LAG.

WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', o.order_purchase_timestamp) AS month,
        SUM(oi.price) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY month
)

SELECT
    month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(
        LAG(revenue) OVER (ORDER BY month), 2
    ) AS previous_month_revenue,
    ROUND(
        revenue - LAG(revenue) OVER (ORDER BY month), 2
    ) AS revenue_change
FROM monthly_revenue
ORDER BY month;
