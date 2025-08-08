create database FP12;
USE FP12;
-- Exams Table
CREATE TABLE exams (
    id INT PRIMARY KEY,
    course_id VARCHAR(20),
    date DATE
);

INSERT INTO exams VALUES
(1, 'CSE101', '2025-08-01'),
(2, 'MAT202', '2025-08-05');

-- Questions Table
CREATE TABLE questions (
    id INT PRIMARY KEY,
    exam_id INT,
    text VARCHAR(255),
    correct_option CHAR(1),
    FOREIGN KEY (exam_id) REFERENCES exams(id)
);

INSERT INTO questions VALUES
(101, 1, 'What is 2 + 2?', 'B'),
(102, 1, 'What is the capital of India?', 'A'),
(103, 2, 'What is 5 * 6?', 'C'),
(104, 2, 'What is square root of 16?', 'D');

-- Student Answers Table
CREATE TABLE student_answers (
    student_id INT,
    question_id INT,
    selected_option CHAR(1),
    PRIMARY KEY (student_id, question_id),
    FOREIGN KEY (question_id) REFERENCES questions(id)
);

INSERT INTO student_answers VALUES
(201, 101, 'B'),
(201, 102, 'A'),
(202, 101, 'C'),
(202, 102, 'A'),
(203, 103, 'C'),
(203, 104, 'B');
