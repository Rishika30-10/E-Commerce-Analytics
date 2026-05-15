-- ============================================================
-- E-COMMERCE ANALYTICS DATABASE
-- FILE: 03_queries.sql
-- Description: 20 analytical queries — JOINs, subqueries,
--              window functions, aggregations, CTEs
-- ============================================================

USE ecommerce_analytics;

-- ────────────────────────────────────────────────────────────
-- SECTION 1: BASIC ANALYTICS
-- ────────────────────────────────────────────────────────────

-- Q1: Total revenue, orders, and average order value
SELECT
    COUNT(DISTINCT o.order_id)                              AS total_orders,
    SUM(oi.quantity * oi.unit_price)                        AS gross_revenue,
    SUM(o.discount_amount)                                  AS total_discounts,
    SUM(oi.quantity * oi.unit_price) - SUM(o.discount_amount) AS net_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price), 2)              AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned');

-- ────────────────────────────────────────────────────────────

-- Q2: Monthly revenue trend
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')          AS month,
    COUNT(DISTINCT o.order_id)                  AS total_orders,
    SUM(oi.quantity * oi.unit_price)            AS gross_revenue,
    SUM(oi.quantity * oi.unit_price)
        - SUM(o.discount_amount)                AS net_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- ────────────────────────────────────────────────────────────

-- Q3: Revenue by category
SELECT
    c.category_name,
    COUNT(DISTINCT o.order_id)              AS total_orders,
    SUM(oi.quantity)                        AS units_sold,
    SUM(oi.quantity * oi.unit_price)        AS total_revenue,
    ROUND(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 2) AS total_profit
FROM order_items oi
JOIN products p      ON oi.product_id  = p.product_id
JOIN categories c    ON p.category_id  = c.category_id
JOIN orders o        ON oi.order_id    = o.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY c.category_name
ORDER BY total_revenue DESC;

-- ────────────────────────────────────────────────────────────

-- Q4: Top 10 best-selling products by revenue
SELECT
    p.product_name,
    c.category_name,
    p.brand,
    SUM(oi.quantity)                     AS units_sold,
    SUM(oi.quantity * oi.unit_price)     AS total_revenue,
    ROUND(AVG(r.rating), 2)             AS avg_rating
FROM order_items oi
JOIN products p   ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o     ON oi.order_id   = o.order_id
LEFT JOIN reviews r ON p.product_id = r.product_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY p.product_id, p.product_name, c.category_name, p.brand
ORDER BY total_revenue DESC
LIMIT 10;

-- ────────────────────────────────────────────────────────────
-- SECTION 2: CUSTOMER ANALYTICS
-- ────────────────────────────────────────────────────────────

-- Q5: Customer lifetime value (CLV)
SELECT
    c.customer_id,
    c.full_name,
    c.customer_tier,
    COUNT(DISTINCT o.order_id)               AS total_orders,
    SUM(oi.quantity * oi.unit_price)         AS lifetime_value,
    MIN(o.order_date)                        AS first_order,
    MAX(o.order_date)                        AS last_order,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date)) AS active_days
FROM customers c
JOIN orders o     ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id  = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY c.customer_id, c.full_name, c.customer_tier
ORDER BY lifetime_value DESC;

-- ────────────────────────────────────────────────────────────

-- Q6: Customer segmentation by RFM (Recency, Frequency, Monetary)
SELECT
    c.customer_id,
    c.full_name,
    c.customer_tier,
    DATEDIFF(CURDATE(), MAX(o.order_date))     AS recency_days,
    COUNT(DISTINCT o.order_id)                 AS frequency,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monetary_value,
    CASE
        WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 30  THEN 'Active'
        WHEN DATEDIFF(CURDATE(), MAX(o.order_date)) <= 90  THEN 'At Risk'
        ELSE 'Churned'
    END AS customer_status
FROM customers c
JOIN orders o     ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id  = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY c.customer_id, c.full_name, c.customer_tier
ORDER BY monetary_value DESC;

-- ────────────────────────────────────────────────────────────

-- Q7: Revenue by region
SELECT
    r.region_name,
    COUNT(DISTINCT c.customer_id)             AS total_customers,
    COUNT(DISTINCT o.order_id)                AS total_orders,
    SUM(oi.quantity * oi.unit_price)          AS total_revenue
FROM regions r
JOIN customers c  ON r.region_id   = c.region_id
JOIN orders o     ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id  = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY r.region_name
ORDER BY total_revenue DESC;

-- ────────────────────────────────────────────────────────────

-- Q8: Payment method preference
SELECT
    payment_method,
    COUNT(*)                                    AS total_orders,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM orders
WHERE status NOT IN ('Cancelled', 'Returned')
GROUP BY payment_method
ORDER BY total_orders DESC;

-- ────────────────────────────────────────────────────────────
-- SECTION 3: WINDOW FUNCTIONS
-- ────────────────────────────────────────────────────────────

-- Q9: Running total revenue month over month
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')           AS month,
    SUM(oi.quantity * oi.unit_price)             AS monthly_revenue,
    SUM(SUM(oi.quantity * oi.unit_price))
        OVER (ORDER BY DATE_FORMAT(o.order_date, '%Y-%m')) AS running_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- ────────────────────────────────────────────────────────────

-- Q10: Rank products by revenue within each category
SELECT
    c.category_name,
    p.product_name,
    SUM(oi.quantity * oi.unit_price)            AS product_revenue,
    RANK() OVER (
        PARTITION BY c.category_name
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    )                                           AS revenue_rank
FROM order_items oi
JOIN products p   ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o     ON oi.order_id   = o.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY c.category_name, p.product_id, p.product_name
ORDER BY c.category_name, revenue_rank;

-- ────────────────────────────────────────────────────────────

-- Q11: Customer order rank by spend
SELECT
    c.full_name,
    c.customer_tier,
    SUM(oi.quantity * oi.unit_price)          AS total_spent,
    DENSE_RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS spend_rank,
    NTILE(4) OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC)     AS quartile
FROM customers c
JOIN orders o       ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY c.customer_id, c.full_name, c.customer_tier
ORDER BY total_spent DESC;

-- ────────────────────────────────────────────────────────────

-- Q12: Month-over-month revenue growth percentage
WITH monthly AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')       AS month,
        SUM(oi.quantity * oi.unit_price)         AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status NOT IN ('Cancelled', 'Returned')
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month)           AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100, 2
    )                                            AS growth_pct
FROM monthly
ORDER BY month;

-- ────────────────────────────────────────────────────────────
-- SECTION 4: ADVANCED ANALYTICS
-- ────────────────────────────────────────────────────────────

-- Q13: Product profitability report
SELECT
    p.product_name,
    c.category_name,
    SUM(oi.quantity * oi.unit_price)               AS total_revenue,
    SUM(oi.quantity * p.cost_price)                AS total_cost,
    SUM(oi.quantity * (oi.unit_price - p.cost_price)) AS gross_profit,
    ROUND(
        SUM(oi.quantity * (oi.unit_price - p.cost_price))
        / SUM(oi.quantity * oi.unit_price) * 100, 2
    )                                              AS profit_margin_pct
FROM order_items oi
JOIN products p   ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders o     ON oi.order_id   = o.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY gross_profit DESC;

-- ────────────────────────────────────────────────────────────

-- Q14: Customers who have never ordered (using LEFT JOIN)
SELECT
    c.customer_id,
    c.full_name,
    c.email,
    c.signup_date,
    c.customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- ────────────────────────────────────────────────────────────

-- Q15: Repeat vs one-time customers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        WHEN order_count = 2 THEN 'Returning Customer'
        ELSE 'Loyal Customer'
    END                      AS customer_type,
    COUNT(*)                 AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM orders
    WHERE status NOT IN ('Cancelled', 'Returned')
    GROUP BY customer_id
) AS order_counts
GROUP BY customer_type
ORDER BY customer_count DESC;

-- ────────────────────────────────────────────────────────────

-- Q16: Top 5 customers per region using CTE + window function
WITH ranked AS (
    SELECT
        r.region_name,
        c.full_name,
        SUM(oi.quantity * oi.unit_price) AS total_spent,
        RANK() OVER (
            PARTITION BY r.region_name
            ORDER BY SUM(oi.quantity * oi.unit_price) DESC
        ) AS rnk
    FROM regions r
    JOIN customers c  ON r.region_id   = c.region_id
    JOIN orders o     ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id  = oi.order_id
    WHERE o.status NOT IN ('Cancelled', 'Returned')
    GROUP BY r.region_name, c.customer_id, c.full_name
)
SELECT region_name, full_name, total_spent, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY region_name, rnk;

-- ────────────────────────────────────────────────────────────

-- Q17: Cancellation and return rate
SELECT
    status,
    COUNT(*)                                          AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- ────────────────────────────────────────────────────────────

-- Q18: Average rating and review count per product
SELECT
    p.product_name,
    c.category_name,
    COUNT(r.review_id)         AS review_count,
    ROUND(AVG(r.rating), 2)   AS avg_rating,
    SUM(CASE WHEN r.rating = 5 THEN 1 ELSE 0 END) AS five_star_count,
    SUM(CASE WHEN r.rating <= 2 THEN 1 ELSE 0 END) AS low_rating_count
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, c.category_name
HAVING review_count > 0
ORDER BY avg_rating DESC;

-- ────────────────────────────────────────────────────────────

-- Q19: Frequently bought together (product pairs)
SELECT
    p1.product_name  AS product_1,
    p2.product_name  AS product_2,
    COUNT(*)         AS times_bought_together
FROM order_items oi1
JOIN order_items oi2 ON oi1.order_id   = oi2.order_id
                     AND oi1.product_id < oi2.product_id
JOIN products p1     ON oi1.product_id = p1.product_id
JOIN products p2     ON oi2.product_id = p2.product_id
GROUP BY p1.product_id, p2.product_id, p1.product_name, p2.product_name
ORDER BY times_bought_together DESC
LIMIT 10;

-- ────────────────────────────────────────────────────────────

-- Q20: Gender-based purchasing behavior
SELECT
    c.gender,
    COUNT(DISTINCT c.customer_id)             AS customers,
    COUNT(DISTINCT o.order_id)                AS total_orders,
    SUM(oi.quantity * oi.unit_price)          AS total_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price),2) AS avg_order_value
FROM customers c
JOIN orders o       ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status NOT IN ('Cancelled', 'Returned')
GROUP BY c.gender
ORDER BY total_revenue DESC;

SELECT 'All queries executed successfully!' AS Status;
