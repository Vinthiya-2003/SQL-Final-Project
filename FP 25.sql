create database FP25;
USE FP25;
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE wishlist (
    user_id INT,
    product_id INT,
    PRIMARY KEY (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO users VALUES (1, 'Ravi'), (2, 'Neha'), (3, 'Amit');
INSERT INTO products VALUES (1, 'Laptop'), (2, 'Phone'), (3, 'Tablet');

INSERT INTO wishlist VALUES
(1, 1), (1, 2), (2, 2), (3, 1), (3, 3);
-- Popular products by wishlist count
SELECT p.name, COUNT(*) AS wish_count
FROM wishlist w
JOIN products p ON w.product_id = p.id
GROUP BY p.name
ORDER BY wish_count DESC;

-- Wishlist items for user 'Ravi'
SELECT p.name
FROM wishlist w
JOIN users u ON w.user_id = u.id
JOIN products p ON w.product_id = p.id
WHERE u.name = 'Ravi';
