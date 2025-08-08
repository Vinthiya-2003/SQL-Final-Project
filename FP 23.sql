create database FP23;
USE FP23;

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE conversations (
    id INT PRIMARY KEY
);

CREATE TABLE messages (
    id INT PRIMARY KEY,
    conversation_id INT,
    sender_id INT,
    message_text TEXT,
    sent_at DATETIME,
    FOREIGN KEY (conversation_id) REFERENCES conversations(id),
    FOREIGN KEY (sender_id) REFERENCES users(id)
);
INSERT INTO users VALUES (1, 'Alice'), (2, 'Bob'), (3, 'Charlie');

INSERT INTO conversations VALUES (1), (2);

INSERT INTO messages VALUES
(1, 1, 1, 'Hi Bob', '2025-08-01 10:00:00'),
(2, 1, 2, 'Hey Alice!', '2025-08-01 10:01:00'),
(3, 2, 3, 'Hello', '2025-08-02 11:00:00');
-- Latest message in each conversation
SELECT conversation_id, MAX(sent_at) AS latest_time
FROM messages
GROUP BY conversation_id;

-- Full message thread for conversation 1
SELECT u.name AS sender, m.message_text, m.sent_at
FROM messages m
JOIN users u ON m.sender_id = u.id
WHERE m.conversation_id = 1
ORDER BY m.sent_at;
