-- =====================================================================
-- 06_attendance.sql
-- One row per employee per day: check-in, check-out and status.
-- Depends on: employees (02_employees.sql), shift_assignments (10_shift_assignments.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS attendance (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    shift_assignment_id bigint REFERENCES shift_assignments(id),
    work_date date NOT NULL,
    check_in timestamptz,
    check_out timestamptz,
    status text NOT NULL DEFAULT 'present' CHECK(status IN ('present','absent','late','half_day','on_leave','holiday')),
    UNIQUE(employee_id,work_date),
    CHECK(check_out IS NULL OR (check_in IS NOT NULL AND check_out>=check_in))
);

COMMIT;
