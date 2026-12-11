# Project Documentation
# SQL-Based E-Commerce Database Management System

## 1. Introduction

The SQL-Based E-Commerce Database Management System is designed to manage the major data operations of an online shopping platform using a relational database.

The project uses MySQL to store and manage customer details, product information, categories, orders, order items, and payment information.

The main objective is to apply SQL concepts practically and understand how relational databases maintain data consistency and retrieve meaningful information.

## 2. Project Objectives

The main objectives are:

- Design a structured relational database for an e-commerce platform.
- Store customer, product, order, and payment information.
- Establish relationships between tables using primary and foreign keys.
- Perform CRUD operations on database records.
- Retrieve information using filtering, sorting, joins, and subqueries.
- Generate business reports using aggregate functions and grouping.
- Improve query performance using indexes.
- Understand transaction management using COMMIT and ROLLBACK.

## 3. Database Information

**Database Name:** `ecommerce_db`

**Database Type:** Relational Database Management System (RDBMS)

**Database Software:** MySQL

The database consists of six tables:

1. customers
2. categories
3. products
4. orders
5. order_items
6. payments

## 4. Database Design

### 4.1 Customers Table

Stores information about registered customers.

| Column | Data Type | Description |
|---|---|---|
| customer_id | INT | Primary key, auto-increment |
| first_name | VARCHAR(50) | Customer's first name |
| last_name | VARCHAR(50) | Customer's last name |
| email | VARCHAR(100) | Unique email address |
| phone | VARCHAR(15) | Unique phone number |
| address | VARCHAR(255) | Customer address |
| city | VARCHAR(50) | Customer city |
| created_at | TIMESTAMP | Account creation timestamp |

### 4.2 Categories Table

Stores different product categories.

| Column | Data Type | Description |
|---|---|---|
| category_id | INT | Primary key, auto-increment |
| category_name | VARCHAR(100) | Unique category name |
| description | TEXT | Category description |

### 4.3 Products Table

Stores product details and inventory information.

| Column | Data Type | Description |
|---|---|---|
| product_id | INT | Primary key, auto-increment |
| category_id | INT | Foreign key referencing categories |
| product_name | VARCHAR(150) | Product name |
| description | TEXT | Product description |
| price | DECIMAL(10,2) | Product price |
| stock_quantity | INT | Available stock |
| created_at | TIMESTAMP | Product creation timestamp |

### 4.4 Orders Table

Stores orders placed by customers.

| Column | Data Type | Description |
|---|---|---|
| order_id | INT | Primary key, auto-increment |
| customer_id | INT | Foreign key referencing customers |
| order_date | DATETIME | Order creation date |
| total_amount | DECIMAL(10,2) | Total order amount |
| order_status | VARCHAR(30) | Current order status |

### 4.5 Order Items Table

Stores the products included in each order.

| Column | Data Type | Description |
|---|---|---|
| order_item_id | INT | Primary key, auto-increment |
| order_id | INT | Foreign key referencing orders |
| product_id | INT | Foreign key referencing products |
| quantity | INT | Number of units ordered |
| unit_price | DECIMAL(10,2) | Product price at the time of order |

### 4.6 Payments Table

Stores payment details for customer orders.

| Column | Data Type | Description |
|---|---|---|
| payment_id | INT | Primary key, auto-increment |
| order_id | INT | Foreign key referencing orders |
| payment_method | VARCHAR(50) | Payment method |
| amount | DECIMAL(10,2) | Payment amount |
| payment_status | VARCHAR(30) | Payment status |
| payment_date | DATETIME | Payment date |

## 5. Table Relationships

The database uses primary keys and foreign keys to maintain relationships between tables.

### Relationships

1. **Customers → Orders (One-to-Many)**  
   One customer can place multiple orders. Each order belongs to one customer.

2. **Categories → Products (One-to-Many)**  
   One category can contain multiple products. Each product belongs to one category.

3. **Orders → Order Items (One-to-Many)**  
   One order can contain multiple order items. Each order item belongs to one order.

4. **Products → Order Items (One-to-Many)**  
   One product can appear in multiple order items.

5. **Orders → Payments (One-to-Many)**  
   The schema allows multiple payment records for one order. Each payment record belongs to one order.

### Foreign Key Constraints

| Child Table | Foreign Key | Referenced Table |
|---|---|---|
| products | category_id | categories |
| orders | customer_id | customers |
| order_items | order_id | orders |
| order_items | product_id | products |
| payments | order_id | orders |

These relationships help maintain referential integrity and prevent invalid references between related records.

## 6. Sample Data

Sample records were inserted into all six tables.

The initial dataset contains:

| Table | Number of Records |
|---|---:|
| customers | 10 |
| categories | 6 |
| products | 15 |
| orders | 12 |
| order_items | 24 |
| payments | 12 |
| **Total** | **79** |

### Sample Data Explanation

- Customers table contains customer names, email addresses, phone numbers, and addresses.
- Categories table contains product category names and descriptions.
- Products table contains product names, category references, prices, and stock quantities.
- Orders table contains customer references, order dates, total amounts, and order statuses.
- Order Items table connects products with orders and stores quantities and unit prices.
- Payments table stores payment methods, amounts, dates, and payment statuses.

The complete sample records are available in `03_insert_sample_data.sql`.

The above record counts represent the initial sample data before any later CRUD deletions.

## 7. SQL Concepts Implemented

### 7.1 Database Creation

Used CREATE DATABASE to create the e-commerce database and USE to select it.

### 7.2 Table Creation

Used CREATE TABLE to define the six tables with appropriate columns and data types.

### 7.3 Constraints

Implemented the following constraints:

- PRIMARY KEY: Uniquely identifies each record.
- FOREIGN KEY: Establishes relationships between tables.
- NOT NULL: Prevents required fields from having NULL values.
- UNIQUE: Prevents duplicate values in selected columns.
- DEFAULT: Assigns default values when none are provided.
- CHECK: Validates values against specified conditions.

### 7.4 CRUD Operations

Implemented the four basic database operations:

- INSERT: Adds new records.
- SELECT: Retrieves existing records.
- UPDATE: Modifies existing records.
- DELETE: Removes records.

### 7.5 Filtering and Sorting

Used WHERE to filter records and ORDER BY to sort query results.

### 7.6 Aggregate Functions

Used:

- COUNT() to count records.
- SUM() to calculate totals.
- AVG() to calculate averages.
- MIN() to find minimum values.
- MAX() to find maximum values.

### 7.7 GROUP BY and HAVING

Used GROUP BY to group records and HAVING to filter grouped results based on aggregate conditions.

### 7.8 Joins

Implemented:

- INNER JOIN: Retrieves matching records from related tables.
- LEFT JOIN: Retrieves all records from the left table, including records without matching rows in the right table.

### 7.9 Subqueries

Used nested queries to solve practical business questions, including finding records based on results returned by another query.

### 7.10 Indexes and Query Optimization

Created indexes on suitable columns to improve data retrieval performance.

Used EXPLAIN to examine query execution plans.

### 7.11 Transactions

Implemented transaction management using:

- START TRANSACTION: Begins a transaction.
- COMMIT: Permanently saves changes.
- ROLLBACK: Reverses uncommitted changes.
- SAVEPOINT: Creates a point within a transaction to which changes can be rolled back.

## 8. Business Reports

The database supports the following business reports:

### 8.1 Customer Order History

Displays customer details along with their order information, including order date, total amount, and order status.

### 8.2 Product-Wise Sales

Calculates the total units sold and total sales amount for each product.

### 8.3 Total Revenue

Calculates the total order value using the SUM() aggregate function on the orders table.

Payment-based revenue can also be calculated separately by considering only successful payments.

### 8.4 Category-Wise Product Sales

Groups product sales by category to identify the sales performance of each category.

### 8.5 Top-Selling Products

Identifies the products with the highest number of units sold using SUM(), ORDER BY, and LIMIT.

### 8.6 Customers With No Orders

Identifies customers who have not placed any orders using LEFT JOIN and IS NULL.

### 8.7 Orders With Payment Details

Displays order information along with payment methods, payment amounts, payment dates, and payment statuses.

## 9. Transaction Demonstration

Transactions were used to understand how database changes can be committed or rolled back.

### COMMIT Example

A transaction was started, a database record was modified, and COMMIT was executed to save the change permanently.

### ROLLBACK Example

A transaction was started, a database record was modified, and ROLLBACK was executed to undo the uncommitted change.

### SAVEPOINT Example

SAVEPOINT was used to create a checkpoint within a transaction and demonstrate partial rollback.

These operations demonstrate how MySQL transactions help maintain data consistency.

## 10. Key Findings

Through this project, the following practical findings and concepts were demonstrated:

- Relational database design helps organize e-commerce information into related tables.
- Primary keys and foreign keys maintain relationships and referential integrity.
- JOIN operations make it possible to retrieve information from multiple tables.
- Aggregate functions and GROUP BY help summarize sales and order information.
- Subqueries help answer more complex business questions.
- Indexes can improve data retrieval performance for suitable queries.
- Transactions provide control over database modifications through COMMIT and ROLLBACK.
- Business reports help analyze customer orders, product performance, and payment information.

## 11. Conclusion

The SQL-Based E-Commerce Database Management System successfully demonstrates the practical implementation of relational database concepts using MySQL.

The project covers database design, data manipulation, data retrieval, business reporting, query optimization, and transaction management.

It provides practical experience in writing SQL queries and understanding how relational databases are used to manage real-world e-commerce operations.

## 12. Project Files

The project includes:

- SQL scripts for database creation and table design.
- SQL scripts containing sample data.
- SQL queries demonstrating different SQL concepts.
- Business report queries.
- Transaction demonstration queries.
- MySQL Workbench execution screenshots.
- README and project documentation.