-- Task 17: Employee Salary Analysis
-- Run these queries using the existing employees table.

-- 1. Find the total salary paid to employees
SELECT SUM(salary) AS total_salary
FROM employees;

-- 2. Calculate the average salary
SELECT AVG(salary) AS average_salary
FROM employees;

-- 3. Find the highest salary
SELECT MAX(salary) AS highest_salary
FROM employees;

-- 4. Find the lowest salary
SELECT MIN(salary) AS lowest_salary
FROM employees;

-- 5. Count employees in each department
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;

-- 6. Calculate department-wise average salary
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- 7. Display departments where average salary is greater than ₹40,000
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 40000;
