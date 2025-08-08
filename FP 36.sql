create database FP36;
USE FP36;
CREATE TABLE users (id INT, name VARCHAR(50));
CREATE TABLE expenses (id INT, user_id INT, amount DECIMAL(10,2), description VARCHAR(100));

INSERT INTO users VALUES (1, 'Arun'), (2, 'Kavi');
INSERT INTO expenses VALUES (1, 1, 500.00, 'Dinner'), (2, 2, 300.00, 'Snacks');

-- Total spent per user
SELECT u.name, SUM(e.amount) AS total_spent
FROM users u
JOIN expenses e ON u.id = e.user_id
GROUP BY u.name;
