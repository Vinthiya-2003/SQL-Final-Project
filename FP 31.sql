create database FP31;
USE FP31;
CREATE TABLE customers (id INT, name VARCHAR(50));
CREATE TABLE policies (id INT, type VARCHAR(50), premium DECIMAL(10,2));
CREATE TABLE customer_policies (customer_id INT, policy_id INT, start_date DATE);

INSERT INTO customers VALUES (1, 'Anil'), (2, 'Priya');
INSERT INTO policies VALUES (1, 'Health', 4500.00), (2, 'Life', 6000.00);
INSERT INTO customer_policies VALUES (1, 1, '2024-01-10'), (2, 2, '2024-03-05');

-- Total premium per customer
SELECT c.name, SUM(p.premium) AS total_premium
FROM customers c
JOIN customer_policies cp ON c.id = cp.customer_id
JOIN policies p ON cp.policy_id = p.id
GROUP BY c.name;
