create database FP32;
USE FP32;
CREATE TABLE vehicles (id INT, plate VARCHAR(10));
CREATE TABLE services (id INT, description VARCHAR(100));
CREATE TABLE service_records (vehicle_id INT, service_id INT, serviced_on DATE);

INSERT INTO vehicles VALUES (1, 'KA01AB1234'), (2, 'TN22CD5678');
INSERT INTO services VALUES (1, 'Oil Change'), (2, 'Brake Check');
INSERT INTO service_records VALUES (1, 1, '2025-06-01'), (2, 2, '2025-07-15');

-- Latest service per vehicle
SELECT v.plate, MAX(sr.serviced_on) AS last_service
FROM vehicles v
JOIN service_records sr ON v.id = sr.vehicle_id
GROUP BY v.plate;
