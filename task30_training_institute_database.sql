-- Task 30: Training Institute Database
CREATE DATABASE IF NOT EXISTS training_institute_db;
USE training_institute_db;

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    department_id INT,
    admission_date DATE
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    course_fee DECIMAL(10,2),
    duration_months INT
);

CREATE TABLE IF NOT EXISTS trainers (
    trainer_id INT PRIMARY KEY,
    trainer_name VARCHAR(100),
    specialization VARCHAR(100),
    salary DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    trainer_id INT,
    enrollment_date DATE,
    amount_paid DECIMAL(10,2),
    status VARCHAR(30),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

INSERT INTO students (student_id, student_name, email, phone, department_id, admission_date) VALUES
(1, 'Arun Kumar', 'arun@example.com', '9000000001', 1, '2024-01-10'),
(2, 'Priya Sharma', 'priya@example.com', '9000000002', 1, '2024-01-12'),
(3, 'Rahul Verma', 'rahul@example.com', '9000000003', 2, '2024-02-01'),
(4, 'Aisha Khan', 'aisha@example.com', '9000000004', 1, '2024-02-10'),
(5, 'Vikram Singh', 'vikram@example.com', '9000000005', 3, '2024-03-01'),
(6, 'Neha Gupta', 'neha@example.com', '9000000006', 2, '2024-03-15'),
(7, 'Karan Patel', 'karan@example.com', '9000000007', 1, '2024-04-01'),
(8, 'Meera Nair', 'meera@example.com', '9000000008', 3, '2024-04-10'),
(9, 'Sanjay Rao', 'sanjay@example.com', '9000000009', 2, '2024-05-01'),
(10, 'Divya Menon', 'divya@example.com', '9000000010', 1, '2024-05-10'),
(11, 'Amit Das', 'amit@example.com', '9000000011', 3, '2024-06-01');

INSERT INTO courses (course_id, course_name, course_fee, duration_months) VALUES
(1, 'Java Full Stack', 60000.00, 6),
(2, 'Python Data Science', 55000.00, 5),
(3, 'Web Development', 40000.00, 4),
(4, 'Cloud Computing', 65000.00, 6),
(5, 'Cyber Security', 70000.00, 7);

INSERT INTO trainers (trainer_id, trainer_name, specialization, salary) VALUES
(1, 'Dr. S. Sharma', 'Java and Web Development', 75000.00),
(2, 'Anita Rao', 'Data Science and Python', 80000.00),
(3, 'K. Patel', 'Cloud and Cyber Security', 85000.00);

INSERT INTO enrollments
(enrollment_id, student_id, course_id, trainer_id, enrollment_date, amount_paid, status) VALUES
(1, 1, 1, 1, '2024-01-15', 60000.00, 'Paid'),
(2, 2, 1, 1, '2024-01-20', 30000.00, 'Pending'),
(3, 3, 2, 2, '2024-02-05', 55000.00, 'Paid'),
(4, 4, 1, 1, '2024-02-15', 45000.00, 'Pending'),
(5, 5, 3, 1, '2024-03-05', 40000.00, 'Paid'),
(6, 6, 2, 2, '2024-03-20', 25000.00, 'Pending'),
(7, 7, 1, 1, '2024-04-05', 60000.00, 'Paid'),
(8, 8, 4, 3, '2024-04-15', 40000.00, 'Pending'),
(9, 9, 5, 3, '2024-05-05', 70000.00, 'Paid'),
(10, 10, 1, 1, '2024-05-15', 20000.00, 'Pending'),
(11, 1, 3, 1, '2024-06-01', 40000.00, 'Paid'),
(12, 2, 4, 3, '2024-06-10', 30000.00, 'Pending'),
(13, 3, 5, 3, '2024-06-15', 35000.00, 'Pending'),
(14, 5, 2, 2, '2024-07-01', 55000.00, 'Paid'),
(15, 8, 1, 1, '2024-07-10', 30000.00, 'Pending');

-- 1. All tables and records have been created above

-- 2. Display all students enrolled in Java Full Stack
SELECT DISTINCT s.student_id, s.student_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Java Full Stack';

-- 3. Display student names with their course and trainer names
SELECT s.student_name, c.course_name, t.trainer_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN trainers t ON e.trainer_id = t.trainer_id;

-- 4. Calculate the total fees collected
SELECT SUM(amount_paid) AS total_fees_collected
FROM enrollments;

-- 5. Display students with pending fees
SELECT DISTINCT s.student_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.status = 'Pending'
   OR e.amount_paid < (
       SELECT c.course_fee
       FROM courses c
       WHERE c.course_id = e.course_id
   );

-- 6. Find the number of students enrolled in each course
SELECT c.course_name, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 7. Find the trainer handling the maximum number of students
SELECT t.trainer_name, COUNT(DISTINCT e.student_id) AS student_count
FROM trainers t
JOIN enrollments e ON t.trainer_id = e.trainer_id
GROUP BY t.trainer_id, t.trainer_name
ORDER BY student_count DESC
LIMIT 1;

-- 8. Display courses having more than 3 students
SELECT c.course_name, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(DISTINCT e.student_id) > 3;

-- 9. Display students who have not enrolled in any course
SELECT s.student_id, s.student_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 10. Calculate the total pending fee for each student
SELECT s.student_name,
       SUM(GREATEST(c.course_fee - e.amount_paid, 0)) AS pending_fee
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.student_name;

-- 11. Display the course generating the highest revenue
SELECT c.course_name, SUM(e.amount_paid) AS revenue
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY revenue DESC
LIMIT 1;
