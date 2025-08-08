create database FP17;
USE FP17;
CREATE TABLE clients (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE invoices (
    id INT PRIMARY KEY,
    client_id INT,
    date DATE,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

CREATE TABLE invoice_items (
    invoice_id INT,
    description VARCHAR(255),
    quantity INT,
    rate DECIMAL(10,2),
    FOREIGN KEY (invoice_id) REFERENCES invoices(id)
);
-- Total for each invoice
SELECT i.id AS invoice_id, c.name AS client, SUM(ii.quantity * ii.rate) AS total
FROM invoices i
JOIN clients c ON i.client_id = c.id
JOIN invoice_items ii ON i.id = ii.invoice_id
GROUP BY i.id, c.name;

-- Line items of a particular invoice
SELECT description, quantity, rate, quantity * rate AS subtotal
FROM invoice_items
WHERE invoice_id = 101;
