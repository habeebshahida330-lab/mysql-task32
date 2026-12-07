-- Task 27: Student Ranking Analysis
-- Run these queries using the existing students table.

-- 1. Display the student with the highest marks
SELECT * FROM students
WHERE marks = (SELECT MAX(marks) FROM students);

-- 2. Display students scoring above average marks
SELECT * FROM students
WHERE marks > (SELECT AVG(marks) FROM students);

-- 3. Find the second-highest distinct marks
SELECT MAX(marks) AS second_highest_marks
FROM students
WHERE marks < (SELECT MAX(marks) FROM students);

-- 4. Display students having marks equal to the highest marks in their department
SELECT s.*
FROM students s
WHERE s.marks = (
    SELECT MAX(s2.marks)
    FROM students s2
    WHERE s2.department = s.department
);

-- 5. Display departments having an average score above the overall student average
SELECT department, AVG(marks) AS department_average
FROM students
GROUP BY department
HAVING AVG(marks) > (SELECT AVG(marks) FROM students);
