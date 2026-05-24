# The ONE Scenario Corpus — Wiki

**Status:** draft | **Updated:** 2026-05-24 15:00 UTC

## Purpose

Entry point for reviewers and thesis readers. Documents the **corpus_v2** benchmark (720 scenarios) for DTN/opportunistic routing research.

## Relevant data and paths

| Resource | Path |
|----------|------|
| Active corpus | `scenarios/corpus_v2/` (720 `.settings`, `manifest.csv`) |
| Canonical diversity metrics | [RESULTADOS_ACTUALES.md](../analysis/reports/RESULTADOS_ACTUALES.md) |
| Reports index | [analysis/reports/README.md](../analysis/reports/README.md) |
| Benchmark validation | [corpus_v2_benchmark_validation.md](../analysis/reports/canonical/corpus_v2_benchmark_validation.md) |
| Traffic Profile KPIs | [traffic_profile_kpi_analysis.md](../analysis/reports/canonical/traffic_profile_kpi_analysis.md) |
| Protocol KPI policy | [protocol_benchmark_kpi_policy.md](../analysis/reports/canonical/protocol_benchmark_kpi_policy.md) |
| Paper figures index | [FIGURES_AND_TABLES_INDEX.md](../analysis/figures/paper/FIGURES_AND_TABLES_INDEX.md) |
| Paper figures | [figures/paper/main/](../analysis/figures/paper/main/), [supplementary/](../analysis/figures/paper/supplementary/) |
| Paper tables | [figures/paper/tables/](../analysis/figures/paper/tables/) |
| Message creation figs | [message_creation_time_boxplot_by_tp.png](../analysis/figures/message_creation_time_boxplot_by_tp.png), [hist](../analysis/figures/message_creation_time_hist_by_tp.png) |
| Spatial coverage fig | [spatial_coverage_by_family.png](../analysis/figures/aggregated/spatial_coverage_by_family.png) |
| Repo map | [INVENTARIO.md](../INVENTARIO.md) |
| Pipeline | [SCRIPTS_INDEX.md](../analysis/SCRIPTS_INDEX.md) |
| Freeze gate | [paper_freeze_checklist.md](../analysis/reports/paper_freeze_checklist.md) |

## Methodological interpretation

This project provides a **controlled synthetic / semi-synthetic benchmark** — **not an empirical mobility trace**.

| Component | Type |
|-----------|------|
| Map geometry (HelsinkiMedium, Manhattan WKT) | Real / map-constrained |
| Mobility (WDM, RWP, ClusterMovement, …) | Synthetic / semi-synthetic |
| Traffic (MessageEventGenerator, TP01–TP12) | Synthetic — **experimental factors** |
| Contacts and deliveries | Simulated (The ONE) |

Routing outputs serve **protocol benchmarking**, not claims of real-world deployment realism.

**corpus_v3** is not an active benchmark (historical proposals only). **corpus_v2** is the sole active corpus.

## Current status

| Item | Value |
|------|-------|
| Active corpus | `corpus_v2` — **720** scenarios (60 bases × 12 TP) |
| Output metrics | **720/720** rows in `output_metrics.csv` |
| Spatial metrics | **720/720** rows in `spatial_occupancy_metrics.csv` |
| Diversity freeze | [RESULTADOS_ACTUALES.md](../analysis/reports/RESULTADOS_ACTUALES.md) |

## Pending items

- Finalize **message analysis window** policy in the analysis pipeline before protocol comparison.
- Run protocol comparison experiments on `benchmark_split=main`.
- Freeze `manifest_revision.csv` into the main manifest for paper submission.

## Internal links

All numbered pages (01–14); [Glossary](Glossary); [References](References)

## Paper usage

Abstract, Introduction, Methods overview.
