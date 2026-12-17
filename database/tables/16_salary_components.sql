-- =====================================================================
-- 16_salary_components.sql
-- Salary components per employee (basic, HRA ...), effective-dated.
-- Depends on: employees (02_employees.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS salary_components (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    component_name text NOT NULL,
    amount numeric(14,2) NOT NULL CHECK(amount>=0),
    effective_from date NOT NULL,
    UNIQUE(employee_id,component_name,effective_from)
);

COMMIT;
