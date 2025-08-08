create database FP45;
USE FP45;
-- 45. Job Scheduling System
CREATE TABLE jobs (id INT, name VARCHAR(100), frequency VARCHAR(20));
CREATE TABLE job_logs (id INT, job_id INT, run_time DATETIME, status VARCHAR(20));

INSERT INTO jobs VALUES (1, 'Backup', 'daily');
INSERT INTO job_logs VALUES (1, 1, '2025-08-08 01:00:00', 'Success');

-- Last run time
SELECT job_id, MAX(run_time) AS last_run FROM job_logs GROUP BY job_id;

-- Status summary
SELECT job_id, status, COUNT(*) FROM job_logs GROUP BY job_id, status;