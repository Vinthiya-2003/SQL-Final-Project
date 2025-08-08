create database FP42;
USE FP42;
-- 42. Vehicle Rental System
CREATE TABLE vehicles (id INT, type VARCHAR(50), plate_number VARCHAR(20));
CREATE TABLE customers (id INT, name VARCHAR(100));
CREATE TABLE rentals (vehicle_id INT, customer_id INT, start_date DATE, end_date DATE);

INSERT INTO vehicles VALUES (1, 'Car', 'TN01AB1234'), (2, 'Bike', 'TN02XY4321');
INSERT INTO customers VALUES (1, 'John'), (2, 'Sara');
INSERT INTO rentals VALUES (1, 1, '2025-08-01', '2025-08-05');

-- Vehicle availability on a date
SELECT * FROM vehicles v
WHERE NOT EXISTS (
  SELECT 1 FROM rentals r
  WHERE r.vehicle_id = v.id AND '2025-08-03' BETWEEN r.start_date AND r.end_date
);

-- Duration-based charge calculation
SELECT customer_id, DATEDIFF(end_date, start_date) * 500 AS charge FROM rentals;

