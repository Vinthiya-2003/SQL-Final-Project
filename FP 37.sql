create database FP37;
USE FP37;

CREATE TABLE authors (id INT, name VARCHAR(50));
CREATE TABLE articles (id INT, author_id INT, title VARCHAR(100), published_at DATE);

INSERT INTO authors VALUES (1, 'Sona'), (2, 'Deepak');
INSERT INTO articles VALUES (1, 1, 'AI in 2025', '2025-07-01'), (2, 2, 'Web Dev Trends', '2025-06-20');

-- Articles per author
SELECT a.name, COUNT(*) AS total_articles
FROM authors a
JOIN articles ar ON a.id = ar.author_id
GROUP BY a.name;
