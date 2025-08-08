create database FP20;
USE FP20;
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE salaries (
    emp_id INT,
    month VARCHAR(7), -- 'YYYY-MM'
    base DECIMAL(10,2),
    bonus DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);

CREATE TABLE deductions (
    emp_id INT,
    month VARCHAR(7),
    reason VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employees(id)
);
INSERT INTO employees VALUES
(1, 'Alice'),
(2, 'Bob');

INSERT INTO salaries VALUES
(1, '2025-08', 50000.00, 5000.00),
(2, '2025-08', 45000.00, 3000.00);

INSERT INTO deductions VALUES
(1, '2025-08', 'Tax', 8000.00),
(2, '2025-08', 'Leave Deduction', 2000.00);
SELECT s.emp_id, e.name, s.month,
       s.base + s.bonus AS gross_salary,
       COALESCE(SUM(d.amount), 0) AS total_deductions,
       (s.base + s.bonus) - COALESCE(SUM(d.amount), 0) AS net_salary
FROM salaries s
JOIN employees e ON s.emp_id = e.id
LEFT JOIN deductions d ON s.emp_id = d.emp_id AND s.month = d.month
GROUP BY s.emp_id, e.name, s.month, s.base, s.bonus;
