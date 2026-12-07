-- Task 16: Student Performance Analysis
-- Run these queries using the existing students table.

-- 1. Find the total number of students
SELECT COUNT(*) AS total_students
FROM students;

-- 2. Calculate the average marks
SELECT AVG(marks) AS average_marks
FROM students;

-- 3. Find the highest marks
SELECT MAX(marks) AS highest_marks
FROM students;

-- 4. Find the lowest marks
SELECT MIN(marks) AS lowest_marks
FROM students;

-- 5. Calculate the total marks of all students
SELECT SUM(marks) AS total_marks
FROM students;

-- 6. Count students department-wise
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

-- 7. Find the average marks department-wise
SELECT department, AVG(marks) AS average_marks
FROM students
GROUP BY department;
