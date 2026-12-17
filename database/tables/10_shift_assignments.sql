-- =====================================================================
-- 10_shift_assignments.sql
-- Which shift an employee works on which date.
-- Depends on: employees (02_employees.sql), shifts (09_shifts.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS shift_assignments (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    shift_id bigint NOT NULL REFERENCES shifts(id),
    work_date date NOT NULL,
    UNIQUE(employee_id,work_date)
);

COMMIT;
