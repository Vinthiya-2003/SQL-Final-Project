create database FP49;
USE FP49;

-- 49. Payment Subscription Tracker
CREATE TABLE users (id INT, name VARCHAR(100));
CREATE TABLE subscriptions (id INT, user_id INT, plan_name VARCHAR(100), start_date DATE, renewal_cycle VARCHAR(20));

INSERT INTO users VALUES (1, 'Deepa');
INSERT INTO subscriptions VALUES (1, 1, 'Premium', '2025-08-01', 'monthly');

-- Subscriptions expired today
SELECT * FROM subscriptions
WHERE DATE_ADD(start_date, INTERVAL 1 MONTH) = CURRENT_DATE;

