# Diversity validation

**Status:** stable | **Updated:** 2026-05-27 17:31 UTC

## Purpose

Document scenario–scenario diversity metrics for the 540-scenario corpus (`corpus_v1` only).

## Relevant data and paths

| Metric | Source |
|--------|--------|
| Canonical results | [Resultados actuales (wiki)](Resultados-Actuales) |
| Core-23 correlation | `scenarios/analysis/reports/pipeline/correlation_core23_report.txt` |
| Full-46 correlation | `scenarios/analysis/reports/pipeline/correlation_report.txt` |
| Ablation | `scenarios/analysis/reports/pipeline/ablation_report.txt` |
| Feature–feature | `scenarios/analysis/reports/pipeline/feature_feature_correlation_report.txt` |
| Paper figures | [Figuras-y-Tablas](Figuras-y-Tablas) |

**Frozen metrics (540 scenarios, |r| threshold 0.7):**

| Space | max \|r\| | Pairs \|r\| ≥ 0.7 | Silhouette (Ward k=7) |
|-------|-----------|-------------------|----------------------|
| Core-23 | 1.0 | 5 029 (3.5%) | 0.3045 |
| Full-46 | 1.0 | 3 378 (2.3%) | 0.2354 |
| Reduced-17 | 1.0 | 7 425 (5.1%) | 0.3355 |

Feature–feature (core): `mm_WDM ↔ mm_Bus = 0.9354`. Stress controls (30) excluded.

## Methodological interpretation

Diversity validation ensures scenarios are **not redundant** in configuration space. High |r| pairs indicate similar settings; the corpus aims for broad coverage without claiming uniform low correlation.

Ablation shows **core-23** offers the best interpretability trade-off: lower redundancy than reduced-17 on high-|r| pairs while keeping silhouette above full-46 (0.3045 vs 0.2354).

## Current status

Metrics frozen in RESULTADOS_ACTUALES.md for 540 scenarios (corpus_v1).

## Pending items

Re-run correlation after any settings revision; update paper figures if metrics shift.

## Internal links

[06-Feature-Space](06-Feature-Space), [08-Output-Metrics](08-Output-Metrics), [Resultados-Actuales](Resultados-Actuales), [Figuras-y-Tablas](Figuras-y-Tablas)

## Paper usage

Methods — diversity validation; Results — correlation/ablation figures.
