create database FP28;
USE FP28;
CREATE TABLE courses (id INT, name VARCHAR(100));
CREATE TABLE lessons (id INT, course_id INT, title VARCHAR(100));
CREATE TABLE progress (student_id INT, lesson_id INT, completed_at DATE);
INSERT INTO courses VALUES (1, 'Python Basics');
INSERT INTO lessons VALUES (1, 1, 'Intro'), (2, 1, 'Loops');
INSERT INTO progress VALUES (101, 1, '2025-08-07');
SELECT p.student_id, c.name, 
  COUNT(p.lesson_id)*100.0 / COUNT(l.id) OVER(PARTITION BY c.id) AS completion_pct
FROM progress p
JOIN lessons l ON p.lesson_id = l.id
JOIN courses c ON l.course_id = c.id;
