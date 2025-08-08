CREATE database FP10;
USE FP10;
-- Table: projects
CREATE TABLE projects (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Table: tasks
CREATE TABLE tasks (
    id INT PRIMARY KEY,
    project_id INT,
    name VARCHAR(100) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Pending', 'In Progress', 'Completed')),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

-- Table: task_assignments
CREATE TABLE task_assignments (
    task_id INT,
    user_id INT,
    PRIMARY KEY (task_id, user_id),
    FOREIGN KEY (task_id) REFERENCES tasks(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Query: List all tasks with project and assigned users
SELECT 
    t.id AS task_id, 
    t.name AS task_name, 
    t.status,
    p.name AS project_name,
    u.name AS assigned_user
FROM tasks t
JOIN projects p ON t.project_id = p.id
LEFT JOIN task_assignments ta ON t.id = ta.task_id
LEFT JOIN users u ON ta.user_id = u.id;

-- Query: Count of tasks by status per project
SELECT 
    p.name AS project_name,
    t.status,
    COUNT(*) AS task_count
FROM projects p
JOIN tasks t ON p.id = t.project_id
GROUP BY p.name, t.status;

-- Query: All tasks assigned to a user with project info
SELECT 
    t.id AS task_id,
    t.name AS task_name,
    t.status,
    p.name AS project_name
FROM task_assignments ta
JOIN tasks t ON ta.task_id = t.id
JOIN projects p ON t.project_id = p.id
WHERE ta.user_id = 1;
