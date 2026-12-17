-- =====================================================================
-- 07_late_allowances.sql
-- Approved late-arrival allowance for a specific employee and day.
-- Depends on: employees (02_employees.sql), users (01_users.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS late_allowances (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    work_date date NOT NULL,
    allowed_minutes integer NOT NULL CHECK(allowed_minutes>0),
    reason text,
    approved_by bigint REFERENCES users(id),
    UNIQUE(employee_id,work_date)
);

COMMIT;
