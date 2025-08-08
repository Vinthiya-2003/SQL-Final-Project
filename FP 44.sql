create database FP44;
USE FP44;
-- 44. Course Feedback System
CREATE TABLE courses (id INT, title VARCHAR(100));
CREATE TABLE feedback (id INT, course_id INT, user_id INT, rating INT, comments TEXT);

INSERT INTO courses VALUES (1, 'Math'), (2, 'Science');
INSERT INTO feedback VALUES (1, 1, 101, 4, 'Good'), (2, 1, 102, 5, 'Excellent');

-- Average rating per course
SELECT c.title, AVG(f.rating) AS avg_rating
FROM feedback f JOIN courses c ON f.course_id = c.id
GROUP BY c.title;

