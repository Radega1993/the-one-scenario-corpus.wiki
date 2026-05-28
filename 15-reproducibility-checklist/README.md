[Home](../Home.md)

# 15 — Reproducibility checklist

## Purpose
Consolidate steps to reproduce simulations and analysis for the paper benchmark.

## Checklist (summary)

1. JDK + The ONE build ([Installation](../03-installation/README.md)).
2. Record git commit / `reproducibility_metadata.json` from `run_all_scenarios.py`.
3. Run required corpus tier (`corpus_v1` 540 + optional `stress_controls` 30).
4. Apply same `--extra-settings` stack per protocol comparison.
5. Run `run_analysis.py` phases in order (`features` → … → `figures_paper`).
6. Run validation scripts (`validate_traffic_profiles.py`, `validate_corpus_benchmark.py`).
7. Archive `reports/` and `scenarios/analysis/data/` outputs used in figures.

## Related files
- [Installation](../03-installation/README.md)
- [Running simulations](../08-running-simulations/README.md)
- `scenarios/analysis/reports/` (derived logs)

## Related wiki
- [Changelog & freeze](../18-changelog-freeze-status/README.md)
