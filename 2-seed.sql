-- 02_seed.sql
SET search_path = audit;

INSERT INTO agencies (agency_name, domain, country) VALUES
('Canberra Social Services Agency', 'welfare', 'Australia'),
('Sydney Housing Authority', 'housing', 'Australia'),
('Queensland Compliance Office', 'regulation', 'Australia');

INSERT INTO vendors (vendor_name, hq_country) VALUES
('CivicAI Pty Ltd', 'Australia'),
('DecisionMetrics GmbH', 'Germany');

INSERT INTO contracts (agency_id, vendor_id, contract_start, contract_end, contract_value, system_name, purpose) VALUES
(1, 1, '2024-01-10', NULL, 1800000.00, 'BenefitGuard', 'flag high-risk welfare claims'),
(2, 2, '2023-06-01', '2026-06-01', 3200000.00, 'RentScore', 'rank housing applicants'),
(3, 1, '2024-09-15', NULL, 950000.00, 'InspectIQ', 'prioritize compliance inspections');

INSERT INTO model_versions (contract_id, model_version, model_type, release_date, opacity_level, documentation) VALUES
(1, 'v1.0', 'logistic_regression', '2024-02-01', 'low', 'baseline interpretable model'),
(1, 'v1.1', 'xgboost',              '2024-08-20', 'high', 'performance upgrade; limited interpretability'),
(2, 'v2.0', 'rules_plus_score',     '2023-07-10', 'medium', 'hybrid rules + score'),
(3, 'v1.0', 'random_forest',        '2024-10-01', 'high', 'vendor-managed model');

INSERT INTO case_scores (model_id, case_date, applicant_group, risk_score, recommended_action, human_action, overridden) VALUES
-- BenefitGuard v1.0 (low opacity)
(1, '2024-03-01', 'Group_A', 0.12, 'approve', 'approve', false),
(1, '2024-03-02', 'Group_B', 0.61, 'investigate', 'approve', true),
(1, '2024-03-03', 'Group_B', 0.78, 'investigate', 'investigate', false),
(1, '2024-03-04', 'Group_C', 0.33, 'approve', 'approve', false),

-- BenefitGuard v1.1 (high opacity)
(2, '2024-09-01', 'Group_A', 0.18, 'approve', 'approve', false),
(2, '2024-09-02', 'Group_B', 0.74, 'deny', 'investigate', true),
(2, '2024-09-03', 'Group_B', 0.81, 'deny', 'deny', false),
(2, '2024-09-04', 'Group_C', 0.66, 'deny', 'deny', false),
(2, '2024-09-05', 'Group_C', 0.59, 'investigate', 'deny', true),

-- RentScore v2.0 (medium opacity)
(3, '2023-08-01', 'Group_A', 0.40, 'rank_high', 'rank_high', false),
(3, '2023-08-02', 'Group_B', 0.55, 'rank_mid',  'rank_mid',  false),
(3, '2023-08-03', 'Group_C', 0.72, 'rank_low',  'rank_low',  false),
(3, '2023-08-04', 'Group_C', 0.68, 'rank_low',  'rank_mid',  true),

-- InspectIQ v1.0 (high opacity)
(4, '2024-11-01', 'Group_A', 0.63, 'inspect', 'inspect', false),
(4, '2024-11-02', 'Group_B', 0.71, 'inspect', 'inspect', false),
(4, '2024-11-03', 'Group_C', 0.52, 'inspect', 'defer', true);

INSERT INTO audits (agency_id, audit_date, audit_type, finding_level, summary) VALUES
(1, '2024-10-15', 'internal', 'major', 'Concerns about explainability and override governance after v1.1 deployment.'),
(2, '2025-01-20', 'external', 'minor', 'Data quality issues noted; monitoring recommended.'),
(3, '2025-02-10', 'parliamentary', 'critical', 'Insufficient transparency and weak contestability pathways for InspectIQ decisions.');

INSERT INTO audit_model_links (audit_id, model_id) VALUES
(1, 2),
(2, 3),
(3, 4);