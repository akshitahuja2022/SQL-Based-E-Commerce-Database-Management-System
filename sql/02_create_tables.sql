-- ==========================================
-- PROJECT: E-Commerce Database Management
-- FILE: 02_create_tables.sql
-- DATABASE: ecommerce_db
-- ==========================================

USE ecommerce_db;

-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
   customer_id INT AUTO_INCREMENT PRIMARY KEY,
   first_name VARCHAR(50) NOT NULL,
   last_name VARCHAR(50) NOT NULL,
   email VARCHAR(100) NOT NULL UNIQUE,
   phone VARCHAR(15) UNIQUE,
   address VARCHAR(255),
   city VARCHAR(50),
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. CATEGORIES TABLE 
CREATE TABLE categories (
     category_id INT AUTO_INCREMENT PRIMARY KEY,
	 category_name VARCHAR(100) NOT NULL UNIQUE,
     description TEXT
);

-- 3. PRODUCTS TABLE
CREATE TABLE products (
      product_id INT AUTO_INCREMENT PRIMARY KEY,
      category_id INT NOT NULL,
      product_name VARCHAR(150) NOT NULL,
      description TEXT,
	  price DECIMAL(10,2) NOT NULL,
      stock_quantity INT NOT NULL DEFAULT 0,
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      
      CONSTRAINT chk_product_stock
        CHECK (stock_quantity>=0),
        
	  CONSTRAINT fk_product_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


-- 4. ORDERS TABLE
CREATE TABLE orders (
  order_id INT NOT NULL PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  total_amount DECIMAL(10,2) NOT NULL,
  order_status VARCHAR(30) DEFAULT "Pending",
 
   CONSTRAINT chk_order_amount
	CHECK (total_amount >= 0),
    
    CONSTRAINT chk_order_status
     CHECK ( order_status IN (
         'Pending',
		 'Processing',
		 'Shipped',
		 'Delivered',
		 'Cancelled'
		)
       ), 
 
 CONSTRAINT fk_order_customer
  FOREIGN KEY (customer_id)
  REFERENCES customers(customer_id)
  ON DELETE RESTRICT
  ON UPDATE CASCADE
);

-- 5. ORDER_ITEMS TABLE
CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,

  CONSTRAINT chk_item_quantity
   CHECK ( quantity > 0),
   
   CONSTRAINT chk_item_price
   CHECK (unit_price >=0),
   
   CONSTRAINT fk_item_order
   FOREIGN KEY (order_id)
   REFERENCES orders(order_id)
   ON DELETE CASCADE
   ON UPDATE CASCADE,

   CONSTRAINT fk_item_product
   FOREIGN KEY (product_id)
   REFERENCES products(product_id)
   ON DELETE RESTRICT
   ON UPDATE CASCADE
); 

-- 6. PAYMENTS TABLE
CREATE TABLE payments (
   payment_id INT AUTO_INCREMENT PRIMARY KEY,
   order_id INT NOT NULL,
   payment_method VARCHAR(50) NOT NULL,
   amount DECIMAL(10,2) NOT NULL,
   payment_status VARCHAR(30) DEFAULT 'Pending',
   payment_date DATETIME,
   
   CONSTRAINT chk_payment_amount
    CHECK (amount >= 0),
    
    CONSTRAINT chk_payment_status
	 CHECK (
		payment_status IN (
			'Pending',
			'Successful',
			'Failed',
			'Refunded'
		)
	),
        
	CONSTRAINT fk_payment_order
	FOREIGN KEY (order_id)
	REFERENCES orders(order_id)
	ON DELETE CASCADE
	ON UPDATE CASCADE
);

-- Show all tables
SHOW TABLES;

-- Check individual table structures
DESCRIBE customers;
DESCRIBE categories;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE payments;

-- Check foreign key definitions
SHOW CREATE TABLE products;
SHOW CREATE TABLE orders;
SHOW CREATE TABLE order_items;
SHOW CREATE TABLE payments;