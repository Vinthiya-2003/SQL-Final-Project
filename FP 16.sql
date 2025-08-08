create database FP16;
USE FP16;
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE expenses (
    id INT PRIMARY KEY,
    user_id INT,
    category_id INT,
    amount DECIMAL(10,2),
    date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
-- Total expenses per category for a user
SELECT c.name AS category, SUM(e.amount) AS total
FROM expenses e
JOIN categories c ON e.category_id = c.id
WHERE e.user_id = 1
GROUP BY c.name;

-- Monthly expenses for a user
SELECT EXTRACT(YEAR FROM date) AS yr, EXTRACT(MONTH FROM date) AS mn, SUM(amount) AS total
FROM expenses
WHERE user_id = 1
GROUP BY yr, mn;

-- Filter expenses by amount range
SELECT * FROM expenses
WHERE user_id = 1 AND amount BETWEEN 100 AND 1000;
