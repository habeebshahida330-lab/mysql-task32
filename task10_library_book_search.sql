-- Task 10: Library Book Search
-- Run these queries using the existing books table.

-- 1. Books costing less than ₹500
SELECT * FROM books
WHERE price < 500;

-- 2. Books with more than 5 available copies
SELECT * FROM books
WHERE available_copies > 5;

-- 3. Books belonging to Science or Programming categories
SELECT * FROM books
WHERE category IN ('Science', 'Programming');

-- 4. Books written by a particular author
-- Change 'James Clear' to the required author
SELECT * FROM books
WHERE author = 'James Clear';

-- 5. Books whose names contain 'Java'
SELECT * FROM books
WHERE book_name LIKE '%Java%';
