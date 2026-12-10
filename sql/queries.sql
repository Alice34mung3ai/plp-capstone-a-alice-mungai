-- =============================================================================
-- Olist E-Commerce Capstone: analytical SQL queries
-- Database : data/processed/olist/olist_cleaned.db  (built by notebooks/01_cleaning.ipynb)
-- Dialect  : SQLite
--
-- Conventions
--   * Every query starts with "-- Qn: <title>" followed by the QUESTION it answers.
--     Notebook 03 reads this file and runs each query by its Qn label.
--   * "Late" = delivered order whose delivery DATE is after the estimated delivery
--     DATE. Dates (not timestamps) are compared because estimates carry no time of day.
--   * Delivery metrics use delivered orders that have both a delivered and an
--     estimated date.
-- =============================================================================


-- Q1: Monthly orders and revenue
-- Question: How have order volume and item revenue (excluding freight) changed month by month?
-- Techniques: JOIN, GROUP BY.
SELECT
    strftime('%Y-%m', o.order_purchase_timestamp) AS month,
    COUNT(DISTINCT o.order_id)                    AS total_orders,
    ROUND(SUM(oi.price), 2)                       AS item_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;


-- Q2: Top product categories by revenue
-- Question: Which ten product categories generate the most item revenue?
-- Techniques: multi-table JOIN, LEFT JOIN with COALESCE for untranslated categories.
SELECT
    COALESCE(ct.product_category_name_english,
             p.product_category_name)  AS category,
    COUNT(oi.order_id)                 AS items_sold,
    ROUND(SUM(oi.price), 2)            AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;


-- Q3: Established sellers
-- Question: Which sellers have sold at least 100 items, and how much revenue do they bring in?
-- Techniques: GROUP BY with HAVING. (Seller IDs are pseudonymised.)
SELECT
    seller_id,
    COUNT(*)                  AS items_sold,
    ROUND(SUM(price), 2)      AS total_revenue,
    ROUND(AVG(price), 2)      AS average_item_price
FROM order_items
GROUP BY seller_id
HAVING COUNT(*) >= 100
ORDER BY total_revenue DESC
LIMIT 10;


-- Q4: Overall delivery performance
-- Question: What share of delivered orders arrive late, and how long does delivery take on average?
-- Techniques: conditional aggregation (CASE inside SUM).
SELECT
    COUNT(*)                                                       AS delivered_orders,
    SUM(CASE WHEN date(order_delivered_customer_date) >
                  date(order_estimated_delivery_date) THEN 1 ELSE 0 END)
                                                                   AS late_orders,
    ROUND(100.0 * SUM(CASE WHEN date(order_delivered_customer_date) >
                                date(order_estimated_delivery_date) THEN 1 ELSE 0 END)
          / COUNT(*), 2)                                           AS late_rate_pct,
    ROUND(AVG(julianday(order_delivered_customer_date) -
              julianday(order_purchase_timestamp)), 2)             AS avg_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;


-- Q5: Late-delivery rate by customer state
-- Question: In which Brazilian states are customers most likely to receive a late delivery?
-- Techniques: JOIN, CTE, GROUP BY with HAVING (states with fewer than 200
--             delivered orders are excluded because their rates are too unstable).
WITH delivered AS (
    SELECT
        c.customer_state,
        CASE WHEN date(o.order_delivered_customer_date) >
                  date(o.order_estimated_delivery_date) THEN 1 ELSE 0 END AS is_late,
        julianday(o.order_delivered_customer_date) -
        julianday(o.order_purchase_timestamp)                             AS delivery_days
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
)
SELECT
    customer_state,
    COUNT(*)                                   AS delivered_orders,
    SUM(is_late)                               AS late_orders,
    ROUND(100.0 * SUM(is_late) / COUNT(*), 2)  AS late_rate_pct,
    ROUND(AVG(delivery_days), 1)               AS avg_delivery_days
FROM delivered
GROUP BY customer_state
HAVING COUNT(*) >= 200
ORDER BY late_rate_pct DESC;


-- Q6: State ranking on lateness and satisfaction
-- Question: How do states rank on late rate and on average review score, and do the
--           worst states for delivery also rank worst for customer satisfaction?
-- Techniques: window functions (RANK() OVER), JOINs across orders, customers, reviews.
WITH state_stats AS (
    SELECT
        c.customer_state,
        COUNT(*) AS delivered_orders,
        100.0 * AVG(CASE WHEN date(o.order_delivered_customer_date) >
                              date(o.order_estimated_delivery_date) THEN 1.0 ELSE 0.0 END)
                AS late_rate_pct,
        AVG(r.review_score) AS avg_review_score
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN reviews   r ON o.order_id    = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
    GROUP BY c.customer_state
    HAVING COUNT(*) >= 200
)
SELECT
    customer_state,
    delivered_orders,
    ROUND(late_rate_pct, 2)                              AS late_rate_pct,
    RANK() OVER (ORDER BY late_rate_pct DESC)            AS lateness_rank,       -- 1 = most late
    ROUND(avg_review_score, 2)                           AS avg_review_score,
    RANK() OVER (ORDER BY avg_review_score ASC)          AS satisfaction_rank    -- 1 = lowest score
FROM state_stats
ORDER BY lateness_rank;


-- Q7: Review scores for late vs on-time orders
-- Question: How much lower are review scores when an order arrives late, and how much
--           more often are late orders given a 1 or 2 star rating?
-- Techniques: JOIN, CASE grouping, conditional aggregation.
SELECT
    CASE WHEN date(o.order_delivered_customer_date) >
              date(o.order_estimated_delivery_date)
         THEN 'Late' ELSE 'On time or early' END         AS delivery_group,
    COUNT(*)                                             AS reviews,
    ROUND(AVG(r.review_score), 2)                        AS avg_review_score,
    ROUND(100.0 * SUM(CASE WHEN r.review_score <= 2 THEN 1 ELSE 0 END)
          / COUNT(*), 1)                                 AS pct_low_scores_1_2
FROM orders o
JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_group
ORDER BY avg_review_score;


-- Q8: Monthly late rate with rolling average
-- Question: Is the late-delivery rate stable over time, or are there peak periods
--           (for example around Black Friday) when service breaks down?
-- Techniques: CTE, HAVING (ignores months with fewer than 100 delivered orders),
--             window function AVG() OVER with a 3-month frame.
WITH monthly AS (
    SELECT
        strftime('%Y-%m', order_purchase_timestamp)           AS month,
        COUNT(*)                                              AS delivered_orders,
        SUM(CASE WHEN date(order_delivered_customer_date) >
                      date(order_estimated_delivery_date) THEN 1 ELSE 0 END)
                                                              AS late_orders
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
    GROUP BY month
    HAVING COUNT(*) >= 100
)
SELECT
    month,
    delivered_orders,
    late_orders,
    ROUND(100.0 * late_orders / delivered_orders, 2)          AS late_rate_pct,
    ROUND(AVG(100.0 * late_orders / delivered_orders)
          OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2)
                                                              AS late_rate_3m_avg
FROM monthly
ORDER BY month;


-- Q9: Month-on-month revenue growth
-- Question: By how much did item revenue grow or shrink compared with the previous month?
-- Techniques: window function LAG(), CTE.
WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', o.order_purchase_timestamp) AS month,
        SUM(oi.price)                                 AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY month
)
SELECT
    month,
    ROUND(revenue, 2)                                         AS monthly_revenue,
    ROUND(LAG(revenue) OVER (ORDER BY month), 2)              AS previous_month_revenue,
    ROUND(revenue - LAG(revenue) OVER (ORDER BY month), 2)    AS revenue_change
FROM monthly_revenue
ORDER BY month;
