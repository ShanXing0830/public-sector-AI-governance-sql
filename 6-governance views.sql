-- 06_governance_views.sql
CREATE SCHEMA IF NOT EXISTS audit;
SET search_path = audit;

CREATE OR REPLACE VIEW v_model_governance_summary AS
SELECT
  mv.model_id,
  mv.model_version,
  mv.model_type,
  mv.opacity_level,
  COUNT(cs.case_id) AS n_cases,
  ROUND(AVG(cs.risk_score)::numeric,3) AS avg_risk,
  ROUND(STDDEV(cs.risk_score)::numeric,3) AS risk_std,
  ROUND(AVG(CASE WHEN cs.overridden THEN 1 ELSE 0 END)::numeric,3) AS override_rate
FROM model_versions mv
LEFT JOIN case_scores cs ON cs.model_id = mv.model_id
GROUP BY mv.model_id, mv.model_version, mv.model_type, mv.opacity_level;