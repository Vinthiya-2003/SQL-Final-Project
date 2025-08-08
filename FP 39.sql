create database FP39;
USE FP39;
CREATE TABLE users (id INT, username VARCHAR(50));
CREATE TABLE posts (id INT, user_id INT, content TEXT, posted_at DATE);
CREATE TABLE likes (user_id INT, post_id INT);

INSERT INTO users VALUES (1, 'user1'), (2, 'user2');
INSERT INTO posts VALUES (1, 1, 'Welcome to the forum!', '2025-08-01');
INSERT INTO likes VALUES (2, 1);

-- Likes per post
SELECT p.id, COUNT(l.user_id) AS like_count
FROM posts p
LEFT JOIN likes l ON p.id = l.post_id
GROUP BY p.id;
