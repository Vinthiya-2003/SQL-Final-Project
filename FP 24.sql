create database FP24;
USE FP24;
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE attendance (
    student_id INT,
    course_id INT,
    date DATE,
    status VARCHAR(10),
    PRIMARY KEY (student_id, course_id, date),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
INSERT INTO students VALUES (1, 'Asha'), (2, 'Ravi');
INSERT INTO courses VALUES (1, 'Math'), (2, 'Science');

INSERT INTO attendance VALUES
(1, 1, '2025-08-01', 'Present'),
(1, 1, '2025-08-02', 'Absent'),
(2, 2, '2025-08-01', 'Present');
-- Attendance summary per student per course
SELECT s.name AS student, c.name AS course,
       SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS present_days
FROM attendance a
JOIN students s ON a.student_id = s.id
JOIN courses c ON a.course_id = c.id
GROUP BY s.name, c.name;

-- Absent records for Asha
SELECT a.date, c.name AS course, a.status
FROM attendance a
JOIN students s ON a.student_id = s.id
JOIN courses c ON a.course_id = c.id
WHERE s.name = 'Asha' AND a.status = 'Absent';
