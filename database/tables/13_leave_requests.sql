-- =====================================================================
-- 13_leave_requests.sql
-- Leave applications and their approval status.
-- Depends on: employees (02_employees.sql), users (01_users.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS leave_requests (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    leave_type text NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    days numeric(6,2) NOT NULL CHECK(days>0),
    reason text,
    status text NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','rejected','cancelled')),
    reviewed_by bigint REFERENCES users(id),
    created_at timestamptz NOT NULL DEFAULT now(),
    CHECK(end_date>=start_date)
);

CREATE INDEX IF NOT EXISTS leave_requests_employee_status_idx ON leave_requests(employee_id,status);
COMMIT;
