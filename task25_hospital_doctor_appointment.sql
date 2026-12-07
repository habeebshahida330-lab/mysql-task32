-- Task 25: Hospital Doctor and Appointment Management
CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS appointments (
    appointment_id INT PRIMARY KEY,
    doctor_id INT,
    patient_name VARCHAR(100),
    appointment_date DATE,
    consultation_fee DECIMAL(10,2),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Optional sample data
INSERT INTO doctors (doctor_id, doctor_name, specialization) VALUES
(1, 'Dr. S. Sharma', 'Cardiology'),
(2, 'Dr. Anita Rao', 'Neurology'),
(3, 'Dr. K. Patel', 'Dermatology');

INSERT INTO appointments (appointment_id, doctor_id, patient_name, appointment_date, consultation_fee) VALUES
(101, 1, 'Rahul Kumar', '2024-06-10', 1200.00),
(102, 1, 'Priya Singh', '2024-06-12', 1500.00),
(103, 2, 'Neha Gupta', '2024-06-15', 1800.00);

-- 1. Display doctor names with appointment details
SELECT d.doctor_name, d.specialization, a.appointment_id,
       a.patient_name, a.appointment_date, a.consultation_fee
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id;

-- 2. Display appointments for a particular doctor
-- Change 1 to the required doctor ID
SELECT d.doctor_name, a.appointment_id, a.patient_name,
       a.appointment_date, a.consultation_fee
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE d.doctor_id = 1;

-- 3. Count appointments for each doctor
SELECT d.doctor_name, COUNT(a.appointment_id) AS appointment_count
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;

-- 4. Calculate total consultation fees collected by each doctor
SELECT d.doctor_name,
       COALESCE(SUM(a.consultation_fee), 0) AS total_consultation_fees
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;

-- 5. Display doctors who have no appointments
SELECT d.doctor_id, d.doctor_name
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;
