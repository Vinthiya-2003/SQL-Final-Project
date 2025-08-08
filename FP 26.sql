create database FP26;
USE FP26;

CREATE TABLE donors (id INT, name VARCHAR(50));
CREATE TABLE causes (id INT, title VARCHAR(100));
CREATE TABLE donations (id INT, donor_id INT, cause_id INT, amount DECIMAL(10,2), donated_at DATE);
INSERT INTO donors VALUES (1, 'Maya');
INSERT INTO causes VALUES (1, 'Flood Relief');
INSERT INTO donations VALUES (1, 1, 1, 1000.00, '2025-08-01');
SELECT c.title, SUM(d.amount) AS total_donated FROM donations d
JOIN causes c ON d.cause_id = c.id
GROUP BY c.title;
