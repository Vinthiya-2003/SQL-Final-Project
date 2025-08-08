create database FP48;
USE FP48;
-- 48. Inventory Expiry Tracker
CREATE TABLE products (id INT, name VARCHAR(100));
CREATE TABLE batches (id INT, product_id INT, quantity INT, expiry_date DATE);

INSERT INTO products VALUES (1, 'Milk');
INSERT INTO batches VALUES (1, 1, 10, '2025-08-05');

-- Expired items
SELECT * FROM batches WHERE expiry_date < CURRENT_DATE;
