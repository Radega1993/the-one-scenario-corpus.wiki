# The ONE Scenario Corpus

A reproducible benchmark corpus of synthetic DTN/OppNet scenarios and traffic profiles for routing research.

## Project summary

This project provides a curated and reproducible **synthetic benchmark** for The ONE Simulator, designed to evaluate routing protocols in Delay-Tolerant and Opportunistic Networks.

The corpus is **not** built from real-world mobility traces. Mobility, traffic generation, and routing are parameterised in `.settings` files on fixed maps per family.

The corpus separates:

- base mobility scenarios (`base_scenarios/`);
- traffic profiles (TP01–TP12);
- protocol overlays;
- analysis scripts;
- generated metrics, figures, and reports.

## Corpus structure

Counts verified from `.settings` files in the repository (2026-05):

| Tree | Path | Role | Settings count |
|------|------|------|---------------:|
| Base | `scenarios/base_scenarios/` | Environmental mobility only (no Traffic Profile block) | **45** |
| Main corpus | `scenarios/corpus_v1/` | Base × 12 traffic profiles (TP01–TP12), families `01_urban`–`06_social` | **540** |
| **Active benchmark** | | | **540** |

Paper mobility bases: **45** in `base_scenarios/` + **540** with traffic profiles in `corpus_v1/`.

**Legacy note:** older naming `corpus_v2` or 720-scenario counts are **retired**.

## Environmental families (six)

| Family | Map | Wiki |
|--------|-----|------|
| `01_urban` | HelsinkiDowntown | [09-Urban-Family](09-Urban-Family) |
| `02_campus` | KumpulaCampus | [10-Campus-Family](10-Campus-Family) |
| `03_vehicles` | ManhattanMidtownGrid | [11-Vehicles-Family](11-Vehicles-Family) |
| `04_rural` | NuuksioSparseTrails | [12-Rural-Family](12-Rural-Family) |
| `05_disaster` | HelsinkiDisrupted | [13-Disaster-Family](13-Disaster-Family) |
| `06_social` | KallioCommunityCompact | [14-Social-Family](14-Social-Family) |

Each environmental family uses **one fixed map** so within-family differences reflect mobility, density, traffic profiles, and routing — not topology confounds.

## Project status

- **Paper-oriented** corpus documentation and validated map assets for six environmental families.
- **Synthetic benchmark** with reproducible WKT maps, `.settings`, and setup/analysis scripts.
- **Reproducible** from version-controlled scenarios, `scenarios/maps/wkt/`, and documented commands (see [Installation](03-Installation)).

## Another machine / new teammate

Quick setup on a fresh clone (full detail: [Installation — Setting up on another device](03-Installation#setting-up-on-another-device)):

1. `git clone` the repository and `cd` to the repo root (all commands below assume this directory).
2. `./compile.sh` (Java JDK on `PATH`).
3. Create `scenarios/analysis/.venv` and `pip install -r requirements.txt`.
4. `bash scenarios/setup/bootstrap_maps.sh --install` — copies WKT from git; **no OSM download required**.
5. Verify counts: **45** base + **540** corpus `.settings`; optional `python3 scenarios/setup/validate_maps.py`.
6. Smoke: `./one.sh` on one base scenario and one `corpus_v1` TP01 file.

**Simulation coverage:** **540/540** corpus scenarios are simulable after `bootstrap_maps.sh --install` and `generate_scenario_aux_routes.py --apply --install` (22 auxiliary route WKT for R2/S1/S6) — see [Installation](03-Installation#scenario-auxiliary-routes-r2--s1--s6).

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

Pages are numbered **02–14** (no duplicate prefixes). Suggested reading order:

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

### References

| # | Page | Description |
|---|------|-------------|
| — | [References](References) | Bibliography |

Reproducibility workflow: [Usage — Reproducibility notes](04-Usage#reproducibility-notes).

## Repository structure

| Path | Purpose |
|------|---------|
| `scenarios/base_scenarios/` | Base mobility scenarios without Traffic Profiles |
| `scenarios/corpus_v1/` | Main benchmark corpus with Traffic Profiles |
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
