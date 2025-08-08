
create database FP34;
USE FP34;
CREATE TABLE products (id INT, name VARCHAR(50), quantity INT, reorder_level INT);

INSERT INTO products VALUES (1, 'Mouse', 10, 20), (2, 'Keyboard', 30, 25);

-- Products needing reorder
SELECT name FROM products WHERE quantity < reorder_level;
