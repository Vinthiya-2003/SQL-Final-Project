create database FP43;
USE FP43;
-- 43. Product Return Management
CREATE TABLE orders (id INT, user_id INT, product_id INT);
CREATE TABLE returns (id INT, order_id INT, reason VARCHAR(100), status VARCHAR(20));

INSERT INTO orders VALUES (1, 1, 101), (2, 2, 102);
INSERT INTO returns VALUES (1, 1, 'Damaged', 'Pending');

-- Return status report
SELECT status, COUNT(*) FROM returns GROUP BY status;

-- Return details with product info
SELECT r.id, r.reason, r.status, o.product_id
FROM returns r JOIN orders o ON r.order_id = o.id;










