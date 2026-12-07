-- Task 21: College Department and Student Management
CREATE DATABASE IF NOT EXISTS college_db;
USE college_db;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Optional sample data
INSERT INTO departments (department_id, department_name) VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'Mechanical');

INSERT INTO students (student_id, student_name, department_id) VALUES
(1, 'Arun Kumar', 1),
(2, 'Priya Sharma', 1),
(3, 'Rahul Verma', 2),
(4, 'Aisha Khan', NULL);

-- 1. Display students with their department names
SELECT s.student_name, d.department_name
FROM students s
LEFT JOIN departments d ON s.department_id = d.department_id;

-- 2. Display all departments, including those without students
SELECT d.department_name, s.student_name
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id;

-- 3. Display students belonging to the CSE department
SELECT s.student_name
FROM students s
JOIN departments d ON s.department_id = d.department_id
WHERE d.department_name = 'CSE';

-- 4. Display departments with their student counts
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- 5. Display students who are not assigned to any department
SELECT student_id, student_name
FROM students
WHERE department_id IS NULL;
