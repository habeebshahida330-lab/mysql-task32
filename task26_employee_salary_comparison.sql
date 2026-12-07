-- Task 26: Employee Salary Comparison
-- Run these queries using the existing employees table.

-- 1. Display employees earning more than the average salary
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 2. Display the employee receiving the highest salary
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 3. Display employees earning the second-highest distinct salary
SELECT * FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (SELECT MAX(salary) FROM employees)
);

-- 4. Display employees earning the same salary as a particular employee
-- Change 1 to the required employee ID
SELECT e.*
FROM employees e
JOIN employees particular
  ON e.salary = particular.salary
WHERE particular.employee_id = 1;

-- 5. Display employees earning more than their department's average salary
SELECT e.*
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);
