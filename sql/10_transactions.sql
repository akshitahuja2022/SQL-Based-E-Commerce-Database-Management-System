-- ==========================================
-- Transactions (COMMIT and ROLLBACK)
-- ==========================================

USE ecommerce_db;

-- Update the price of a product and permanently save the change.

SELECT product_id, product_name, price
FROM products
WHERE product_id = 1;

-- Execute - start the transaction operation
START TRANSACTION;

UPDATE products
SET PRICE = 17999
WHERE product_id = 1;

COMMIT;

--  ROLLBACK
-- Update a product price, but undo the change instead of saving it.

START TRANSACTION;

UPDATE products
SET price = 16999
WHERE product_id =1;

SELECT product_id, product_name, price
FROM products
WHERE product_id = 1;

ROLLBACK;

-- Update product stock and order status, but undo both changes.
START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 5
WHERE product_id = 1;

UPDATE orders
SET order_status = 'Processing'
WHERE order_id = 1;

SELECT product_id, stock_quantity
FROM products
WHERE product_id = 1;

SELECT order_id, order_status
FROM orders
WHERE order_id = 1;

ROLLBACK;
