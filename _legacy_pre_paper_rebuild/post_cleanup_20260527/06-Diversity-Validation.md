# Diversity validation

**Status:** stable | **Updated:** 2026-05-24 10:28 UTC

## Purpose

Document scenario–scenario diversity metrics for the 720-scenario corpus.

## Relevant data and paths

| Metric | Source |
|--------|--------|
| Canonical results | [RESULTADOS_ACTUALES.md](../analysis/reports/RESULTADOS_ACTUALES.md) |
| Core-23 correlation | [correlation_core23_report.txt](../analysis/reports/pipeline/correlation_core23_report.txt) |
| Full-46 correlation | [correlation_report.txt](../analysis/reports/pipeline/correlation_report.txt) |
| Ablation | [ablation_report.txt](../analysis/reports/pipeline/ablation_report.txt) |
| Feature–feature | [feature_feature_correlation_report.txt](../analysis/reports/pipeline/feature_feature_correlation_report.txt) |
| Paper figures | [figures/paper/main/](../analysis/figures/paper/main/) |

**Frozen metrics (720 scenarios, |r| threshold 0.7):**

| Space | max \|r\| | Pairs \|r\| ≥ 0.7 | Silhouette (Ward k=7) |
|-------|-----------|-------------------|----------------------|
| Core-23 | 1.0 | 11 325 (4.4%) | 0.3451 (ablation) |
| Full-46 | 1.0 | 8 356 (3.2%) | 0.2680 |

Feature–feature (core): `mm_WDM ↔ mm_Bus = 0.9393`.

## Methodological interpretation

Diversity validation ensures scenarios are **not redundant** in configuration space. High |r| pairs indicate similar settings; the corpus aims for broad coverage without claiming uniform low correlation.

Ablation shows core-23 achieves better silhouette (0.3451) than full-46 (0.2680), supporting the 23-feature methodology choice.

## Current status

Metrics frozen in RESULTADOS_ACTUALES.md for 720 scenarios.

## Pending items

Re-run correlation after any settings revision; update paper figures if metrics shift.

## Internal links

[05-Feature-Space](05-Feature-Space), [07-Output-Metrics](07-Output-Metrics), [RESULTADOS_ACTUALES.md](../analysis/reports/RESULTADOS_ACTUALES.md)

## Paper usage

Methods — diversity validation; Results — correlation/ablation figures.
