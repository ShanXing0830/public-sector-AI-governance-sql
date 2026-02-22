-- 05_views.sql
CREATE SCHEMA IF NOT EXISTS audit;
SET search_path=audit;

CREATE OR REPLACE VIEW v_case_governance_signals AS
SELECT
  cs.case_id,
  cs.case_date,
  a.agency_name,
  c.system_name,
  mv.model_version,
  mv.model_type,
  mv.opacity_level,
  cs.applicant_group,
  cs.risk_score,
  cs.recommended_action,
  cs.human_action,
  cs.overridden
FROM case_scores cs
JOIN model_versions mv ON mv.model_id = cs.model_id
JOIN contracts c ON c.contract_id = mv.contract_id
JOIN agencies a ON a.agency_id = c.agency_id;
