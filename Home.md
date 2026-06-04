# The ONE Scenario Corpus

A reproducible benchmark corpus of synthetic DTN/OppNet scenarios and traffic profiles for routing research.

## Project summary

This project provides a curated and reproducible **synthetic benchmark** for The ONE Simulator, designed to evaluate routing protocols in Delay-Tolerant and Opportunistic Networks.

The corpus is **not** built from real-world mobility traces. Mobility, traffic generation, and routing are parameterised in `.settings` files on fixed maps per family.

The corpus separates:

- base mobility scenarios (`base_scenarios/`);
- traffic profiles (TP01–TP12);
- protocol stress scenarios (`stress_controls/`, separate from the environmental paper corpus);
- protocol overlays;
- analysis scripts;
- generated metrics, figures, and reports.

## Corpus structure

Counts verified from `.settings` files in the repository (2026-05):

| Tree | Path | Role | Settings count |
|------|------|------|---------------:|
| Base | `scenarios/base_scenarios/` | Environmental mobility only (no Traffic Profile block) | **45** |
| Main corpus | `scenarios/corpus_v1/` | Base × 12 traffic profiles (TP01–TP12), families `01_urban`–`06_social` | **540** |
| Stress / control | `scenarios/stress_controls/` | Protocol stress on `ControlCompactGrid` — **not** environmental corpus | **30** |
| **Total (active)** | | | **615** |

The environmental benchmark for the paper is **585** settings (`base_scenarios` + `corpus_v1`). Stress scenarios are documented separately and must not be counted as a seventh environmental family.

**Legacy note:** an older naming `corpus_v2` and a 720-scenario count are **retired**; the active layout is `corpus_v1` + `stress_controls` as above.

## Environmental families (six) + stress/control (one)

| Family | Map | Wiki |
|--------|-----|------|
| `01_urban` | HelsinkiDowntown | [09-Urban-Family](09-Urban-Family) |
| `02_campus` | KumpulaCampus | [10-Campus-Family](10-Campus-Family) |
| `03_vehicles` | ManhattanMidtownGrid | [11-Vehicles-Family](11-Vehicles-Family) |
| `04_rural` | NuuksioSparseTrails | [12-Rural-Family](12-Rural-Family) |
| `05_disaster` | HelsinkiDisrupted | [13-Disaster-Family](13-Disaster-Family) |
| `06_social` | KallioCommunityCompact | [14-Social-Family](14-Social-Family) |
| `07_stress_controls` | ControlCompactGrid | [15-Stress-Controls-Family](15-Stress-Controls-Family) |

Each environmental family uses **one fixed map** so within-family differences reflect mobility, density, traffic profiles, and routing — not topology confounds.

## Project status

- **Paper-oriented** corpus documentation and validated map assets for six environmental families.
- **Synthetic benchmark** with reproducible WKT maps, `.settings`, and setup/analysis scripts.
- **Reproducible** from version-controlled scenarios, `scenarios/maps/wkt/`, and documented commands (see [Installation](03-Installation)).

## Benchmark structure

```text
Base scenario (base_scenarios/)
    + Traffic Profile (corpus_v1/)
    + Routing Protocol Overlay
    + Report Configuration
    = Simulation Run

Simulation Run
    -> MessageStatsReport (The ONE, under reports/)
    -> Connectivity / spatial reports
    -> Analysis pipeline (scenarios/analysis/)
    -> Figures, tables, and benchmark KPIs
```

Mobility, traffic, protocol, and outcome are separate layers by design.

## Wiki navigation

Pages are numbered **02–15** (no duplicate prefixes). Suggested reading order:

### Getting started (02–05)

| # | Page | Description |
|---|------|-------------|
| 02 | [Maps](02-Maps-and-Map-Generation) | Maps per family, WKT policy, figures |
| 03 | [Installation](03-Installation) | Java, Python, maps, smoke test |
| 04 | [Usage](04-Usage) | Simulations, analysis, validation, wiki regeneration |
| 05 | [Scenario Families](05-Scenario-Families) | Family index and corpus counts |

### Corpus and analysis methodology (06–08)

| # | Page | Description |
|---|------|-------------|
| 06 | [Traffic Profiles](06-Traffic-Profiles) | TP01–TP12 definitions |
| 07 | [Diversity and Correlation](07-Diversity-and-Correlation-Demonstration) | Feature-space validation (n=540) |
| 08 | [Spatial occupancy](08-Spatial-Occupancy) | `coverage_road_cells_pct`, heatmaps |

### Environmental family detail (09–14)

| # | Page | Description |
|---|------|-------------|
| 09 | [Urban](09-Urban-Family) | HelsinkiDowntown, U1–U7 |
| 10 | [Campus](10-Campus-Family) | KumpulaCampus, C1–C6 |
| 11 | [Vehicles](11-Vehicles-Family) | ManhattanMidtownGrid, V1–V5 |
| 12 | [Rural](12-Rural-Family) | NuuksioSparseTrails, R1–R12 |
| 13 | [Disaster](13-Disaster-Family) | HelsinkiDisrupted, D1–D9 |
| 14 | [Social](14-Social-Family) | KallioCommunityCompact, S1–S6 |

### Stress tier and references

| # | Page | Description |
|---|------|-------------|
| 15 | [Stress / control](15-Stress-Controls-Family) | ControlCompactGrid (not environmental corpus) |
| — | [References](References) | Bibliography |

Reproducibility workflow: [Usage — Reproducibility notes](04-Usage#reproducibility-notes).

## Repository structure

| Path | Purpose |
|------|---------|
| `scenarios/base_scenarios/` | Base mobility scenarios without Traffic Profiles |
| `scenarios/corpus_v1/` | Main benchmark corpus with Traffic Profiles |
| `scenarios/stress_controls/` | Protocol stress / control (synthetic grid map) |
| `scenarios/maps/` | WKT sources and map pipeline |
| `scenarios/analysis/` | Feature extraction, validation, figures, reports |
| `scenarios/.wiki-clone/` | This documentation wiki |
| `data/{MapName}/` | Runtime map copy for The ONE (after `bootstrap_maps.sh --install`) |
| `reports/` | The ONE simulation reports (default in `.settings`) |

## What you can do

With this repository you can:

- run a single The ONE scenario (`./one.sh`) — see [Usage](04-Usage);
- run a complete scenario family or traffic profile — see [Usage](04-Usage) and [Traffic Profiles](06-Traffic-Profiles);
- compare routing protocols under identical conditions;
- regenerate benchmark metrics and paper figures;
- inspect scenario diversity using correlation, distance, and clustering analyses.

## Scientific status

The benchmark is documented for paper writing as a **curated synthetic corpus**. It does not claim to reproduce real-world trace mobility.

Known limitations are documented explicitly, including synthetic mobility, map-dependent spatial coverage, finite simulation windows, traffic-profile sensitivity, and routing-protocol-dependent performance.

## Main references

- The ONE simulator for DTN protocol evaluation;
- Delay-Tolerant and Opportunistic Network evaluation literature;
- routing protocol evaluation and corpus validation methods.

Detailed bibliography: [References](References).
