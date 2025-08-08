create database FP11;
USE FP11;
-- 1. Employee Leave Management System

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE leave_types (
    id INT PRIMARY KEY,
    type_name VARCHAR(50)
);

CREATE TABLE leave_requests (
    id INT PRIMARY KEY,
    emp_id INT,
    leave_type_id INT,
    from_date DATE,
    to_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (emp_id) REFERENCES employees(id),
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(id)
);

INSERT INTO employees VALUES (1, 'Alice'), (2, 'Bob');
INSERT INTO leave_types VALUES (1, 'Sick Leave'), (2, 'Casual Leave');
INSERT INTO leave_requests VALUES (1, 1, 1, '2025-08-10', '2025-08-12', 'Approved');


-- 2. CRM Lead & Deal Tracker

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE leads (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    source VARCHAR(50)
);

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

INSERT INTO users VALUES (1, 'SalesRep1'), (2, 'SalesRep2');
INSERT INTO leads VALUES (1, 'Lead A', 'Website'), (2, 'Lead B', 'Referral');
INSERT INTO deals VALUES (1, 1, 1, 'Negotiation', 15000, '2025-08-01');


-- 3. Appointment Booking System

CREATE TABLE services (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE appointments (
    id INT PRIMARY KEY,
    user_id INT,
    service_id INT,
    appointment_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (service_id) REFERENCES services(id)
);

INSERT INTO services VALUES (1, 'Haircut'), (2, 'Massage');
INSERT INTO appointments VALUES (1, 1, 1, '2025-08-10 10:00:00');


-- 4. Project Task Assignment System

CREATE TABLE projects (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE tasks (
    id INT PRIMARY KEY,
    project_id INT,
    name VARCHAR(100),
    status VARCHAR(20),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

CREATE TABLE task_assignments (
    task_id INT,
    user_id INT,
    PRIMARY KEY (task_id, user_id),
    FOREIGN KEY (task_id) REFERENCES tasks(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO projects VALUES (1, 'Project Alpha'), (2, 'Project Beta');
INSERT INTO tasks VALUES (1, 1, 'Design UI', 'In Progress');
INSERT INTO task_assignments VALUES (1, 1);


-- 5. Course Enrollment System

CREATE TABLE courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(100)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE enrollments (
    course_id INT,
    student_id INT,
    enroll_date DATE,
    PRIMARY KEY (course_id, student_id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (student_id) REFERENCES students(id)
);

INSERT INTO courses VALUES (1, 'Python Basics', 'Dr. Smith');
INSERT INTO students VALUES (1, 'John Doe', 'john@example.com');
INSERT INTO enrollments VALUES (1, 1, '2025-08-05');
