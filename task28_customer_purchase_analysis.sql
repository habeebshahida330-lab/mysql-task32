-- Task 28: Customer Purchase Analysis
-- Run these queries using the existing customers and orders tables.

-- 1. Display customers whose total purchases exceed ₹10,000
SELECT c.customer_id, c.customer_name,
       SUM(o.total_amount) AS total_purchase_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > 10000;

-- 2. Find the customer who placed the highest-value order
SELECT c.customer_name, o.order_id, o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.total_amount = (SELECT MAX(total_amount) FROM orders);

-- 3. Display customers who placed more than 3 orders
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 4. Display customers whose total purchase amount is above the average customer purchase amount
SELECT c.customer_id, c.customer_name,
       SUM(o.total_amount) AS total_purchase_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS totals
);

-- 5. Find customers who have not placed any orders
SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
