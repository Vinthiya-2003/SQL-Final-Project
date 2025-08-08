CREATE database FP6;
USE FP6;
-- Employee Work Log SQL Project (All-in-One)

-- 1. Create Tables

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    dept VARCHAR(50)
);

CREATE TABLE projects (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE timesheets (
    id INT PRIMARY KEY,
    emp_id INT,
    project_id INT,
    hours DECIMAL(5,2),
    date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

-- 2. Insert Sample Data

INSERT INTO employees (id, name, dept) VALUES
(101, 'Alice', 'Engineering'),
(102, 'Bob', 'Marketing'),
(103, 'Charlie', 'HR');

INSERT INTO projects (id, name) VALUES
(201, 'Website Redesign'),
(202, 'Product Launch'),
(203, 'Recruitment Drive');

INSERT INTO timesheets (id, emp_id, project_id, hours, date) VALUES
(1, 101, 201, 5.0, '2025-08-01'),
(2, 101, 202, 3.5, '2025-08-02'),
(3, 102, 202, 4.0, '2025-08-01'),
(4, 103, 203, 6.0, '2025-08-01'),
(5, 101, 201, 4.0, '2025-08-07'),
(6, 102, 201, 2.5, '2025-08-05'),
(7, 103, 203, 3.5, '2025-08-06');

-- 3. Queries

-- a. Total hours by employee per project
SELECT e.name AS employee, p.name AS project, SUM(t.hours) AS total_hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
JOIN projects p ON t.project_id = p.id
GROUP BY e.name, p.name;

-- b. Total hours worked per employee this week
SELECT e.name, SUM(t.hours) AS weekly_hours
FROM timesheets t
JOIN employees e ON t.emp_id = e.id
WHERE t.date >= CURRENT_DATE - INTERVAL '7 days'
GROUP BY e.name;

-- c. Monthly hours logged per project
SELECT p.name AS project, EXTRACT(MONTH FROM t.date) AS month, SUM(t.hours) AS total_hours
FROM timesheets t
JOIN projects p ON t.project_id = p.id
GROUP BY p.name, month
ORDER BY month;

-- d. All logs for a specific employee (e.g., Alice / id 101)
SELECT t.date, p.name AS project, t.hours
FROM timesheets t
JOIN projects p ON t.project_id = p.id
WHERE t.emp_id = 101
ORDER BY t.date DESC;
