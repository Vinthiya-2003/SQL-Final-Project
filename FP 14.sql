create database FP14;
USE FP14;
-- Create Patients Table
CREATE TABLE patients (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE
);

-- Create Doctors Table
CREATE TABLE doctors (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100)
);

-- Create Visits Table
CREATE TABLE visits (
    id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    visit_time DATETIME,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(id),
    CONSTRAINT no_overlap UNIQUE (doctor_id, visit_time)
);

-- Insert sample patients
INSERT INTO patients VALUES 
(1, 'Alice', '1990-05-12'),
(2, 'Bob', '1985-11-23'),
(3, 'Charlie', '2000-07-01');

-- Insert sample doctors
INSERT INTO doctors VALUES 
(1, 'Dr. Smith', 'Cardiology'),
(2, 'Dr. Brown', 'Dermatology');

-- Insert sample visits
INSERT INTO visits VALUES 
(1, 1, 1, '2025-08-08 10:00:00'),
(2, 2, 1, '2025-08-08 11:00:00'),
(3, 3, 2, '2025-08-08 10:30:00');

-- 🧠 Query 1: List all visits with patient and doctor info
SELECT 
    v.id AS visit_id,
    p.name AS patient_name,
    d.name AS doctor_name,
    d.specialization,
    v.visit_time
FROM visits v
JOIN patients p ON v.patient_id = p.id
JOIN doctors d ON v.doctor_id = d.id;

-- 🧠 Query 2: Find all visits for Dr. Smith on '2025-08-08'
SELECT 
    p.name AS patient,
    v.visit_time
FROM visits v
JOIN patients p ON v.patient_id = p.id
WHERE v.doctor_id = 1 AND DATE(v.visit_time) = '2025-08-08';

-- 🧠 Query 3: Prevent overlapping visits (already enforced by UNIQUE constraint)
-- Will raise error if two visits exist with same doctor and time
