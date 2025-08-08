create database FP30;
USE FP30;
CREATE TABLE rooms (id INT, number VARCHAR(10), type VARCHAR(20));
CREATE TABLE guests (id INT, name VARCHAR(50));
CREATE TABLE bookings (id INT, room_id INT, guest_id INT, from_date DATE, to_date DATE);
INSERT INTO rooms VALUES (1, '101', 'Deluxe');
INSERT INTO guests VALUES (1, 'Kavi');
INSERT INTO bookings VALUES (1, 1, 1, '2025-08-10', '2025-08-12');
SELECT * FROM rooms WHERE id NOT IN (
  SELECT room_id FROM bookings
  WHERE '2025-08-11' BETWEEN from_date AND to_date
);
