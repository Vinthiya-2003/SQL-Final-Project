create database FP33;
USE FP33;
CREATE TABLE events (id INT, name VARCHAR(50), date DATE);
CREATE TABLE attendees (id INT, name VARCHAR(50));
CREATE TABLE event_attendance (event_id INT, attendee_id INT);

INSERT INTO events VALUES (1, 'Tech Conference', '2025-08-10');
INSERT INTO attendees VALUES (1, 'Sara'), (2, 'Nikhil');
INSERT INTO event_attendance VALUES (1, 1), (1, 2);

-- Count of attendees per event
SELECT e.name, COUNT(*) AS total_attendees
FROM events e
JOIN event_attendance ea ON e.id = ea.event_id
GROUP BY e.name;

