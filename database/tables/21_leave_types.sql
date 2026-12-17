-- =====================================================================
-- 21_leave_types.sql                                    (Member 3 / Module 8)
-- Central catalogue of leave types: Casual, Sick, Earned, Leave Without Pay,
-- Maternity, Paternity and Compensatory leave. Entitlements, paid/unpaid status,
-- approval rules and carry-forward policy are DATA here, so HR can change them
-- without a code release.
--
-- Depends on : nothing (safe to run on its own; does not touch existing tables)
-- Used later : leave_requests.leave_type_id and leave_balances.leave_type_id
--              (added by the non-destructive migration script, not by this file)
-- Schema     : workforce. Safe to re-run: IF NOT EXISTS / ON CONFLICT DO NOTHING.
-- =====================================================================
BEGIN;
CREATE SCHEMA IF NOT EXISTS workforce;
SET LOCAL search_path TO workforce, public;

-- Shared helper that keeps updated_at current. CREATE OR REPLACE makes it safe
-- if another script defines the same function.
CREATE OR REPLACE FUNCTION set_updated_at() RETURNS trigger AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TABLE IF NOT EXISTS leave_types (
    id                          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code                        text NOT NULL UNIQUE,
    name                        text NOT NULL UNIQUE,
    description                 text,

    -- How balances are created:
    --   annual     : granted every leave year from annual_entitlement_days
    --   on_demand  : granted by HR when the event happens (maternity, paternity, comp-off)
    --   unlimited  : no balance is tracked (leave without pay)
    allocation_mode             text NOT NULL DEFAULT 'annual'
                                CHECK (allocation_mode IN ('annual', 'on_demand', 'unlimited')),
    annual_entitlement_days     numeric(6,2) CHECK (annual_entitlement_days >= 0),

    is_paid                     boolean NOT NULL DEFAULT true,    -- false = loss of pay in payroll

    -- Approval and request rules
    requires_approval           boolean NOT NULL DEFAULT true,
    approver_role               text NOT NULL DEFAULT 'hr'
                                CHECK (approver_role IN ('manager', 'hr', 'admin')),
    allows_half_day             boolean NOT NULL DEFAULT true,
    requires_document           boolean NOT NULL DEFAULT false,
    document_required_after_days smallint CHECK (document_required_after_days >= 0),  -- NULL = always when required

    -- Carry-forward policy
    carry_forward_allowed       boolean NOT NULL DEFAULT false,
    max_carry_forward_days      numeric(6,2) NOT NULL DEFAULT 0 CHECK (max_carry_forward_days >= 0),

    is_active                   boolean NOT NULL DEFAULT true,
    created_at                  timestamptz NOT NULL DEFAULT now(),
    updated_at                  timestamptz NOT NULL DEFAULT now(),

    CONSTRAINT chk_leave_types_code_format
        CHECK (code ~ '^[A-Z][A-Z0-9_]{1,19}$'),
    CONSTRAINT chk_leave_types_annual_needs_entitlement
        CHECK (allocation_mode <> 'annual' OR annual_entitlement_days IS NOT NULL),
    CONSTRAINT chk_leave_types_carry_forward
        CHECK (carry_forward_allowed OR max_carry_forward_days = 0),
    CONSTRAINT chk_leave_types_doc_days
        CHECK (document_required_after_days IS NULL OR requires_document)
);

CREATE INDEX IF NOT EXISTS leave_types_active_idx ON leave_types (is_active, name);

DROP TRIGGER IF EXISTS trg_leave_types_updated ON leave_types;
CREATE TRIGGER trg_leave_types_updated
    BEFORE UPDATE ON leave_types
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ---------------------------------------------------------------------
-- Default catalogue. The entitlement numbers below are SAMPLE VALUES, not legal
-- advice. Set them to your company policy and to the leave laws that apply to
-- you (for example state shops-and-establishments rules, maternity and paternity
-- rules). Re-running this file never overwrites values you have already edited.
-- ---------------------------------------------------------------------
INSERT INTO leave_types
    (code, name, description, allocation_mode, annual_entitlement_days, is_paid,
     requires_approval, approver_role, allows_half_day, requires_document,
     document_required_after_days, carry_forward_allowed, max_carry_forward_days)
VALUES
    ('CL',   'Casual Leave',       'Short-notice personal leave.',
     'annual', 12, true,  true, 'hr', true,  false, NULL, false, 0),
    ('SL',   'Sick Leave',         'Illness leave; medical certificate needed for longer absences.',
     'annual', 12, true,  true, 'hr', true,  true,  2,    false, 0),
    ('EL',   'Earned Leave',       'Planned or privilege leave that can be carried forward.',
     'annual', 15, true,  true, 'hr', true,  false, NULL, true,  30),
    ('LWP',  'Leave Without Pay',  'Unpaid leave. No balance is tracked; payroll deducts these days.',
     'unlimited', NULL, false, true, 'hr', true, false, NULL, false, 0),
    ('ML',   'Maternity Leave',    'Granted by HR per eligible event under company policy and applicable law.',
     'on_demand', NULL, true, true, 'hr', false, true,  NULL, false, 0),
    ('PTL',  'Paternity Leave',    'Granted by HR per eligible event under company policy.',
     'on_demand', NULL, true, true, 'hr', false, false, NULL, false, 0),
    ('COMP', 'Compensatory Leave', 'Earned by working on a holiday or weekly off; granted by HR.',
     'on_demand', NULL, true, true, 'hr', true,  false, NULL, false, 0)
ON CONFLICT (code) DO NOTHING;

COMMIT;