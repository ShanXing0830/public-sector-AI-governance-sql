# Epistemic Opacity and Authority Redistribution in Public Sector Algorithmic Decision Systems

## Overview

This project builds a reproducible PostgreSQL-based governance analytics prototype to examine how model opacity reshapes authority dynamics in public-sector AI systems.

Rather than evaluating predictive accuracy, the focus is on governance-level effects.

---

## Research Questions

- Does higher model opacity correlate with increased human override?
- Are severe audit findings concentrated in high-opacity systems?
- How is risk distributed across applicant groups?
- What happens under a contestability safeguard policy?

---

## Architecture

The system models:

- Agencies  
- Contracts  
- Model versions (with opacity metadata)  
- Case-level decisions  
- Audit findings  

Governance views:

- `v_model_governance_summary`
- `v_case_governance_signals`

---

## Key Findings

- High-opacity models show higher override rates (0.375 vs 0.25).
- Major and critical audits are associated with high-opacity systems.
- Risk scores vary across applicant groups.
- A contestability safeguard eliminates automatic denials for high-opacity models but increases disagreement rates.

---

## Policy Simulation

A simulated safeguard prevents automatic denial when opacity is high.

Results:

- Deny rate reduced from 0.50 → 0.00
- Disagreement increased from 0.625 → 0.75

This illustrates governance trade-offs between accountability and operational stability.

---

## Reproducibility

```bash
docker compose up
psql -f sql/01_schema.sql
psql -f sql/02_seed.sql
```

---

## Limitations

- Synthetic dataset
- Small sample size
- No causal inference