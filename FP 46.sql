create database FP46;
USE FP46;
-- 46. Multi-Tenant SaaS Database
CREATE TABLE tenants (id INT, name VARCHAR(100));
CREATE TABLE users (id INT, name VARCHAR(100), tenant_id INT);
CREATE TABLE data (id INT, tenant_id INT, content TEXT);

INSERT INTO tenants VALUES (1, 'TenantA');
INSERT INTO users VALUES (1, 'Arun', 1);
INSERT INTO data VALUES (1, 1, 'TenantA data');

-- Tenant isolation
SELECT * FROM data WHERE tenant_id = 1;