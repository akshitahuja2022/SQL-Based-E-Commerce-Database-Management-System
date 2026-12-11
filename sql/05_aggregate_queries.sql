-- ==========================================
-- 1. Aggregate Function
-- ==========================================

USE ecommerce_db;

-- Count all customers.
SELECT COUNT(*) FROM customers;

-- Count all products.
SELECT COUNT(*) FROM products;

-- Calculate total stock available across all products.
SELECT SUM(stock_quantity) FROM products;

-- Calculate total revenue from all orders.
SELECT SUM(total_amount) FROM orders;

-- Find the average product price.
SELECT AVG(price) FROM products;

-- Find the cheapest product price.
SELECT MIN(price) FROM products;

-- Find the most expensive product price.
SELECT MAX(price) FROM products;

-- Find the largest order amount.
SELECT MAX(total_amount) FROM orders;