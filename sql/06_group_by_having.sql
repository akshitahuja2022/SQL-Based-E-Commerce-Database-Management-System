
-- ==========================================
-- GROUP BY and HAVING
-- ==========================================

-- Display only cities having more than one customer.
SELECT city, COUNT(*) 
FROM customers
GROUP BY city;

-- Count products in each category.
SELECT category_id, COUNT(*) 
FROM PRODUCTS
GROUP BY category_id;

-- Display customers whose total order amount exceeds ₹20,000.
SELECT customer_id, COUNT(*) FROM orders 
GROUP BY customer_id
HAVING SUM(total_amount) > 20000;

-- Find customers whose delivered orders total more than ₹10,000.
SELECT customer_id, COUNT(*) FROM orders
WHERE order_status = 'Delivered'
GROUP BY customer_id
HAVING SUM(total_amount) > 20000;
