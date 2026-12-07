-- Task 22: Company Department and Employee Management
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Optional sample data
INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'IT', 'Bengaluru'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Bengaluru'),
(4, 'Marketing', 'Delhi');

INSERT INTO employees (employee_id, employee_name, salary, department_id) VALUES
(1, 'Anita Rao', 55000.00, 1),
(2, 'Vikram Singh', 48000.00, 2),
(3, 'Meera Nair', 65000.00, 3),
(4, 'Karan Patel', 72000.00, 1);

-- 1. Display employee names with department names
SELECT e.employee_name, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- 2. Display employees working in Bengaluru
SELECT e.employee_name, d.department_name, d.location
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.location = 'Bengaluru';

-- 3. Display all departments and their employees
SELECT d.department_name, e.employee_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id;

-- 4. Find the average salary of each department
SELECT d.department_name, AVG(e.salary) AS average_salary
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 5. Display departments without employees
SELECT d.department_id, d.department_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;
