create database FP47;
USE FP47;
-- 47. Complaint Management System
CREATE TABLE departments (id INT, name VARCHAR(100));
CREATE TABLE complaints (id INT, title VARCHAR(100), department_id INT, status VARCHAR(20));
CREATE TABLE responses (complaint_id INT, responder_id INT, message TEXT);

INSERT INTO departments VALUES (1, 'Water Supply');
INSERT INTO complaints VALUES (1, 'No water', 1, 'Open');

-- Complaints per department
SELECT d.name, COUNT(*) FROM complaints c JOIN departments d ON c.department_id = d.id GROUP BY d.name;