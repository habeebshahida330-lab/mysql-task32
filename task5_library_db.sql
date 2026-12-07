-- Task 5: Library Management Database
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(150),
    author VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    available_copies INT
);

INSERT INTO books (book_name, author, category, price, available_copies) VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 399.00, 12),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 299.50, 8),
('Atomic Habits', 'James Clear', 'Self-Help', 499.00, 20),
('Clean Code', 'Robert C. Martin', 'Programming', 899.99, 15),
('A Brief History of Time', 'Stephen Hawking', 'Science', 650.00, 6),
('Harry Potter and the Philosopher\'s Stone', 'J.K. Rowling', 'Fantasy', 550.75, 18),
('Pride and Prejudice', 'Jane Austen', 'Classic', 250.00, 10),
('The Psychology of Money', 'Morgan Housel', 'Finance', 475.50, 14),
('Introduction to Algorithms', 'Thomas H. Cormen', 'Programming', 1299.00, 7),
('The Art of War', 'Sun Tzu', 'Philosophy', 199.99, 9);

-- Display all books
SELECT * FROM books;

-- Display books belonging to a particular category
-- Change 'Fiction' to the category you want to search for
SELECT * FROM books
WHERE category = 'Fiction';
