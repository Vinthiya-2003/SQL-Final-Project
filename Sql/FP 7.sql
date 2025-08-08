CREATE database FP7;
USE FP7;
-- Table: employees
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: leave_types
CREATE TABLE leave_types (
    id INT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL
);

-- Table: leave_requests
CREATE TABLE leave_requests (
    id INT PRIMARY KEY,
    emp_id INT,
    leave_type_id INT,
    from_date DATE,
    to_date DATE,
    status VARCHAR(20) CHECK (status IN ('Pending', 'Approved', 'Rejected')),
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(id),
    CHECK (from_date <= to_date)
);

SELECT emp_id, SUM(DATEDIFF(to_date, from_date) + 1) AS total_days
FROM leave_requests
WHERE status = 'Approved'
GROUP BY emp_id;

SELECT *
FROM leave_requests lr1
JOIN leave_requests lr2
  ON lr1.emp_id = lr2.emp_id
 AND lr1.id <> lr2.id
 AND lr1.status = 'Approved'
 AND lr2.status = 'Approved'
 AND lr1.from_date <= lr2.to_date
 AND lr2.from_date <= lr1.to_date;
