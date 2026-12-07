-- Task 9: Hospital Patient Search
-- Run these queries using the existing patients table.

-- 1. Patients above 50 years of age
SELECT * FROM patients
WHERE age > 50;

-- 2. All female patients
SELECT * FROM patients
WHERE gender = 'Female';

-- 3. Patients suffering from Diabetes
SELECT * FROM patients
WHERE disease = 'Diabetes';

-- 4. Patients admitted between two given dates
-- Change the dates as required
SELECT * FROM patients
WHERE admission_date BETWEEN '2024-01-01' AND '2024-12-31';

-- 5. Patients whose doctor name starts with 'Dr. S'
SELECT * FROM patients
WHERE doctor_name LIKE 'Dr. S%';
