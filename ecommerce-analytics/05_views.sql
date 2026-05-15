-- ============================================================
-- E-COMMERCE ANALYTICS DATABASE
-- FILE: 05_views.sql
-- Description: Views for quick reporting and dashboards
-- ============================================================

USE ecommerce_analytics;

-- ── VIEW 1: Complete order details ───────────────────────────
CREATE OR REPLACE VIEW vw_order_details AS
SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.payment_method,
    c.full_name          AS customer_name,
    c.customer_tier,
    r.region_name,
    p.product_name,
    cat.category_name,
    p.brand,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price  AS line_total,
    o.discount_amount,
    o.shipping_charge
FROM orders o
JOIN customers c    ON o.customer_id  = c.customer_id
JOIN regions r      ON c.region_id    = r.region_id
JOIN order_items oi ON o.order_id     = oi.order_id
JOIN products p     ON oi.product_id  = p.product_id
JOIN categories cat ON p.category_id  = cat.category_id;

-- ── VIEW 2: Product performance summary ──────────────────────
CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.brand,
    p.price,
    p.cost_price,
    p.stock_qty,
    COALESCE(SUM(oi.quantity), 0)                AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_revenue,
    COALESCE(ROUND(AVG(r.rating),2), 0)          AS avg_rating,
    COALESCE(COUNT(r.review_id), 0)              AS review_count
FROM products p
JOIN categories c      ON p.category_id  = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o       ON oi.order_id  = o.order_id
    AND o.status NOT IN ('Cancelled','Returned')
LEFT JOIN reviews r    ON p.product_id   = r.product_id
GROUP BY p.product_id, p.product_name, c.category_name,
         p.brand, p.price, p.cost_price, p.stock_qty;

-- ── VIEW 3: Customer summary dashboard ───────────────────────
CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT
    c.customer_id,
    c.full_name,
    c.email,
    c.gender,
    c.age,
    r.region_name,
    c.customer_tier,
    c.signup_date,
    COUNT(DISTINCT o.order_id)               AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price),0) AS lifetime_value,
    MAX(o.order_date)                        AS last_order_date,
    DATEDIFF(CURDATE(), MAX(o.order_date))   AS days_since_last_order
FROM customers c
JOIN regions r         ON c.region_id   = r.region_id
LEFT JOIN orders o     ON c.customer_id = o.customer_id
    AND o.status NOT IN ('Cancelled','Returned')
LEFT JOIN order_items oi ON o.order_id  = oi.order_id
GROUP BY c.customer_id, c.full_name, c.email, c.gender,
         c.age, r.region_name, c.customer_tier, c.signup_date;

-- ── Test views ────────────────────────────────────────────────
SELECT * FROM vw_order_details    LIMIT 5;
SELECT * FROM vw_product_performance ORDER BY total_revenue DESC LIMIT 5;
SELECT * FROM vw_customer_summary    ORDER BY lifetime_value DESC LIMIT 5;

SELECT 'Views created successfully!' AS Status;
