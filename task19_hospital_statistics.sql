-- Task 19: Hospital Statistics
-- Run these queries using the existing patients table.

-- 1. Count total patients
SELECT COUNT(*) AS total_patients
FROM patients;

-- 2. Find the average patient age
SELECT AVG(age) AS average_age
FROM patients;

-- 3. Find the oldest patient
SELECT * FROM patients
ORDER BY age DESC
LIMIT 1;

-- 4. Find the youngest patient
SELECT * FROM patients
ORDER BY age ASC
LIMIT 1;

-- 5. Count patients disease-wise
SELECT disease, COUNT(*) AS patient_count
FROM patients
GROUP BY disease;

-- 6. Count patients doctor-wise
SELECT doctor_name, COUNT(*) AS patient_count
FROM patients
GROUP BY doctor_name;

-- 7. Display doctors treating more than 2 patients
SELECT doctor_name, COUNT(*) AS patient_count
FROM patients
GROUP BY doctor_name
HAVING COUNT(*) > 2;
