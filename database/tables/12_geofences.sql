-- =====================================================================
-- 12_geofences.sql
-- Allowed punch-in areas (centre point and radius) for each branch.
-- Depends on: branches (04_branches.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS geofences (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    branch_id bigint NOT NULL REFERENCES branches(id),
    name text NOT NULL,
    latitude double precision NOT NULL CHECK(latitude BETWEEN -90 AND 90),
    longitude double precision NOT NULL CHECK(longitude BETWEEN -180 AND 180),
    radius_meters numeric(10,2) NOT NULL CHECK(radius_meters>0)
);

COMMIT;
