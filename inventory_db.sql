-- Task 3: Product Inventory Database

CREATE DATABASE IF NOT EXISTS inventory_db;
USE inventory_db;

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    supplier VARCHAR(100)
);

INSERT INTO products (product_name, category, price, quantity, supplier) VALUES
('Laptop', 'Electronics', 55000.00, 20, 'Tech Solutions Ltd'),
('Wireless Mouse', 'Accessories', 799.00, 150, 'Digital Gear Supply'),
('Office Chair', 'Furniture', 6500.00, 35, 'Comfort Furnishings'),
('Notebook Pack', 'Stationery', 250.00, 200, 'Paper World'),
('Smartphone', 'Electronics', 22000.00, 45, 'Mobile Traders'),
('Desk Lamp', 'Furniture', 1200.00, 60, 'Bright Home Supplies'),
('USB Flash Drive', 'Accessories', 650.00, 120, 'Memory Store'),
('Printer', 'Electronics', 14500.00, 18, 'Office Equipment Co'),
('Whiteboard', 'Stationery', 2800.00, 25, 'Classroom Supplies'),
('Keyboard', 'Accessories', 1800.00, 90, 'Digital Gear Supply');

-- Display all products
SELECT * FROM products;

-- Display only product names and prices
SELECT product_name, price FROM products;
