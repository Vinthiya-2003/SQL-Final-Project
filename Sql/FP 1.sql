create database Final_Project_1;
use Final_Project_1;
-- Table Creation
CREATE TABLE categories (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE brands (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) NOT NULL,
  stock INT DEFAULT 0,
  image_url VARCHAR(255),
  category_id INT,
  brand_id INT,
  FOREIGN KEY (category_id) REFERENCES categories(id),
  FOREIGN KEY (brand_id) REFERENCES brands(id)
);

-- Indexing
CREATE INDEX idx_price ON products(price);
CREATE INDEX idx_category ON products(category_id);
CREATE INDEX idx_brand ON products(brand_id);

-- Sample Data
INSERT INTO categories (name) VALUES 
('Electronics'), ('Apparel'), ('Home'), ('Books');

INSERT INTO brands (name) VALUES 
('Apple'), ('Nike'), ('Samsung'), ('Sony');

INSERT INTO products (name, description, price, stock, image_url, category_id, brand_id) VALUES
('iPhone 14', 'Latest Apple smartphone', 999.99, 10, 'iphone14.jpg', 1, 1),
('Galaxy S22', 'Samsung flagship', 899.99, 15, 'galaxys22.jpg', 1, 3),
('Nike Shoes', 'Running shoes', 129.99, 25, 'nike-shoes.jpg', 2, 2),
('Sony Headphones', 'Noise-cancelling', 199.99, 8, 'sony-hp.jpg', 1, 4);

-- Queries
-- 1. Products in 'Electronics' category
SELECT p.name, p.price, c.name AS category
FROM products p JOIN categories c ON p.category_id = c.id
WHERE c.name = 'Electronics';

-- 2. Products by brand 'Apple'
SELECT p.name, p.price, b.name AS brand
FROM products p JOIN brands b ON p.brand_id = b.id
WHERE b.name = 'Apple';

-- 3. Products between price 100 and 500
SELECT name, price FROM products
WHERE price BETWEEN 100 AND 500;

-- 4. Product name with category and brand
SELECT p.name, c.name AS category, b.name AS brand
FROM products p
JOIN categories c ON p.category_id = c.id
JOIN brands b ON p.brand_id = b.id;
