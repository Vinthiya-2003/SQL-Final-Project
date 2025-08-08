CREATE database FP5;
USE FP5;
-- Tables
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE reviews (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  product_id INT,
  rating INT CHECK (rating BETWEEN 1 AND 5),
  review TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (product_id) REFERENCES products(id),
  UNIQUE (user_id, product_id) -- Prevent duplicate reviews by same user-product
);

-- Sample Data
INSERT INTO users (name) VALUES
('Alice'), ('Bob');

INSERT INTO products (name) VALUES
('Laptop'), ('Phone');

INSERT INTO reviews (user_id, product_id, rating, review) VALUES
(1, 1, 5, 'Excellent laptop'),
(2, 1, 4, 'Good value'),
(1, 2, 3, 'Average phone');

-- 1. Average Rating per Product
SELECT p.id, p.name, ROUND(AVG(r.rating), 2) AS avg_rating
FROM products p
JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name;

-- 2. Top Rated Products (avg rating ≥ 4)
SELECT p.id, p.name, ROUND(AVG(r.rating), 2) AS avg_rating
FROM products p
JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name
HAVING AVG(r.rating) >= 4
ORDER BY avg_rating DESC;
