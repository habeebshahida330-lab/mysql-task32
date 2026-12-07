-- Task 4: Hospital Management Database

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE IF NOT EXISTS patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    disease VARCHAR(100),
    doctor_name VARCHAR(100),
    admission_date DATE
);

INSERT INTO patients (patient_name, age, gender, disease, doctor_name, admission_date) VALUES
('Ramesh Kumar', 45, 'Male', 'Hypertension', 'Dr. Anil Sharma', '2026-11-02'),
('Sunita Devi', 34, 'Female', 'Migraine', 'Dr. Priya Nair', '2026-11-05'),
('Mohammed Ali', 62, 'Male', 'Diabetes', 'Dr. Rajesh Gupta', '2026-11-08'),
('Lakshmi Rao', 28, 'Female', 'Pneumonia', 'Dr. Kavita Menon', '2026-11-10'),
('Deepak Verma', 50, 'Male', 'Kidney Stone', 'Dr. Suresh Patel', '2026-11-12'),
('Anita Das', 39, 'Female', 'Thyroid Disorder', 'Dr. Meera Shah', '2026-11-15'),
('Vijay Singh', 70, 'Male', 'Arthritis', 'Dr. Arun Kapoor', '2026-11-18'),
('Fatima Khan', 25, 'Female', 'Appendicitis', 'Dr. Imran Ahmed', '2026-11-21'),
('Harish Bhat', 55, 'Male', 'Asthma', 'Dr. Neha Reddy', '2026-11-24'),
('Geeta Joshi', 42, 'Female', 'Gastritis', 'Dr. Vikram Iyer', '2026-11-28');

-- Display all patient details
SELECT * FROM patients;

-- Display only patient names and diseases
SELECT patient_name, disease FROM patients;
