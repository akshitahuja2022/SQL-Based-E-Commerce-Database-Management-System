-- ==========================================
-- Indexes in SQL
-- ==========================================


-- Create an index on customer city.
CREATE INDEX idx_customer_city
ON customers(city);

-- Find City in customers tbale 
SELECT * FROM customers where city = 'Jaipur';

-- Create an index on product category_id.
CREATE INDEX idx_product_category
ON products(category_id);

-- Create an index on product price.
CREATE INDEX idx_products_price
ON products(price);

SELECT *
FROM products
WHERE price > 5000;

-- Display indexes on customers
SHOW INDEX FROM customers;

-- Display indexes on products
SHOW INDEX FROM products;

