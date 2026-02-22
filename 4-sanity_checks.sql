-- 04_sanity_checks.sql
SET search_path = audit;

-- Table row counts
SELECT 'agencies' AS table, COUNT(*) FROM agencies
UNION ALL SELECT 'vendors', COUNT(*) FROM vendors
UNION ALL SELECT 'contracts', COUNT(*) FROM contracts
UNION ALL SELECT 'model_versions', COUNT(*) FROM model_versions
UNION ALL SELECT 'case_scores', COUNT(*) FROM case_scores
UNION ALL SELECT 'audits', COUNT(*) FROM audits
UNION ALL SELECT 'audit_model_links', COUNT(*) FROM audit_model_links;

-- Join check: cases with opacity
SELECT
  cs.case_id, cs.case_date, mv.model_version, mv.opacity_level,
  cs.applicant_group, cs.risk_score, cs.recommended_action, cs.human_action, cs.overridden
FROM case_scores cs
JOIN model_versions mv ON mv.model_id = cs.model_id
ORDER BY cs.case_date, cs.case_id
LIMIT 50;