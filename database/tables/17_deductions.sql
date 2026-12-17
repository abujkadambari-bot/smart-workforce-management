-- =====================================================================
-- 17_deductions.sql
-- Deduction lines (PF, ESI, loss of pay ...) for a payroll record.
-- Depends on: payroll (15_payroll.sql)
-- Schema: workforce (created below if missing). Safe to re-run.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

CREATE TABLE IF NOT EXISTS deductions (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payroll_id bigint NOT NULL REFERENCES payroll(id),
    deduction_type text NOT NULL,
    amount numeric(14,2) NOT NULL CHECK(amount>=0)
);

COMMIT;
