create database FP15;
USE FP15;
-- Table 1: Patients
CREATE TABLE patients (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE
);

-- Table 2: Medications
CREATE TABLE medications (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Table 3: Prescriptions
CREATE TABLE prescriptions (
    id INT PRIMARY KEY,
    patient_id INT,
    date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

-- Table 4: Prescription Details
CREATE TABLE prescription_details (
    prescription_id INT,
    medication_id INT,
    dosage VARCHAR(50),
    PRIMARY KEY (prescription_id, medication_id),
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(id),
    FOREIGN KEY (medication_id) REFERENCES medications(id)
);

-- Sample Data
INSERT INTO patients VALUES (1, 'Alice', '1990-03-15'), (2, 'Bob', '1985-07-20');
INSERT INTO medications VALUES (1, 'Paracetamol'), (2, 'Amoxicillin');
INSERT INTO prescriptions VALUES (1, 1, '2025-08-01'), (2, 2, '2025-08-02');
INSERT INTO prescription_details VALUES (1, 1, '500mg'), (1, 2, '250mg'), (2, 1, '650mg');

-- 🔍 Query 1: List all prescriptions with patient names and medication details
SELECT 
    p.name AS patient_name,
    pr.date AS prescription_date,
    m.name AS medication,
    pd.dosage
FROM prescriptions pr
JOIN patients p ON pr.patient_id = p.id
JOIN prescription_details pd ON pr.id = pd.prescription_id
JOIN medications m ON pd.medication_id = m.id;

-- 🔍 Query 2: Get all prescriptions for 'Alice' in August 2025
SELECT 
    m.name AS medication, 
    pd.dosage, 
    pr.date
FROM prescriptions pr
JOIN patients p ON pr.patient_id = p.id
JOIN prescription_details pd ON pr.id = pd.prescription_id
JOIN medications m ON pd.medication_id = m.id
WHERE p.name = 'Alice' AND pr.date BETWEEN '2025-08-01' AND '2025-08-31';
