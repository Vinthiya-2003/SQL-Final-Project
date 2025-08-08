create database FP21;
USE FP21;

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE posts (
    id INT PRIMARY KEY,
    user_id INT,
    title VARCHAR(200),
    content TEXT,
    published_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE comments (
    id INT PRIMARY KEY,
    post_id INT,
    user_id INT,
    comment_text TEXT,
    commented_at DATETIME,
    FOREIGN KEY (post_id) REFERENCES posts(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);
INSERT INTO users VALUES (1, 'Alice'), (2, 'Bob');

INSERT INTO posts VALUES 
(1, 1, 'SQL Basics', 'Intro to SQL...', '2025-08-01'),
(2, 2, 'Advanced Joins', 'Understanding JOINs...', '2025-08-02');

INSERT INTO comments VALUES 
(1, 1, 2, 'Great post!', '2025-08-03 10:00:00'),
(2, 2, 1, 'Thanks for sharing!', '2025-08-03 12:30:00');
-- 1. Get all comments with post titles and commenter names
SELECT p.title, u.name AS commenter, c.comment_text, c.commented_at
FROM comments c
JOIN posts p ON c.post_id = p.id
JOIN users u ON c.user_id = u.id;

-- 2. Filter posts by user
SELECT * FROM posts WHERE user_id = 1;

-- 3. Filter posts published after August 1, 2025
SELECT * FROM posts WHERE published_date > '2025-08-01';
