CREATE database FP8;
USE FP8;
-- Table: users
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: leads
CREATE TABLE leads (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    source VARCHAR(50)
);

-- Table: deals
CREATE TABLE deals (
    id INT PRIMARY KEY,
    lead_id INT,
    user_id INT,
    stage VARCHAR(50),
    amount DECIMAL(10,2),
    created_at DATE,
    FOREIGN KEY (lead_id) REFERENCES leads(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Query: Latest deal stage per lead using CTE
WITH ranked_deals AS (
    SELECT *, 
           ROW_NUMBER() OVER (PARTITION BY lead_id ORDER BY created_at DESC) AS rn
    FROM deals
)
SELECT lead_id, stage, amount, created_at
FROM ranked_deals
WHERE rn = 1;

-- Query: Total deal amount by user and stage
SELECT user_id, stage, SUM(amount) AS total_amount
FROM deals
GROUP BY user_id, stage;

-- Query: Deals in a particular stage after a certain date
SELECT *
FROM deals
WHERE stage = 'Negotiation' AND created_at >= '2025-01-01';
