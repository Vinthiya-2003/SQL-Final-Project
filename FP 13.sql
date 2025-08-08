create database FP13;
USE FP13;
-- Books Table
CREATE TABLE books (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100)
);

INSERT INTO books VALUES
(1, 'The Alchemist', 'Paulo Coelho'),
(2, '1984', 'George Orwell'),
(3, 'The Hobbit', 'J.R.R. Tolkien');

-- Members Table
CREATE TABLE members (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO members VALUES
(101, 'Alice'),
(102, 'Bob'),
(103, 'Charlie');

-- Borrows Table
CREATE TABLE borrows (
    id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES members(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

INSERT INTO borrows VALUES
(1001, 101, 1, '2025-07-01', '2025-07-10'),
(1002, 102, 2, '2025-07-05', '2025-07-20'),
(1003, 103, 3, '2025-07-10', NULL); -- Not yet returned
-- Fine calculation assuming 14-day limit and ₹10 per day fine
SELECT 
    b.id AS borrow_id,
    m.name AS member,
    bk.title AS book,
    borrow_date,
    return_date,
    CASE 
        WHEN return_date IS NULL THEN 
            GREATEST(DATEDIFF(CURDATE(), borrow_date) - 14, 0) * 10
        ELSE 
            GREATEST(DATEDIFF(return_date, borrow_date) - 14, 0) * 10
    END AS fine
FROM borrows b
JOIN members m ON b.member_id = m.id
JOIN books bk ON b.book_id = bk.id;
