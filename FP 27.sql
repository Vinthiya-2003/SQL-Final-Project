create database FP27;
USE FP27;
CREATE TABLE notifications (id INT, user_id INT, message TEXT, status VARCHAR(10), created_at DATETIME);
INSERT INTO notifications VALUES (1, 101, 'New update', 'unread', '2025-08-06 09:00:00');
SELECT user_id, COUNT(*) FROM notifications
WHERE status = 'unread'
GROUP BY user_id;

