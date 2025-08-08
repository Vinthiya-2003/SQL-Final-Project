create database FP35;
USE FP35;
CREATE TABLE students (id INT, name VARCHAR(50), gpa DECIMAL(3,2));
CREATE TABLE scholarships (id INT, title VARCHAR(50), min_gpa DECIMAL(3,2));

INSERT INTO students VALUES (1, 'Meena', 3.8), (2, 'Raj', 3.2);
INSERT INTO scholarships VALUES (1, 'Merit', 3.5), (2, 'Need-based', 3.0);

-- Eligible students per scholarship
SELECT s.name, sch.title
FROM students s, scholarships sch
WHERE s.gpa >= sch.min_gpa;
