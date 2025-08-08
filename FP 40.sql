create database FP40;
USE FP40;
CREATE TABLE doctors (id INT, name VARCHAR(50));
CREATE TABLE patients (id INT, name VARCHAR(50));
CREATE TABLE appointments (id INT, doctor_id INT, patient_id INT, date DATE);

INSERT INTO doctors VALUES (1, 'Dr. Naveen');
INSERT INTO patients VALUES (1, 'Sita'), (2, 'Ravi');
INSERT INTO appointments VALUES (1, 1, 1, '2025-08-10'), (2, 1, 2, '2025-08-11');

-- Appointments per doctor
SELECT d.name, COUNT(*) AS appointment_count
FROM doctors d
JOIN appointments a ON d.id = a.doctor_id
GROUP BY d.name;
