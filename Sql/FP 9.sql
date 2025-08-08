CREATE database FP9;
USE FP9;
-- Table: users
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: services
CREATE TABLE services (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: appointments
CREATE TABLE appointments (
    id INT PRIMARY KEY,
    user_id INT,
    service_id INT,
    appointment_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (service_id) REFERENCES services(id)
);

-- Query: Check for time clash (appointments within same 1-hour slot for same user)
SELECT *
FROM appointments a1
JOIN appointments a2
  ON a1.user_id = a2.user_id
 AND a1.id <> a2.id
 AND ABS(TIMESTAMPDIFF(MINUTE, a1.appointment_time, a2.appointment_time)) < 60;

-- Query: Appointments for a specific date and service
SELECT a.id, u.name AS user_name, s.name AS service_name, a.appointment_time
FROM appointments a
JOIN users u ON a.user_id = u.id
JOIN services s ON a.service_id = s.id
WHERE DATE(a.appointment_time) = '2025-08-10' AND s.name = 'Dental Cleaning';

-- Query: Upcoming appointments for a user
SELECT a.id, s.name AS service, a.appointment_time
FROM appointments a
JOIN services s ON a.service_id = s.id
WHERE a.user_id = 1 AND a.appointment_time > NOW()
ORDER BY a.appointment_time;
