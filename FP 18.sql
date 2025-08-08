create database FP18;
USE FP18;
CREATE TABLE accounts (
    id INT PRIMARY KEY,
    user_id INT,
    balance DECIMAL(10,2)
);

CREATE TABLE transactions (
    id INT PRIMARY KEY,
    account_id INT,
    type VARCHAR(10), -- 'credit' or 'debit'
    amount DECIMAL(10,2),
    timestamp DATETIME,
    FOREIGN KEY (account_id) REFERENCES accounts(id)
);
INSERT INTO accounts VALUES
(1, 101, 10000.00),
(2, 102, 15000.00);

INSERT INTO transactions VALUES
(1, 1, 'debit', 1000.00, '2025-08-01 10:00:00'),
(2, 1, 'credit', 500.00, '2025-08-03 12:00:00'),
(3, 2, 'debit', 2000.00, '2025-08-04 09:00:00');
WITH txn_sum AS (
    SELECT account_id,
           SUM(CASE WHEN type = 'credit' THEN amount ELSE -amount END) AS net_change
    FROM transactions
    GROUP BY account_id
)
SELECT a.id AS account_id, a.user_id, (a.balance + t.net_change) AS current_balance
FROM accounts a
LEFT JOIN txn_sum t ON a.id = t.account_id;
