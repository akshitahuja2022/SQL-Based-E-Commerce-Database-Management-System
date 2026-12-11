-- ==========================================
-- 1. INSERT CUSTOMERS
-- ==========================================

INSERT INTO customers
(customer_id, first_name, last_name, email, phone, address, city)
VALUES
(1, 'Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Vaishali Nagar', 'Jaipur'),
(2, 'Priya', 'Verma', 'priya@gmail.com', '9876543211', 'Malviya Nagar', 'Jaipur'),
(3, 'Amit', 'Kumar', 'amit@gmail.com', '9876543212', 'Sector 15', 'Delhi'),
(4, 'Sneha', 'Gupta', 'sneha@gmail.com', '9876543213', 'Andheri West', 'Mumbai'),
(5, 'Rohit', 'Singh', 'rohit@gmail.com', '9876543214', 'Indiranagar', 'Bangalore'),
(6, 'Neha', 'Joshi', 'neha@gmail.com', '9876543215', 'Civil Lines', 'Jaipur'),
(7, 'Karan', 'Mehta', 'karan@gmail.com', '9876543216', 'Bandra East', 'Mumbai'),
(8, 'Anjali', 'Patel', 'anjali@gmail.com', '9876543217', 'Navrangpura', 'Ahmedabad'),
(9, 'Vikas', 'Yadav', 'vikas@gmail.com', '9876543218', 'Aliganj', 'Lucknow'),
(10, 'Pooja', 'Agarwal', 'pooja@gmail.com', '9876543219', 'Mansarovar', 'Jaipur');


-- ==========================================
-- 2. INSERT CATEGORIES
-- ==========================================

INSERT INTO categories
(category_id, category_name, description)
VALUES
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Clothing', 'Men and women clothing'),
(3, 'Books', 'Educational and general books'),
(4, 'Furniture', 'Home and office furniture'),
(5, 'Home Appliances', 'Electronic home appliances'),
(6, 'Sports & Fitness', 'Sports and fitness products');


-- ==========================================
-- 3. INSERT PRODUCTS
-- ==========================================

INSERT INTO products
(product_id, category_id, product_name, description, price, stock_quantity)
VALUES
(1, 1, 'Smartphone', 'Android smartphone', 15999.00, 50),
(2, 1, 'Headphones', 'Wireless headphones', 1999.00, 100),
(3, 1, 'Laptop', 'High performance laptop', 59999.00, 20),
(4, 1, 'Smartwatch', 'Fitness tracking smartwatch', 4999.00, 40),
(5, 2, 'T-Shirt', 'Cotton casual t-shirt', 799.00, 100),
(6, 2, 'Jeans', 'Denim jeans', 1499.00, 60),
(7, 2, 'Jacket', 'Winter jacket', 2999.00, 30),
(8, 3, 'Novel', 'Fictional story book', 499.00, 80),
(9, 3, 'SQL Programming Book', 'Learn SQL database concepts', 699.00, 50),
(10, 4, 'Office Chair', 'Ergonomic office chair', 8999.00, 15),
(11, 4, 'Study Desk', 'Wooden study desk', 12999.00, 10),
(12, 5, 'Blender', 'Electric kitchen blender', 2499.00, 25),
(13, 5, 'Coffee Maker', 'Automatic coffee maker', 3499.00, 20),
(14, 1, 'Gaming Mouse', 'Wireless gaming mouse', 1299.00, 70),
(15, 6, 'Water Bottle', 'Reusable sports water bottle', 399.00, 150);


-- ==========================================
-- 4. INSERT ORDERS
-- ==========================================

INSERT INTO orders
(order_id, customer_id, order_date, total_amount, order_status)
VALUES
(1, 1, '2026-11-01 10:30:00', 17998.00, 'Delivered'),
(2, 2, '2026-11-02 11:00:00', 61298.00, 'Delivered'),
(3, 1, '2026-11-05 14:20:00', 3097.00, 'Shipped'),
(4, 3, '2026-11-07 09:15:00', 1198.00, 'Delivered'),
(5, 4, '2026-11-10 16:45:00', 21998.00, 'Processing'),
(6, 5, '2026-11-12 12:00:00', 5998.00, 'Pending'),
(7, 6, '2026-11-15 13:30:00', 6298.00, 'Delivered'),
(8, 7, '2026-11-18 17:00:00', 2795.00, 'Shipped'),
(9, 8, '2026-11-20 10:00:00', 16398.00, 'Delivered'),
(10, 2, '2026-11-22 15:30:00', 3298.00, 'Pending'),
(11, 3, '2026-11-25 11:45:00', 60698.00, 'Processing'),
(12, 4, '2026-11-28 18:00:00', 11498.00, 'Delivered');


-- ==========================================
-- 5. INSERT ORDER ITEMS
-- ==========================================

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 1, 15999.00),
(2, 1, 2, 1, 1999.00),

(3, 2, 3, 1, 59999.00),
(4, 2, 14, 1, 1299.00),

(5, 3, 5, 2, 799.00),
(6, 3, 6, 1, 1499.00),

(7, 4, 8, 1, 499.00),
(8, 4, 9, 1, 699.00),

(9, 5, 10, 1, 8999.00),
(10, 5, 11, 1, 12999.00),

(11, 6, 12, 1, 2499.00),
(12, 6, 13, 1, 3499.00),

(13, 7, 4, 1, 4999.00),
(14, 7, 14, 1, 1299.00),

(15, 8, 15, 3, 399.00),
(16, 8, 5, 2, 799.00),

(17, 9, 1, 1, 15999.00),
(18, 9, 15, 1, 399.00),

(19, 10, 2, 1, 1999.00),
(20, 10, 14, 1, 1299.00),

(21, 11, 3, 1, 59999.00),
(22, 11, 9, 1, 699.00),

(23, 12, 10, 1, 8999.00),
(24, 12, 12, 1, 2499.00);

-- ==========================================
-- 6. INSERT PAYMENTS
-- ==========================================

INSERT INTO payments
(payment_id, order_id, payment_method, amount, payment_status, payment_date)
VALUES
(1, 1, 'UPI', 17998.00, 'Successful', '2026-11-01 10:35:00'),
(2, 2, 'Credit Card', 61298.00, 'Successful', '2026-11-02 11:05:00'),
(3, 3, 'UPI', 3097.00, 'Successful', '2026-11-05 14:25:00'),
(4, 4, 'Debit Card', 1198.00, 'Successful', '2026-11-07 09:20:00'),
(5, 5, 'Net Banking', 21998.00, 'Successful', '2026-11-10 16:50:00'),
(6, 6, 'UPI', 5998.00, 'Pending', NULL),
(7, 7, 'Credit Card', 6298.00, 'Successful', '2026-11-15 13:35:00'),
(8, 8, 'UPI', 2795.00, 'Successful', '2026-11-18 17:05:00'),
(9, 9, 'Debit Card', 16398.00, 'Successful', '2026-11-20 10:05:00'),
(10, 10, 'Credit Card', 3298.00, 'Failed', NULL),
(11, 11, 'Net Banking', 60698.00, 'Successful', '2026-11-25 11:50:00'),
(12, 12, 'UPI', 11498.00, 'Successful', '2026-11-28 18:05:00');