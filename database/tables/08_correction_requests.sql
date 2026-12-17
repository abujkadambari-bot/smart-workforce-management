-- =====================================================================
-- 08_correction_requests.sql
-- Requests to correct a day's check-in/check-out times.
-- Depends on: attendance (06_attendance.sql), users (01_users.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS correction_requests (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    attendance_id bigint NOT NULL REFERENCES attendance(id),
    requested_by bigint NOT NULL REFERENCES users(id),
    proposed_check_in timestamptz,
    proposed_check_out timestamptz,
    reason text NOT NULL,
    status text NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','rejected')),
    reviewed_by bigint REFERENCES users(id),
    created_at timestamptz NOT NULL DEFAULT now()
);

COMMIT;
