-- Task 14: Patient Record Management
-- Run these statements using the existing patients table.

-- 1. Update a patient's doctor name
-- Change 1 and 'Dr. Sharma' to the required patient ID and doctor name
UPDATE patients
SET doctor_name = 'Dr. Sharma'
WHERE patient_id = 1;

-- 2. Change the disease information of a patient
-- Change 1 and 'Hypertension' to the required patient ID and disease
UPDATE patients
SET disease = 'Hypertension'
WHERE patient_id = 1;

-- 3. Delete a discharged patient's record
-- Change 1 to the required discharged patient ID
DELETE FROM patients
WHERE patient_id = 1;

-- 4. Update the admission date of a patient
-- Change 1 and the date to the required patient ID and admission date
UPDATE patients
SET admission_date = '2024-06-15'
WHERE patient_id = 1;

-- 5. Display patients sorted by admission date
SELECT * FROM patients
ORDER BY admission_date ASC;
