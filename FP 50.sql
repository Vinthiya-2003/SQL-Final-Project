create database FP50;
USE FP50;
-- 50. Event Management System
CREATE TABLE events (id INT, title VARCHAR(100), max_capacity INT);
CREATE TABLE attendees (event_id INT, user_id INT, registered_at DATETIME);

INSERT INTO events VALUES (1, 'Tech Conference', 100);
INSERT INTO attendees VALUES (1, 101, '2025-08-07 10:00:00');

-- Attendee count
SELECT event_id, COUNT(*) AS attendee_count FROM attendees GROUP BY event_id;

-- Capacity alert
SELECT e.title, COUNT(a.user_id) AS registered, e.max_capacity
FROM events e
LEFT JOIN attendees a ON e.id = a.event_id
GROUP BY e.id
HAVING COUNT(a.user_id) >= e.max_capacity;
