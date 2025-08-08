CREATE database FP2;
USE FP2;
-- Table Creation
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  stock INT DEFAULT 0
);

CREATE TABLE carts (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE cart_items (
  cart_id INT,
  product_id INT,
  quantity INT CHECK (quantity > 0),
  PRIMARY KEY (cart_id, product_id),
  FOREIGN KEY (cart_id) REFERENCES carts(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Sample Data
INSERT INTO users (name, email) VALUES 
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com');

INSERT INTO products (name, price, stock) VALUES 
('Laptop', 1000.00, 10),
('Mouse', 25.00, 100),
('Keyboard', 45.00, 50);

INSERT INTO carts (user_id) VALUES (1), (2);

INSERT INTO cart_items (cart_id, product_id, quantity) VALUES 
(1, 1, 1),  -- Alice: 1 Laptop
(1, 2, 2);  -- Alice: 2 Mice

-- Insert or update item in cart
INSERT INTO cart_items (cart_id, product_id, quantity)
VALUES (1, 3, 1)
ON DUPLICATE KEY UPDATE quantity = quantity + 1;

-- Remove item
DELETE FROM cart_items WHERE cart_id = 1 AND product_id = 2;

-- Update quantity
UPDATE cart_items SET quantity = 3
WHERE cart_id = 1 AND product_id = 1;

-- Get cart with product details
SELECT ci.quantity, p.name, p.price, (ci.quantity * p.price) AS subtotal
FROM cart_items ci
JOIN products p ON ci.product_id = p.id
WHERE ci.cart_id = 1;

-- Get total cart value
SELECT SUM(ci.quantity * p.price) AS total
FROM cart_items ci
JOIN products p ON ci.product_id = p.id
WHERE ci.cart_id = 1;
