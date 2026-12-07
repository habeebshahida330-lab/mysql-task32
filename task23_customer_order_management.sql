-- Task 23: Customer and Order Management
CREATE DATABASE IF NOT EXISTS customer_db;
USE customer_db;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Optional sample data
INSERT INTO customers (customer_id, customer_name, city) VALUES
(1, 'Ravi Kumar', 'Chennai'),
(2, 'Neha Gupta', 'Delhi'),
(3, 'Sam Wilson', 'Mumbai'),
(4, 'Lakshmi Iyer', 'Pune');

INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES
(101, 1, '2024-05-10', 6500.00),
(102, 1, '2024-06-15', 3200.00),
(103, 2, '2024-07-01', 4800.00),
(104, 3, '2024-08-20', 7500.00);

-- 1. Display customer names with their order details
SELECT c.customer_name, o.order_id, o.order_date, o.total_amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 2. Display customers who have placed orders
SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- 3. Display customers who have never placed orders
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 4. Calculate the total order amount for each customer
SELECT c.customer_name, COALESCE(SUM(o.total_amount), 0) AS total_order_amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 5. Display customers who placed orders above ₹5,000
SELECT DISTINCT c.customer_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.total_amount > 5000;
