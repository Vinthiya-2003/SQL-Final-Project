create database FP22;
USE FP22;

CREATE TABLE polls (
    id INT PRIMARY KEY,
    question VARCHAR(255)
);

CREATE TABLE options (
    id INT PRIMARY KEY,
    poll_id INT,
    option_text VARCHAR(100),
    FOREIGN KEY (poll_id) REFERENCES polls(id)
);

CREATE TABLE votes (
    user_id INT,
    option_id INT,
    voted_at DATETIME,
    PRIMARY KEY (user_id, option_id),
    FOREIGN KEY (option_id) REFERENCES options(id)
);
INSERT INTO polls VALUES (1, 'Your favorite language?');

INSERT INTO options VALUES 
(1, 1, 'Python'), 
(2, 1, 'Java'), 
(3, 1, 'C++');

INSERT INTO votes VALUES 
(1, 1, '2025-08-08 09:00:00'),
(2, 2, '2025-08-08 09:15:00'),
(3, 1, '2025-08-08 10:00:00');
-- 1. Count votes per option
SELECT o.option_text, COUNT(v.user_id) AS total_votes
FROM options o
LEFT JOIN votes v ON o.id = v.option_id
WHERE o.poll_id = 1
GROUP BY o.id, o.option_text;

-- 