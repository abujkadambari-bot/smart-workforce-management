-- =====================================================================
-- 14_leave_balances.sql
-- Leave allocated and used, per employee, leave type and year.
-- Depends on: employees (02_employees.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS leave_balances (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    leave_type text NOT NULL,
    year integer NOT NULL,
    allocated_days numeric(6,2) NOT NULL CHECK(allocated_days>=0),
    used_days numeric(6,2) NOT NULL DEFAULT 0 CHECK(used_days>=0),
    UNIQUE(employee_id,leave_type,year),
    CHECK(used_days<=allocated_days)
);

COMMIT;
