-- Task 6: Student Marks Analysis
-- Run these queries using the existing students table.

-- 1. Students who scored more than 80 marks
SELECT * FROM students
WHERE marks > 80;

-- 2. Students whose age is between 18 and 22
SELECT * FROM students
WHERE age BETWEEN 18 AND 22;

-- 3. Students belonging to the CSE department
SELECT * FROM students
WHERE department = 'CSE';

-- 4. Students who scored between 60 and 90 marks
SELECT * FROM students
WHERE marks BETWEEN 60 AND 90;

-- 5. Students whose names start with 'A'
SELECT * FROM students
WHERE name LIKE 'A%';
