-- Task 12: Product Price Management
-- Run these statements using the existing products table.

-- 1. Increase the price of all products by 10%
UPDATE products
SET price = price * 1.10;

-- 2. Update the quantity of a particular product
-- Change 1 and 25 to the required product ID and quantity
UPDATE products
SET quantity = 25
WHERE product_id = 1;

-- 3. Change the category of a particular product
-- Change 1 and 'Electronics' to the required product ID and category
UPDATE products
SET category = 'Electronics'
WHERE product_id = 1;

-- 4. Delete products whose quantity is zero
DELETE FROM products
WHERE quantity = 0;

-- 5. Display all products sorted by price
SELECT * FROM products
ORDER BY price ASC;
