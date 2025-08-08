create database FP29;
USE FP29;
CREATE TABLE jobs (id INT, title VARCHAR(100), company VARCHAR(100));
CREATE TABLE candidates (id INT, name VARCHAR(100));
CREATE TABLE applications (job_id INT, candidate_id INT, status VARCHAR(20), applied_at DATE);
INSERT INTO jobs VALUES (1, 'Developer', 'TCS');
INSERT INTO candidates VALUES (1, 'Nila');
INSERT INTO applications VALUES (1, 1, 'pending', '2025-08-04');
SELECT j.title, COUNT(*) FROM applications a
JOIN jobs j ON a.job_id = j.id
GROUP BY j.title;
