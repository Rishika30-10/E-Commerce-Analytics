-- ============================================================
-- E-COMMERCE ANALYTICS DATABASE
-- FILE: 02_data.sql
-- Description: Sample data — regions, customers, products, orders
-- ============================================================

USE ecommerce_analytics;

-- ── REGIONS ──────────────────────────────────────────────────
INSERT INTO regions (region_name, country) VALUES
('North',  'India'),
('South',  'India'),
('East',   'India'),
('West',   'India'),
('Central','India');

-- ── CATEGORIES ───────────────────────────────────────────────
INSERT INTO categories (category_name, parent_id) VALUES
('Electronics',    NULL),
('Fashion',        NULL),
('Home & Kitchen', NULL),
('Sports',         NULL),
('Books',          NULL),
('Mobiles',        1),
('Laptops',        1),
('Mens Clothing',  2),
('Womens Clothing',2),
('Kitchen Appliances', 3);

-- ── CUSTOMERS ────────────────────────────────────────────────
INSERT INTO customers (full_name, email, phone, gender, age, region_id, signup_date, customer_tier) VALUES
('Rishi Kumar',      'rishi@email.com',   '9876543210', 'Male',   22, 3, '2022-01-15', 'Gold'),
('Priya Sharma',     'priya@email.com',   '9876543211', 'Female', 28, 1, '2021-06-20', 'Platinum'),
('Arjun Mehta',      'arjun@email.com',   '9876543212', 'Male',   35, 4, '2022-03-10', 'Silver'),
('Sneha Patel',      'sneha@email.com',   '9876543213', 'Female', 24, 4, '2023-01-05', 'Bronze'),
('Vikram Singh',     'vikram@email.com',  '9876543214', 'Male',   45, 1, '2020-11-30', 'Platinum'),
('Ananya Iyer',      'ananya@email.com',  '9876543215', 'Female', 31, 2, '2021-08-14', 'Gold'),
('Rohan Gupta',      'rohan@email.com',   '9876543216', 'Male',   26, 1, '2022-07-22', 'Silver'),
('Meera Nair',       'meera@email.com',   '9876543217', 'Female', 29, 2, '2023-02-18', 'Bronze'),
('Karan Joshi',      'karan@email.com',   '9876543218', 'Male',   33, 5, '2021-04-09', 'Gold'),
('Divya Reddy',      'divya@email.com',   '9876543219', 'Female', 27, 2, '2022-09-25', 'Silver'),
('Amit Verma',       'amit@email.com',    '9876543220', 'Male',   40, 3, '2020-05-17', 'Platinum'),
('Pooja Agarwal',    'pooja@email.com',   '9876543221', 'Female', 23, 4, '2023-04-12', 'Bronze'),
('Suresh Nair',      'suresh@email.com',  '9876543222', 'Male',   38, 2, '2021-12-01', 'Gold'),
('Kavitha Menon',    'kavitha@email.com', '9876543223', 'Female', 32, 2, '2022-06-30', 'Silver'),
('Rahul Tiwari',     'rahul@email.com',   '9876543224', 'Male',   25, 5, '2023-03-08', 'Bronze'),
('Nisha Yadav',      'nisha@email.com',   '9876543225', 'Female', 30, 1, '2021-10-19', 'Gold'),
('Deepak Chauhan',   'deepak@email.com',  '9876543226', 'Male',   36, 3, '2022-02-14', 'Silver'),
('Sonal Shah',       'sonal@email.com',   '9876543227', 'Female', 26, 4, '2023-05-21', 'Bronze'),
('Manish Pillai',    'manish@email.com',  '9876543228', 'Male',   43, 2, '2020-08-03', 'Platinum'),
('Rekha Das',        'rekha@email.com',   '9876543229', 'Female', 34, 3, '2022-11-11', 'Silver');

-- ── PRODUCTS ─────────────────────────────────────────────────
INSERT INTO products (product_name, category_id, brand, price, cost_price, stock_qty, launch_date) VALUES
('iPhone 15 Pro',           6,  'Apple',    129999.00, 95000.00, 150, '2023-09-22'),
('Samsung Galaxy S24',      6,  'Samsung',   79999.00, 58000.00, 200, '2024-01-17'),
('OnePlus 12',              6,  'OnePlus',   64999.00, 46000.00, 180, '2024-01-23'),
('Redmi Note 13 Pro',       6,  'Xiaomi',    26999.00, 18000.00, 500, '2023-11-10'),
('Dell XPS 15',             7,  'Dell',     149999.00,110000.00,  80, '2023-08-15'),
('HP Pavilion 15',          7,  'HP',        65999.00, 48000.00, 120, '2023-06-20'),
('Lenovo IdeaPad Slim 5',   7,  'Lenovo',    57999.00, 41000.00, 100, '2023-07-10'),
('MacBook Air M2',          7,  'Apple',    114999.00, 85000.00,  60, '2023-06-06'),
('Mens Formal Shirt',       8,  'Van Heusen',  1299.00,   600.00,1000, '2023-01-01'),
('Mens Casual Jeans',       8,  'Levis',       2499.00,  1100.00, 800, '2023-01-01'),
('Womens Kurti Set',        9,  'W',            999.00,   420.00,1200, '2023-02-14'),
('Womens Saree',            9,  'Fabindia',    3499.00,  1500.00, 600, '2023-03-08'),
('Instant Pot 7-in-1',      10, 'Instant',    8999.00,  5500.00, 250, '2022-11-01'),
('Philips Air Fryer',       10, 'Philips',    7499.00,  4800.00, 300, '2023-04-15'),
('Yoga Mat Premium',        4,  'Boldfit',     999.00,   400.00,2000, '2023-01-10'),
('Dumbell Set 20kg',        4,  'Kore',       3499.00,  1800.00, 400, '2023-02-20'),
('Python Crash Course',     5,  'OReilly',     799.00,   300.00,5000, '2022-06-01'),
('Data Science Handbook',   5,  'OReilly',     899.00,   350.00,4000, '2022-08-15'),
('boAt Rockerz 450',        1,  'boAt',       1999.00,   900.00,1500, '2023-05-01'),
('Sony WH-1000XM5',         1,  'Sony',      29999.00, 20000.00, 200, '2023-03-25');

-- ── ORDERS ───────────────────────────────────────────────────
INSERT INTO orders (customer_id, order_date, status, payment_method, shipping_charge, discount_amount) VALUES
(1,  '2024-01-05 10:30:00', 'Delivered',   'UPI',            0.00,  500.00),
(2,  '2024-01-07 14:15:00', 'Delivered',   'Credit Card',    0.00, 2000.00),
(3,  '2024-01-10 09:00:00', 'Delivered',   'Debit Card',    99.00,    0.00),
(4,  '2024-01-12 16:45:00', 'Delivered',   'Cash on Delivery',49.00, 0.00),
(5,  '2024-01-15 11:20:00', 'Delivered',   'Net Banking',    0.00, 5000.00),
(6,  '2024-01-18 13:00:00', 'Delivered',   'UPI',            0.00,  200.00),
(7,  '2024-01-20 17:30:00', 'Shipped',     'Credit Card',    0.00,  100.00),
(8,  '2024-01-22 08:45:00', 'Processing',  'UPI',           49.00,    0.00),
(9,  '2024-01-25 12:10:00', 'Delivered',   'Debit Card',     0.00,  300.00),
(10, '2024-01-28 15:30:00', 'Delivered',   'Credit Card',    0.00,  150.00),
(11, '2024-02-02 10:00:00', 'Delivered',   'Net Banking',    0.00, 3000.00),
(12, '2024-02-05 14:20:00', 'Delivered',   'UPI',           49.00,    0.00),
(13, '2024-02-08 09:30:00', 'Cancelled',   'Credit Card',    0.00,    0.00),
(14, '2024-02-10 16:00:00', 'Delivered',   'Debit Card',     0.00,  250.00),
(15, '2024-02-14 11:45:00', 'Delivered',   'Cash on Delivery',99.00, 0.00),
(1,  '2024-02-18 13:30:00', 'Delivered',   'UPI',            0.00,  200.00),
(2,  '2024-02-20 10:15:00', 'Returned',    'Credit Card',    0.00, 1000.00),
(16, '2024-02-22 14:00:00', 'Delivered',   'Net Banking',    0.00,  500.00),
(17, '2024-02-25 09:45:00', 'Delivered',   'UPI',            0.00,    0.00),
(18, '2024-02-28 17:00:00', 'Shipped',     'Debit Card',    49.00,    0.00),
(5,  '2024-03-02 11:00:00', 'Delivered',   'Credit Card',    0.00, 2000.00),
(19, '2024-03-05 13:15:00', 'Delivered',   'UPI',            0.00,    0.00),
(20, '2024-03-08 10:30:00', 'Delivered',   'Net Banking',    0.00,  300.00),
(6,  '2024-03-10 15:00:00', 'Delivered',   'UPI',            0.00,  100.00),
(9,  '2024-03-12 12:30:00', 'Delivered',   'Debit Card',     0.00,    0.00),
(11, '2024-03-15 09:00:00', 'Delivered',   'Credit Card',    0.00, 1500.00),
(3,  '2024-03-18 16:30:00', 'Processing',  'UPI',           49.00,    0.00),
(7,  '2024-03-20 14:00:00', 'Delivered',   'Cash on Delivery',99.00, 0.00),
(13, '2024-03-22 11:15:00', 'Delivered',   'Net Banking',    0.00,  200.00),
(15, '2024-03-25 10:45:00', 'Delivered',   'Credit Card',    0.00,    0.00);

-- ── ORDER ITEMS ──────────────────────────────────────────────
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  1, 129999.00),
(1,  19, 1,   1999.00),
(2,  8,  1, 114999.00),
(3,  6,  1,  65999.00),
(4,  11, 2,    999.00),
(4,  15, 1,    999.00),
(5,  5,  1, 149999.00),
(5,  8,  1, 114999.00),
(6,  13, 1,   8999.00),
(6,  14, 1,   7499.00),
(7,  2,  1,  79999.00),
(8,  4,  2,  26999.00),
(9,  16, 1,   3499.00),
(9,  15, 2,    999.00),
(10, 9,  3,   1299.00),
(10, 10, 1,   2499.00),
(11, 1,  1, 129999.00),
(11, 20, 1,  29999.00),
(12, 12, 1,   3499.00),
(12, 11, 2,    999.00),
(13, 3,  1,  64999.00),
(14, 14, 1,   7499.00),
(14, 13, 1,   8999.00),
(15, 17, 2,    799.00),
(15, 18, 1,    899.00),
(16, 19, 2,   1999.00),
(17, 7,  1,  57999.00),
(18, 4,  1,  26999.00),
(19, 20, 1,  29999.00),
(20, 15, 3,    999.00),
(21, 5,  1, 149999.00),
(22, 19, 1,   1999.00),
(22, 16, 1,   3499.00),
(23, 2,  1,  79999.00),
(24, 14, 1,   7499.00),
(25, 10, 2,   2499.00),
(25, 9,  3,   1299.00),
(26, 1,  1, 129999.00),
(27, 6,  1,  65999.00),
(28, 12, 2,   3499.00),
(29, 3,  1,  64999.00),
(30, 17, 3,    799.00),
(30, 18, 2,    899.00);

-- ── REVIEWS ──────────────────────────────────────────────────
INSERT INTO reviews (product_id, customer_id, rating, review_text, review_date) VALUES
(1,  1,  5, 'Excellent phone, worth every rupee!',         '2024-01-20'),
(8,  2,  5, 'MacBook M2 is blazing fast.',                 '2024-01-25'),
(6,  3,  4, 'Good laptop for the price.',                  '2024-01-28'),
(11, 4,  3, 'Average quality, expected better.',           '2024-01-30'),
(5,  5,  5, 'Dell XPS 15 is a beast!',                     '2024-02-05'),
(13, 6,  4, 'Instant Pot changed my cooking routine.',     '2024-02-10'),
(2,  7,  4, 'Samsung S24 has great camera.',               '2024-02-15'),
(4,  8,  5, 'Best budget phone under 30k.',                '2024-02-18'),
(16, 9,  4, 'Good dumbbell set, sturdy build.',            '2024-02-20'),
(9,  10, 3, 'Shirt material is okay, not great.',          '2024-02-25'),
(1,  11, 5, 'iPhone 15 Pro is simply amazing.',            '2024-03-05'),
(20, 11, 5, 'Sony headphones are noise-cancelling gods.',  '2024-03-06'),
(12, 12, 4, 'Beautiful saree, fast delivery.',             '2024-03-08'),
(14, 14, 5, 'Philips Air Fryer is a kitchen must-have.',   '2024-03-12'),
(17, 15, 5, 'Python Crash Course is the best book!',       '2024-03-20'),
(19, 16, 4, 'boAt Rockerz sound quality is impressive.',   '2024-03-22'),
(7,  17, 4, 'Lenovo slim laptop is light and fast.',       '2024-03-25'),
(4,  18, 4, 'Redmi 13 Pro great value for money.',         '2024-03-26'),
(3,  19, 5, 'OnePlus 12 performance is top notch.',        '2024-03-28'),
(2,  20, 3, 'Samsung good but battery life average.',      '2024-03-29');

SELECT 'Data inserted successfully!' AS Status;
