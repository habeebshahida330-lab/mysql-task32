-- Task 13: Student Record Modification
-- Run these statements using the existing students table.

-- 1. Update marks of a student using student ID
-- Change 1 and 85 to the required student ID and marks
UPDATE students
SET marks = 85
WHERE student_id = 1;

-- 2. Change a student's department
-- Change 1 and 'CSE' to the required student ID and department
UPDATE students
SET department = 'CSE'
WHERE student_id = 1;

-- 3. Delete a student record using student ID
-- Change 1 to the required student ID
DELETE FROM students
WHERE student_id = 1;

-- 4. Update all students' marks by adding 5 bonus marks
UPDATE students
SET marks = marks + 5;

-- 5. Display students sorted by marks in descending order
SELECT * FROM students
ORDER BY marks DESC;
