-- Task 24: Online Shopping Product and Category Management
CREATE DATABASE IF NOT EXISTS shopping_db;
USE shopping_db;

CREATE TABLE IF NOT EXISTS categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Optional sample data
INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Furniture'),
(3, 'Books'),
(4, 'Clothing');

INSERT INTO products (product_id, product_name, price, category_id) VALUES
(1, 'Smartphone', 25000.00, 1),
(2, 'Laptop', 55000.00, 1),
(3, 'Office Chair', 8500.00, 2),
(4, 'Study Table', 12000.00, 2),
(5, 'Novel', 499.00, 3);

-- 1. Display product names with category names
SELECT p.product_name, c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id;

-- 2. Display products belonging to Electronics
SELECT p.product_name, p.price
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE c.category_name = 'Electronics';

-- 3. Display categories with their product counts
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- 4. Display categories without products
SELECT c.category_id, c.category_name
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
WHERE p.product_id IS NULL;

-- 5. Find the highest-priced product in each category
SELECT c.category_name, p.product_name, p.price
FROM categories c
JOIN products p ON p.category_id = c.category_id
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM products p2
    WHERE p2.category_id = c.category_id
);
