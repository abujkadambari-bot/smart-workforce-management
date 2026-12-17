-- =====================================================================
-- 02_employees.sql
-- Employee profile: code, name, department, branch, manager and joining date.
-- Depends on: branches (04_branches.sql), departments (03_departments.sql), users (01_users.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS employees (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id bigint NOT NULL UNIQUE REFERENCES users(id),
    employee_code text NOT NULL UNIQUE,
    first_name text NOT NULL,
    last_name text NOT NULL,
    phone text,
    department_id bigint REFERENCES departments(id),
    branch_id bigint REFERENCES branches(id),
    manager_id bigint REFERENCES employees(id),
    designation text,
    joining_date date NOT NULL,
    status text NOT NULL DEFAULT 'active' CHECK(status IN ('active','inactive','terminated'))
);

COMMIT;
