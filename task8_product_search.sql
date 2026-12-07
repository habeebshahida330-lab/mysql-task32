-- Task 8: Product Search System
-- Run these queries using the existing products table.

-- 1. Products costing more than ₹1,000
SELECT * FROM products
WHERE price > 1000;

-- 2. Products with quantity below 10
SELECT * FROM products
WHERE quantity < 10;

-- 3. Products belonging to Electronics or Furniture
SELECT * FROM products
WHERE category IN ('Electronics', 'Furniture');

-- 4. Products whose names contain the word 'Phone'
SELECT * FROM products
WHERE product_name LIKE '%Phone%';

-- 5. Products with prices between ₹500 and ₹5,000
SELECT * FROM products
WHERE price BETWEEN 500 AND 5000;
