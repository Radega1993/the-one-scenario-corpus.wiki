# The ONE Scenario Corpus — Wiki

**Status:** draft | **Updated:** 2026-05-27 17:41 UTC

## Purpose

Entry point for reviewers and thesis readers. Documents the **combined paper benchmark** (**570** scenarios: 540 `corpus_v1` + 30 `stress_controls`) and the **diversity-validation freeze** (540 scenarios, `corpus_v1` only, sin stress) for DTN/opportunistic routing research.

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

**Wiki maintenance:** páginas generadas por `scenarios/analysis/scripts/wiki/populate_wiki_paper.py` a partir de plantillas + conteos/métricas en `scenarios/analysis/data/` (regenerar tras cambios en el pipeline).

## Current status

| Item | Value |
|------|-------|
| Combined paper benchmark | **570** = 540 `corpus_v1` + 30 `stress_controls` |
| Structural bases | 45 en `base_scenarios/` (sin TP) |
| Combined manifest | 570 rows en `corpus_v1_combined_manifest.csv` |
| Diversity validation | **540** escenarios (`corpus_v1`, sin stress) — [Resultados-Actuales](Resultados-Actuales) |
| Output metrics | 566/570 (objetivo 570; pendiente regenerar) en `output_metrics.csv` |
| Spatial metrics | 720 (legacy 720; pendiente alinear a 540/570) en `spatial_occupancy_metrics.csv` |

### Diversity freeze (540) — resumen

| Espacio | Pares |r| ≥ 0.7 | % | Silhouette |
|---------|----------------:|---:|-----------:|
| **Reduced-17** | 7425 | 5.1% | 0.3355 |
| **Core-23** | 5029 | 3.5% | 0.3045 |
| **Full-46** | 3378 | 2.3% | 0.2354 |

Ver detalle: [Resultados-Actuales](Resultados-Actuales), [Figuras-y-Tablas](Figuras-y-Tablas).

## Pending items

- Finalize **message analysis window** policy in the analysis pipeline before protocol comparison.
- Run protocol comparison experiments on `benchmark_split=main`.
- Freeze `manifest_revision.csv` into the main manifest for paper submission.

## Internal links

All numbered pages (01–15); [Resultados-Actuales](Resultados-Actuales); [Figuras-y-Tablas](Figuras-y-Tablas); [Repo-Map](Repo-Map); [Pipeline](Pipeline); [Glossary](Glossary); [References](References)

## Paper usage

Abstract, Introduction, Methods overview.
