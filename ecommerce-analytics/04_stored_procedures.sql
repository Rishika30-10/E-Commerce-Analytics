-- ============================================================
-- E-COMMERCE ANALYTICS DATABASE
-- FILE: 04_stored_procedures.sql
-- Description: Stored Procedures, Functions & Triggers
-- ============================================================

USE ecommerce_analytics;

DELIMITER $$

-- ── PROCEDURE 1: Get full customer report ────────────────────
DROP PROCEDURE IF EXISTS GetCustomerReport$$
CREATE PROCEDURE GetCustomerReport(IN p_customer_id INT)
BEGIN
    -- Basic info
    SELECT
        c.customer_id, c.full_name, c.email,
        c.gender, c.age, r.region_name, c.customer_tier,
        c.signup_date
    FROM customers c
    JOIN regions r ON c.region_id = r.region_id
    WHERE c.customer_id = p_customer_id;

    -- Order summary
    SELECT
        COUNT(DISTINCT o.order_id)               AS total_orders,
        SUM(oi.quantity * oi.unit_price)         AS lifetime_value,
        MAX(o.order_date)                        AS last_order_date
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = p_customer_id
      AND o.status NOT IN ('Cancelled','Returned');

    -- Recent orders
    SELECT
        o.order_id, o.order_date, o.status,
        o.payment_method,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.customer_id = p_customer_id
    GROUP BY o.order_id, o.order_date, o.status, o.payment_method
    ORDER BY o.order_date DESC
    LIMIT 5;
END$$

-- ── PROCEDURE 2: Monthly Sales Report ────────────────────────
DROP PROCEDURE IF EXISTS GetMonthlySalesReport$$
CREATE PROCEDURE GetMonthlySalesReport(IN p_year INT, IN p_month INT)
BEGIN
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')       AS period,
        COUNT(DISTINCT o.order_id)               AS total_orders,
        COUNT(DISTINCT o.customer_id)            AS unique_customers,
        SUM(oi.quantity)                         AS units_sold,
        SUM(oi.quantity * oi.unit_price)         AS gross_revenue,
        SUM(o.discount_amount)                   AS total_discounts,
        SUM(oi.quantity * oi.unit_price)
            - SUM(o.discount_amount)             AS net_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE YEAR(o.order_date)  = p_year
      AND MONTH(o.order_date) = p_month
      AND o.status NOT IN ('Cancelled','Returned')
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m');

    -- Top 5 products that month
    SELECT
        p.product_name,
        SUM(oi.quantity)                       AS units_sold,
        SUM(oi.quantity * oi.unit_price)       AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id   = oi.order_id
    JOIN products p     ON oi.product_id = p.product_id
    WHERE YEAR(o.order_date)  = p_year
      AND MONTH(o.order_date) = p_month
      AND o.status NOT IN ('Cancelled','Returned')
    GROUP BY p.product_id, p.product_name
    ORDER BY revenue DESC
    LIMIT 5;
END$$

-- ── PROCEDURE 3: Update Customer Tier based on spending ──────
DROP PROCEDURE IF EXISTS UpdateCustomerTiers$$
CREATE PROCEDURE UpdateCustomerTiers()
BEGIN
    UPDATE customers c
    JOIN (
        SELECT
            o.customer_id,
            SUM(oi.quantity * oi.unit_price) AS total_spent
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        WHERE o.status NOT IN ('Cancelled','Returned')
        GROUP BY o.customer_id
    ) spending ON c.customer_id = spending.customer_id
    SET c.customer_tier = CASE
        WHEN spending.total_spent >= 200000 THEN 'Platinum'
        WHEN spending.total_spent >= 100000 THEN 'Gold'
        WHEN spending.total_spent >= 30000  THEN 'Silver'
        ELSE 'Bronze'
    END;

    SELECT 'Customer tiers updated successfully!' AS Status;
END$$

-- ── FUNCTION: Calculate order total ──────────────────────────
DROP FUNCTION IF EXISTS GetOrderTotal$$
CREATE FUNCTION GetOrderTotal(p_order_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(12,2);
    SELECT SUM(quantity * unit_price) INTO v_total
    FROM order_items
    WHERE order_id = p_order_id;
    RETURN IFNULL(v_total, 0.00);
END$$

-- ── TRIGGER: Update stock on order placed ────────────────────
DROP TRIGGER IF EXISTS after_order_item_insert$$
CREATE TRIGGER after_order_item_insert
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock_qty = stock_qty - NEW.quantity
    WHERE product_id = NEW.product_id;
END$$

-- ── TRIGGER: Restore stock on order cancellation ─────────────
DROP TRIGGER IF EXISTS after_order_cancel$$
CREATE TRIGGER after_order_cancel
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN
    IF NEW.status IN ('Cancelled','Returned')
       AND OLD.status NOT IN ('Cancelled','Returned') THEN
        UPDATE products p
        JOIN order_items oi ON p.product_id = oi.product_id
        SET p.stock_qty = p.stock_qty + oi.quantity
        WHERE oi.order_id = NEW.order_id;
    END IF;
END$$

DELIMITER ;

-- ── Test the stored procedures ────────────────────────────────
CALL GetCustomerReport(1);
CALL GetMonthlySalesReport(2024, 1);
CALL UpdateCustomerTiers();

-- Test the function
SELECT
    order_id,
    GetOrderTotal(order_id) AS calculated_total
FROM orders
LIMIT 5;

SELECT 'Stored procedures and triggers created successfully!' AS Status;
