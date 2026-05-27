# Feature space

**Status:** stable | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Define the 46 extended / 23 core feature vector extracted from `.settings`.

## Relevant data and paths

| Artifact | Path |
|----------|------|
| Methodology | [features_core_vs_extended.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/docs/features_core_vs_extended.md) |
| Feature list | [features_report.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/reports/pipeline/features_report.md) |
| Extracted CSV | `data/features.csv`, `features_core.csv` (23 cols), `features_reduced.csv` (17 cols) |
| Normalization | `data/features_normalized.csv`, `normalization_params.csv` |

**46 features:** space (world_area, aspect_ratio, N, density, speed, pause, movement-model one-hot), contact (transmitRange, contact_rate_proxy), traffic (interval, size, msgTtl, patterns), resources (buffer, speed), WDM, cluster.

## Methodological interpretation

Features describe **scenario configuration**, not simulation outcomes. The **23 core features** are used for diversity validation and paper methodology; **46 extended** for exploration.

**NaN policy:** z-score per column ignoring NaN; impute NaN → 0 in standardized space (see features_core_vs_extended §4).

Space uses **world_area** (Wx×Wy) and **aspect_ratio** = min(Wx,Wy)/max(Wx,Wy). Density is excluded from core due to redundancy with N and world_area.

## Current status

Feature extraction pipeline stable; 570 rows in features.csv for corpus_v1.

## Pending items

Confirm core-23 list frozen for paper; document any post-revision feature drift.

## Internal links

[07-Diversity-Validation](07-Diversity-Validation), [features_core_vs_extended.md](https://github.com/Radega1993/the-one-scenario-corpus/blob/main/scenarios/analysis/docs/features_core_vs_extended.md)

## Paper usage

Methods — scenario representation; feature table.
