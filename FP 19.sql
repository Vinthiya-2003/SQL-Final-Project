create database FP19;
USE FP19;
CREATE TABLE loans (
    id INT PRIMARY KEY,
    user_id INT,
    principal DECIMAL(10,2),
    interest_rate DECIMAL(5,2) -- in %
);

CREATE TABLE payments (
    loan_id INT,
    amount DECIMAL(10,2),
    paid_on DATE,
    FOREIGN KEY (loan_id) REFERENCES loans(id)
);
INSERT INTO loans VALUES
(1, 201, 100000.00, 7.5),
(2, 202, 50000.00, 8.0);

INSERT INTO payments VALUES
(1, 5000.00, '2025-08-01'),
(1, 7000.00, '2025-09-01'),
(2, 3000.00, '2025-08-05');
SELECT l.id AS loan_id, l.user_id, 
       l.principal + (l.principal * l.interest_rate / 100) AS total_due,
       COALESCE(SUM(p.amount), 0) AS total_paid,
       (l.principal + (l.principal * l.interest_rate / 100)) - COALESCE(SUM(p.amount), 0) AS balance
FROM loans l
LEFT JOIN payments p ON l.id = p.loan_id
GROUP BY l.id, l.user_id, l.principal, l.interest_rate;
