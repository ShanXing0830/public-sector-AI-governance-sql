-- 01_schema.sql
-- Public Sector Algorithmic Accountability (toy-but-realistic audit dataset)

CREATE SCHEMA IF NOT EXISTS audit;
SET search_path = audit;

-- Agencies using algorithmic systems
CREATE TABLE IF NOT EXISTS agencies (
  agency_id      SERIAL PRIMARY KEY,
  agency_name    TEXT NOT NULL,
  domain         TEXT NOT NULL,  -- e.g., welfare, immigration, policing
  country        TEXT NOT NULL
);

-- Vendors providing AI/analytics systems
CREATE TABLE IF NOT EXISTS vendors (
  vendor_id      SERIAL PRIMARY KEY,
  vendor_name    TEXT NOT NULL,
  hq_country     TEXT NOT NULL
);

-- Procurement contracts for algorithmic systems
CREATE TABLE IF NOT EXISTS contracts (
  contract_id    SERIAL PRIMARY KEY,
  agency_id      INT NOT NULL REFERENCES agencies(agency_id),
  vendor_id      INT NOT NULL REFERENCES vendors(vendor_id),
  contract_start DATE NOT NULL,
  contract_end   DATE,
  contract_value NUMERIC(14,2) NOT NULL,
  system_name    TEXT NOT NULL,
  purpose        TEXT NOT NULL  -- what decisions it supports
);

-- Deployed models (versions) under each contract/system
CREATE TABLE IF NOT EXISTS model_versions (
  model_id       SERIAL PRIMARY KEY,
  contract_id    INT NOT NULL REFERENCES contracts(contract_id),
  model_version  TEXT NOT NULL,      -- e.g., v1.0, v1.1
  model_type     TEXT NOT NULL,      -- logistic, xgboost, rules, etc.
  release_date   DATE NOT NULL,
  opacity_level  TEXT NOT NULL CHECK (opacity_level IN ('low','medium','high')),
  documentation  TEXT               -- short notes / links in real project
);

-- Individual cases scored by a model
CREATE TABLE IF NOT EXISTS case_scores (
  case_id        BIGSERIAL PRIMARY KEY,
  model_id       INT NOT NULL REFERENCES model_versions(model_id),
  case_date      DATE NOT NULL,
  applicant_group TEXT NOT NULL,     -- proxy group for fairness analysis
  risk_score     NUMERIC(6,4) NOT NULL CHECK (risk_score >= 0 AND risk_score <= 1),
  recommended_action TEXT NOT NULL,  -- approve / deny / investigate etc.
  human_action   TEXT NOT NULL,      -- what human decided
  overridden     BOOLEAN NOT NULL
);

-- Audit events (internal/external reviews)
CREATE TABLE IF NOT EXISTS audits (
  audit_id       SERIAL PRIMARY KEY,
  agency_id      INT NOT NULL REFERENCES agencies(agency_id),
  audit_date     DATE NOT NULL,
  audit_type     TEXT NOT NULL,      -- internal, external, parliamentary, etc.
  finding_level  TEXT NOT NULL CHECK (finding_level IN ('none','minor','major','critical')),
  summary        TEXT NOT NULL
);

-- Link audits to specific model versions mentioned/reviewed
CREATE TABLE IF NOT EXISTS audit_model_links (
  audit_id       INT NOT NULL REFERENCES audits(audit_id) ON DELETE CASCADE,
  model_id       INT NOT NULL REFERENCES model_versions(model_id) ON DELETE CASCADE,
  PRIMARY KEY (audit_id, model_id)
);