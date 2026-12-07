-- Task 2: Employee Management Database

CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    designation VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

INSERT INTO employees (employee_name, designation, department, salary, joining_date) VALUES
('Rahul Mehta', 'Software Engineer', 'IT', 65000.00, '2022-01-15'),
('Neha Verma', 'HR Manager', 'Human Resources', 72000.00, '2021-06-10'),
('Arjun Rao', 'Accountant', 'Finance', 58000.00, '2023-02-20'),
('Pooja Iyer', 'Marketing Executive', 'Marketing', 48000.00, '2022-09-01'),
('Sanjay Malhotra', 'Project Manager', 'IT', 95000.00, '2020-11-12'),
('Kavya Menon', 'Business Analyst', 'Operations', 68000.00, '2023-04-18'),
('Nikhil Jain', 'Sales Executive', 'Sales', 52000.00, '2022-07-25'),
('Ritika Bose', 'Graphic Designer', 'Design', 55000.00, '2021-12-05'),
('Amit Chauhan', 'Quality Analyst', 'IT', 61000.00, '2023-01-30'),
('Divya Shah', 'Finance Manager', 'Finance', 88000.00, '2020-08-14');

-- Display all employee information
SELECT * FROM employees;
