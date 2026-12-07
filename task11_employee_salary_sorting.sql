-- Task 11: Employee Salary Sorting
-- Run these queries using the existing employees table.

-- 1. Employees in ascending order of salary
SELECT * FROM employees
ORDER BY salary ASC;

-- 2. Employees in descending order of salary
SELECT * FROM employees
ORDER BY salary DESC;

-- 3. Top 5 highest-paid employees
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 5;

-- 4. Employees alphabetically by name
SELECT * FROM employees
ORDER BY name ASC;

-- 5. Employees based on joining date, newest first
SELECT * FROM employees
ORDER BY join_date DESC;
