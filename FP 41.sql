create database FP41;
USE FP41;
-- 41. Restaurant Reservation System
CREATE TABLE tables (id INT, table_number INT, capacity INT);
CREATE TABLE guests (id INT, name VARCHAR(100));
CREATE TABLE reservations (id INT, guest_id INT, table_id INT, date DATE, time_slot VARCHAR(20));

INSERT INTO tables VALUES (1, 101, 4), (2, 102, 2);
INSERT INTO guests VALUES (1, 'Ram'), (2, 'Priya');
INSERT INTO reservations VALUES (1, 1, 1, '2025-08-10', '18:00'), (2, 2, 2, '2025-08-10', '19:00');

-- Daily Summary
SELECT date, COUNT(*) AS total_reservations FROM reservations GROUP BY date;

-- Overlap detection
SELECT * FROM reservations r1
JOIN reservations r2 ON r1.table_id = r2.table_id AND r1.time_slot = r2.time_slot AND r1.date = r2.date AND r1.id != r2.id;

