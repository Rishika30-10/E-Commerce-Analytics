-- ============================================================
-- E-COMMERCE ANALYTICS DATABASE
-- FILE: 01_schema.sql
-- Database: MySQL
-- Description: Schema for all tables
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

-- ── Drop tables in reverse dependency order ──────────────────
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS regions;

-- ── 1. REGIONS ───────────────────────────────────────────────
CREATE TABLE regions (
    region_id   INT PRIMARY KEY AUTO_INCREMENT,
    region_name VARCHAR(50)  NOT NULL,
    country     VARCHAR(50)  NOT NULL DEFAULT 'India'
);

-- ── 2. CUSTOMERS ─────────────────────────────────────────────
CREATE TABLE customers (
    customer_id     INT PRIMARY KEY AUTO_INCREMENT,
    full_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    phone           VARCHAR(15),
    gender          ENUM('Male', 'Female', 'Other') NOT NULL,
    age             INT          NOT NULL CHECK (age >= 18),
    region_id       INT          NOT NULL,
    signup_date     DATE         NOT NULL,
    customer_tier   ENUM('Bronze', 'Silver', 'Gold', 'Platinum') DEFAULT 'Bronze',
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- ── 3. CATEGORIES ────────────────────────────────────────────
CREATE TABLE categories (
    category_id   INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50)  NOT NULL,
    parent_id     INT          DEFAULT NULL,   -- for sub-categories
    FOREIGN KEY (parent_id) REFERENCES categories(category_id)
);

-- ── 4. PRODUCTS ──────────────────────────────────────────────
CREATE TABLE products (
    product_id    INT PRIMARY KEY AUTO_INCREMENT,
    product_name  VARCHAR(150) NOT NULL,
    category_id   INT          NOT NULL,
    brand         VARCHAR(80)  NOT NULL,
    price         DECIMAL(10,2) NOT NULL CHECK (price > 0),
    cost_price    DECIMAL(10,2) NOT NULL CHECK (cost_price > 0),
    stock_qty     INT          NOT NULL DEFAULT 0,
    is_active     TINYINT(1)   NOT NULL DEFAULT 1,
    launch_date   DATE         NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- ── 5. ORDERS ────────────────────────────────────────────────
CREATE TABLE orders (
    order_id        INT PRIMARY KEY AUTO_INCREMENT,
    customer_id     INT          NOT NULL,
    order_date      DATETIME     NOT NULL,
    status          ENUM('Pending','Processing','Shipped','Delivered','Cancelled','Returned') NOT NULL DEFAULT 'Pending',
    payment_method  ENUM('Credit Card','Debit Card','UPI','Net Banking','Cash on Delivery') NOT NULL,
    shipping_charge DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    discount_amount DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ── 6. ORDER ITEMS ───────────────────────────────────────────
CREATE TABLE order_items (
    item_id     INT PRIMARY KEY AUTO_INCREMENT,
    order_id    INT           NOT NULL,
    product_id  INT           NOT NULL,
    quantity    INT           NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(10,2) NOT NULL,   -- price at time of purchase
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ── 7. REVIEWS ───────────────────────────────────────────────
CREATE TABLE reviews (
    review_id   INT PRIMARY KEY AUTO_INCREMENT,
    product_id  INT          NOT NULL,
    customer_id INT          NOT NULL,
    rating      TINYINT      NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date DATE         NOT NULL,
    FOREIGN KEY (product_id)  REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

SELECT 'Schema created successfully!' AS Status;
