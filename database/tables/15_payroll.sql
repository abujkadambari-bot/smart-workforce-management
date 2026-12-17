-- =====================================================================
-- 15_payroll.sql
-- Monthly payroll per employee: gross, deductions, net (calculated) and status.
-- Depends on: employees (02_employees.sql), users (01_users.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS payroll (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES employees(id),
    pay_year integer NOT NULL,
    pay_month integer NOT NULL CHECK(pay_month BETWEEN 1 AND 12),
    gross_salary numeric(14,2) NOT NULL CHECK(gross_salary>=0),
    total_deductions numeric(14,2) NOT NULL DEFAULT 0 CHECK(total_deductions>=0),
    net_salary numeric(14,2) GENERATED ALWAYS AS (gross_salary-total_deductions) STORED,
    status text NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','approved','paid')),
    approved_by bigint REFERENCES users(id),
    UNIQUE(employee_id,pay_year,pay_month),
    CHECK(total_deductions<=gross_salary)
);

COMMIT;
