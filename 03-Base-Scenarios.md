# Base scenarios (structural)

**Status:** stable | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Document the 45 mobility-only scenario bases used to derive the TP benchmark.

## Relevant data and paths

| Item | Path |
|------|------|
| Directory | `scenarios/base_scenarios/` |
| Manifest | `scenarios/base_scenarios/manifest.csv` |
| Validation | [base_scenarios_validation.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/base_scenarios_validation.md) |
| Generator | `scenarios/setup/migrate_base_scenarios_maps.py` |

**Scope:** families `01_urban` … `06_social` only — **no** `07_stress_controls`, **no** `__TP` suffix in filenames.

## Methodological interpretation

Base scenarios hold **mobility, map, and default traffic blocks** before Traffic Profile overlays. They are the structural reference layer for the paper: same map migration (`HelsinkiMedium`/`Manhattan` → final maps) as the active benchmark, but without TP experimental factors.

Use `base_scenarios/` to inspect mobility design; use `corpus_v1/` + `stress_controls/` for routing benchmark runs.

## Current status

45/45 bases pass automated validation (`validate_base_scenarios.py`).

## Pending items

None for structural layer; TP assignments tracked in `benchmark_definition.csv`.

## Internal links

[02-Corpus-Overview](02-Corpus-Overview), [04-Scenario-Families](04-Scenario-Families)

## Paper usage

Methods — scenario design (mobility bases).
