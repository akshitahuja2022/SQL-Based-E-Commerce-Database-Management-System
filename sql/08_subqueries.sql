-- ==========================================
-- SUB QUERIES IN SQL
-- ==========================================

-- Find products whose price is greater than the average price of all products.

SELECT * 
FROM products
WHERE price > 
    (SELECT AVG(price) from products);

-- Find the most expensive product 
SELECT * 
FROM products
WHERE price = 
    (SELECT MAX(PRICE) FROM products);

-- Find products belonging to the Electronics category
SELECT * 
FROM products
WHERE category_id = 
    (SELECT category_id
    FROM categories
    WHERE category_name = 'Electronics');

-- Find products that have never been ordered
SELECT * 
FROM products 
WHERE product_id NOT IN 
   (SELECT product_id FROM order_items);

