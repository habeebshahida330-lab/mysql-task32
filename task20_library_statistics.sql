-- Task 20: Library Statistics
-- Run these queries using the existing books table.

-- 1. Count the total number of books
SELECT COUNT(*) AS total_books
FROM books;

-- 2. Calculate the average book price
SELECT AVG(price) AS average_price
FROM books;

-- 3. Find the most expensive book
SELECT * FROM books
ORDER BY price DESC
LIMIT 1;

-- 4. Find the cheapest book
SELECT * FROM books
ORDER BY price ASC
LIMIT 1;

-- 5. Calculate total available copies
SELECT SUM(available_copies) AS total_available_copies
FROM books;

-- 6. Count books category-wise
SELECT category, COUNT(*) AS book_count
FROM books
GROUP BY category;

-- 7. Display categories having more than 2 books
SELECT category, COUNT(*) AS book_count
FROM books
GROUP BY category
HAVING COUNT(*) > 2;
