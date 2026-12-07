-- Task 29: Database Constraints and Integrity
CREATE DATABASE IF NOT EXISTS constraints_db;
USE constraints_db;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS employee_details (
    employee_id INT PRIMARY KEY,
    email VARCHAR(150) UNIQUE,
    employee_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 18),
    salary DECIMAL(10,2) DEFAULT 15000,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

-- 1. Insert valid employee records
INSERT INTO employee_details (employee_id, email, employee_name, age, salary, department_id)
VALUES
(1, 'anita@example.com', 'Anita Rao', 25, 55000.00, 1),
(2, 'vikram@example.com', 'Vikram Singh', 30, 48000.00, 2),
(3, 'meera@example.com', 'Meera Nair', 28, 65000.00, 3);

-- 2. This fails because the email is duplicated
-- INSERT INTO employee_details (employee_id, email, employee_name, age, salary, department_id)
-- VALUES (4, 'anita@example.com', 'Arun Kumar', 26, 40000.00, 1);

-- 3. This fails because employee_name cannot be NULL
-- INSERT INTO employee_details (employee_id, email, employee_name, age, salary, department_id)
-- VALUES (5, 'rahul@example.com', NULL, 24, 42000.00, 1);

-- 4. This fails because age must be at least 18
-- INSERT INTO employee_details (employee_id, email, employee_name, age, salary, department_id)
-- VALUES (6, 'child@example.com', 'Child Employee', 17, 15000.00, 1);

-- 5. Insert an employee without specifying salary
INSERT INTO employee_details (employee_id, email, employee_name, age, department_id)
VALUES (7, 'default@example.com', 'Default Salary Employee', 22, 1);

-- Verify the default salary
SELECT employee_id, employee_name, salary
FROM employee_details
WHERE employee_id = 7;

-- 6. This fails because department ID 1 has employees assigned to it
-- DELETE FROM departments WHERE department_id = 1;

-- Display current records
SELECT * FROM employee_details;
