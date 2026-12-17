-- =====================================================================
-- 20_audit_logs.sql
-- Record of who did what in the system.
-- Depends on: users (01_users.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS audit_logs (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id bigint REFERENCES users(id),
    action text NOT NULL,
    entity_type text,
    entity_id bigint,
    details jsonb,
    created_at timestamptz NOT NULL DEFAULT now()
);

COMMIT;
