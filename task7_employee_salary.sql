-- Task 7: Employee Salary Filtering
-- Run these queries using the existing employees table.

-- 1. Employees earning more than ₹40,000
SELECT * FROM employees
WHERE salary > 40000;

-- 2. Employees working in the IT department
SELECT * FROM employees
WHERE department = 'IT';

-- 3. Employees whose salary is between ₹30,000 and ₹60,000
SELECT * FROM employees
WHERE salary BETWEEN 30000 AND 60000;

-- 4. Employees belonging to HR or Finance
SELECT * FROM employees
WHERE department IN ('HR', 'Finance');

-- 5. Employees who joined after 2024-01-01
SELECT * FROM employees
WHERE join_date > '2024-01-01';
