-- ==========================================
-- JOINS in SQL
-- ==========================================

-- Display customers with their orders (INNER JOIN)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount,
    o.order_status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
    
    
-- Display all customers with their orders (LEFT JOIN)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.total_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
    
-- Display products with their category names (INNER JOIN)

SELECT 
  p.product_id, 
  p.product_name, 
  p.price, 
  c.category_id, 
  c.category_name 
FROM products as p
INNER JOIN 
categories as c
on p.category_id = c.category_id;