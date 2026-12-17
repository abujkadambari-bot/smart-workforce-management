-- =====================================================================
-- 09_shifts.sql
-- Shift definitions: start, end and grace minutes.
-- Depends on: none
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS shifts (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL,
    start_time time NOT NULL,
    end_time time NOT NULL,
    grace_minutes integer NOT NULL DEFAULT 0 CHECK(grace_minutes>=0)
);

COMMIT;
