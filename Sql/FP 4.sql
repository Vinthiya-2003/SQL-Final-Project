CREATE database FP4;
USE FP4;
-- Tables
CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  stock INT DEFAULT 0
);

CREATE TABLE suppliers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE inventory_logs (
  id INT PRIMARY KEY AUTO_INCREMENT,
  product_id INT,
  supplier_id INT,
  action ENUM('IN', 'OUT') NOT NULL,
  qty INT CHECK (qty > 0),
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(id),
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

-- Trigger to auto-update stock
DELIMITER $$
CREATE TRIGGER trg_update_stock
AFTER INSERT ON inventory_logs
FOR EACH ROW
BEGIN
  IF NEW.action = 'IN' THEN
    UPDATE products SET stock = stock + NEW.qty WHERE id = NEW.product_id;
  ELSEIF NEW.action = 'OUT' THEN
    UPDATE products SET stock = stock - NEW.qty WHERE id = NEW.product_id;
  END IF;
END $$
DELIMITER ;

-- Sample Data
INSERT INTO products (name, stock) VALUES
('Monitor', 50), ('Keyboard', 20);

INSERT INTO suppliers (name) VALUES
('ABC Supplies'), ('XYZ Tech');

INSERT INTO inventory_logs (product_id, supplier_id, action, qty) VALUES
(1, 1, 'IN', 10),
(2, 2, 'OUT', 5);

-- Stock Status with Reorder Logic
SELECT p.id, p.name, p.stock,
  CASE 
    WHEN p.stock = 0 THEN 'OUT OF STOCK'
    WHEN p.stock < 10 THEN 'LOW STOCK – REORDER'
    ELSE 'STOCK OK'
  END AS stock_status
FROM products p;
