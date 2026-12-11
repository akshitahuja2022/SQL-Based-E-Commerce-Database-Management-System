-- ==========================================
-- 1. Retriving Data from Tables
-- ==========================================

SELECT * FROM customers;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

-- Display customer names and email addresses from customers table
SELECT first_name, last_name, email FROM customers;

-- Display product_name, price from product table
SELECT product_name, price FROM products;

--  WHERE (Filtering Records)
SELECT * FROM products
WHERE price > 5000; 

SELECT *FROM customers
WHERE city = 'Jaipur';

-- Find products between ₹1,000 and ₹5,000
SELECT * FROM products
WHERE price BETWEEN 1000 AND 5000;

-- Find orders with Delivered status
SELECT * FROM orders
WHERE order_status = 'Delivered'; 

--  ORDER BY (Sorting Records)

-- Sort products by price (ascending)
SELECT *
FROM products
ORDER BY price ASC;

-- Sort products by price (descending)
SELECT *
FROM products
ORDER BY price DESC;

-- Update a product price
UPDATE products
SET price = 16999.00
WHERE product_id = 1;

-- Update customer city
UPDATE customers
SET city = 'Gurugram'
WHERE customer_id = 3;