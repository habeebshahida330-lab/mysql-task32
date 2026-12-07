-- Task 1: Student Management Database

CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50),
    age INT,
    marks DECIMAL(5,2)
);

INSERT INTO students (student_name, email, department, age, marks) VALUES
('Aarav Sharma', 'aarav.sharma@example.com', 'Computer Science', 20, 88.50),
('Priya Patel', 'priya.patel@example.com', 'Information Technology', 21, 91.25),
('Rohan Kumar', 'rohan.kumar@example.com', 'Mechanical', 22, 76.80),
('Sneha Reddy', 'sneha.reddy@example.com', 'Civil', 20, 84.40),
('Aditya Singh', 'aditya.singh@example.com', 'Electrical', 23, 79.75),
('Meera Nair', 'meera.nair@example.com', 'Computer Science', 21, 93.10),
('Kabir Das', 'kabir.das@example.com', 'Information Technology', 22, 82.35),
('Ananya Gupta', 'ananya.gupta@example.com', 'Mechanical', 19, 87.20),
('Vikram Joshi', 'vikram.joshi@example.com', 'Civil', 21, 74.90),
('Isha Kapoor', 'isha.kapoor@example.com', 'Electrical', 20, 90.60);

-- Display all student records
SELECT * FROM students;
