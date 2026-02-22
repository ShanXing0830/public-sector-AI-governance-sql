-- 03_indexes.sql
SET search_path = audit;

CREATE INDEX IF NOT EXISTS idx_contracts_agency ON contracts(agency_id);
CREATE INDEX IF NOT EXISTS idx_contracts_vendor ON contracts(vendor_id);

CREATE INDEX IF NOT EXISTS idx_models_contract ON model_versions(contract_id);
CREATE INDEX IF NOT EXISTS idx_models_opacity ON model_versions(opacity_level);

CREATE INDEX IF NOT EXISTS idx_cases_model ON case_scores(model_id);
CREATE INDEX IF NOT EXISTS idx_cases_date ON case_scores(case_date);
CREATE INDEX IF NOT EXISTS idx_cases_group ON case_scores(applicant_group);
CREATE INDEX IF NOT EXISTS idx_cases_overridden ON case_scores(overridden);

CREATE INDEX IF NOT EXISTS idx_audits_agency ON audits(agency_id);
CREATE INDEX IF NOT EXISTS idx_audit_links_model ON audit_model_links(model_id);