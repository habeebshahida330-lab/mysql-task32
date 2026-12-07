-- Task 18: Product Stock Analysis
-- Run these queries using the existing products table.

-- 1. Count the total products
SELECT COUNT(*) AS total_products
FROM products;

-- 2. Calculate the total stock quantity
SELECT SUM(quantity) AS total_stock_quantity
FROM products;

-- 3. Find the highest-priced product
SELECT * FROM products
ORDER BY price DESC
LIMIT 1;

-- 4. Find the lowest-priced product
SELECT * FROM products
ORDER BY price ASC
LIMIT 1;

-- 5. Calculate average product price
SELECT AVG(price) AS average_price
FROM products;

-- 6. Find total stock quantity category-wise
SELECT category, SUM(quantity) AS total_quantity
FROM products
GROUP BY category;

-- 7. Display categories containing more than 3 products
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
HAVING COUNT(*) > 3;
