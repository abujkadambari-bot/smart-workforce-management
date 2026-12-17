-- =====================================================================
-- 04_branches.sql
-- Office branches, each with a timezone.
-- Depends on: none
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS branches (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL,
    address text,
    timezone text NOT NULL DEFAULT 'Asia/Kolkata'
);

COMMIT;
