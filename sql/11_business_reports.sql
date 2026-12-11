-- ==========================================
--  Business Reports: SQL queries for:
--    1. Customer order history
--    2. Product-wise sales
--    3. Total revenue
--    4. Category-wise product sales
--   -5. Top-selling products
--   -6. Customers with no orders
--   -7. Orders with payment details
-- ==========================================


USE ecommerce_db;

-- Report 1 – Customer Order History
-- Business question: What orders has each customer placed?
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.order_status
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;


-- Report 2 – Product-wise Sales
-- Business question: How many units of each product have been sold, and how much sales value did each product generate?
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC;

-- Report 3 – Total Revenue
-- Business question: How much total order value has the business generated?
SELECT
    SUM(total_amount) AS total_order_revenue
FROM orders;


-- Report 4 – Category-wise Product Sales
-- Business question: Which product category generates the most sales?
SELECT
    c.category_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM categories c
INNER JOIN products p
    ON c.category_id = p.category_id
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY total_sales DESC;

-- Report 5 – Top-selling Products
-- Business question: Which five products have sold the highest number of units?
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_units_sold DESC
LIMIT 5;

-- Report 6 – Customers with No Orders
-- Business question: Which registered customers have never purchased anything?
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Report 7 – Orders with Payment Details
-- Business question: What is the payment status and payment method for each order?
SELECT
    o.order_id,
    o.total_amount,
    o.order_status,
    p.payment_method,
    p.amount AS payment_amount,
    p.payment_status,
    p.payment_date
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
ORDER BY o.order_id;

