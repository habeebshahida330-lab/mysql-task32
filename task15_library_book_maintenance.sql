-- Task 15: Library Book Maintenance
-- Run these statements using the existing books table.

-- 1. Increase the price of books by 5%
UPDATE books
SET price = price * 1.05;

-- 2. Update available copies after receiving new stock
-- Change 1 and 20 to the required book ID and stock quantity
UPDATE books
SET available_copies = 20
WHERE book_id = 1;

-- 3. Change the category of a book
-- Change 1 and 'Science' to the required book ID and category
UPDATE books
SET category = 'Science'
WHERE book_id = 1;

-- 4. Delete a book using its ID
-- Change 1 to the required book ID
DELETE FROM books
WHERE book_id = 1;

-- 5. Display the 3 most expensive books
SELECT * FROM books
ORDER BY price DESC
LIMIT 3;
