# The ONE Scenario Corpus — Wiki

**Status:** draft | **Updated:** 2026-05-27 17:31 UTC

## Purpose

Entry point for reviewers and thesis readers. Documents the **corpus_v1** benchmark (570 scenarios) for DTN/opportunistic routing research.

## Relevant data and paths

| Resource | Path |
|----------|------|
| Paper benchmark (TP) | `scenarios/corpus_v1/` (540 `.settings`) + `scenarios/stress_controls/` (30) |
| Structural bases (no TP) | `scenarios/base_scenarios/` (45 `.settings`) |
| Combined manifest | `scenarios/analysis/data/corpus_v1_combined_manifest.csv` (570 rows) |
| Canonical diversity metrics | [Resultados actuales (wiki)](Resultados-Actuales) |
| Paper figures and interpretation | [Figuras-y-Tablas](Figuras-y-Tablas) |
| Paper tables | [Figuras-y-Tablas](Figuras-y-Tablas) |
| Repo map | [Repo-Map](Repo-Map) |
| Pipeline | [Pipeline](Pipeline) |

## Methodological interpretation

This project provides a **controlled synthetic / semi-synthetic benchmark** — **not an empirical mobility trace**.

| Component | Type |
|-----------|------|
| Map geometry (HelsinkiMedium, Manhattan WKT) | Real / map-constrained |
| Mobility (WDM, RWP, ClusterMovement, …) | Synthetic / semi-synthetic |
| Traffic (MessageEventGenerator, TP01–TP12) | Synthetic — **experimental factors** |
| Contacts and deliveries | Simulated (The ONE) |

Routing outputs serve **protocol benchmarking**, not claims of real-world deployment realism.

## Current status

| Item | Value |
|------|-------|
| Active corpus | `corpus_v1` — **570** scenarios (540 environmental + 30 stress/control) (45 environmental bases × active TP subset + 15 stress bases × TP01/TP10) |
| Output metrics | **570/570** rows in `output_metrics.csv` |
| Spatial metrics | **570/570** rows in `spatial_occupancy_metrics.csv` |
| Diversity freeze (540, corpus_v1) | [Resultados actuales (wiki)](Resultados-Actuales) |

## Pending items

- Finalize **message analysis window** policy in the analysis pipeline before protocol comparison.
- Run protocol comparison experiments on `benchmark_split=main`.
- Freeze `manifest_revision.csv` into the main manifest for paper submission.

## Internal links

All numbered pages (01–15); [Resultados-Actuales](Resultados-Actuales); [Figuras-y-Tablas](Figuras-y-Tablas); [Repo-Map](Repo-Map); [Pipeline](Pipeline); [Glossary](Glossary); [References](References)

## Paper usage

Abstract, Introduction, Methods overview.
