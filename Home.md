# The ONE Synthetic DTN/OppNet Benchmark — Wiki

Synthetic benchmark for **The ONE Simulator**: fixed maps, scenario families, twelve traffic profiles (TP01–TP12), protocol overlays, and analysis pipeline for paper-ready evaluation.

## Corpus inventory (verified `.settings` files)

| Layer | Path | Count |
|-------|------|------:|
| Base scenarios (no TP) | `scenarios/base_scenarios/` | 45 |
| Environmental corpus | `scenarios/corpus_v1/` | 540 |
| Stress / control | `scenarios/stress_controls/` | 30 |
| **Total** | | **615** |

**Families:** six **environmental** families (`01_urban` … `06_social`) plus one **stress/control** family (`07_stress_controls` on `ControlCompactGrid`). Each environmental base × 12 TPs → 540; stress uses 15 bases × TP01 + TP10 → 30.

**Simulation runs (paper core):** 540 environmental + 30 stress = **570** paired with routing overlays when benchmarking protocols.

## Wiki sections (18)

| # | Section | Page |
|---|---------|------|
| 01 | Research goal & scope | [01-research-goal-and-scope/README.md](01-research-goal-and-scope/README.md) |
| 02 | Benchmark methodology | [02-benchmark-methodology/README.md](02-benchmark-methodology/README.md) |
| 03 | Installation | [03-installation/README.md](03-installation/README.md) |
| 04 | Repository structure | [04-repository-structure/README.md](04-repository-structure/README.md) |
| 05 | Maps & map generation | [05-maps-and-map-generation/README.md](05-maps-and-map-generation/README.md) |
| 06 | Scenario families | [06-scenario-families/README.md](06-scenario-families/README.md) |
| 07 | Traffic profiles | [07-traffic-profiles/README.md](07-traffic-profiles/README.md) |
| 08 | Running simulations | [08-running-simulations/README.md](08-running-simulations/README.md) |
| 09 | Protocol benchmarking | [09-protocol-benchmarking/README.md](09-protocol-benchmarking/README.md) |
| 10 | Output metrics & KPIs | [10-output-metrics-and-kpis/README.md](10-output-metrics-and-kpis/README.md) |
| 11 | Message analysis window policy | [11-message-analysis-window-policy/README.md](11-message-analysis-window-policy/README.md) |
| 12 | Spatial occupancy & useful sim time | [12-spatial-occupancy-and-useful-simulation-time/README.md](12-spatial-occupancy-and-useful-simulation-time/README.md) |
| 13 | Corpus diversity validation | [13-corpus-diversity-validation/README.md](13-corpus-diversity-validation/README.md) |
| 14 | Figures & tables | [14-figures-and-tables/README.md](14-figures-and-tables/README.md) |
| 15 | Reproducibility checklist | [15-reproducibility-checklist/README.md](15-reproducibility-checklist/README.md) |
| 16 | Known limitations | [16-known-limitations/README.md](16-known-limitations/README.md) |
| 17 | References | [17-references/README.md](17-references/README.md) |
| 18 | Changelog & freeze status | [18-changelog-freeze-status/README.md](18-changelog-freeze-status/README.md) |

## Scenario families (quick links)

| Family | Wiki | Corpus folder |
|--------|------|---------------|
| Urban | [01-urban](06-scenario-families/01-urban.md) | `01_urban` |
| Campus | [02-campus](06-scenario-families/02-campus.md) | `02_campus` |
| Vehicles | [03-vehicles](06-scenario-families/03-vehicles.md) | `03_vehicles` |
| Rural | [04-rural](06-scenario-families/04-rural.md) | `04_rural` |
| Disaster | [05-disaster](06-scenario-families/05-disaster.md) | `05_disaster` |
| Social | [06-social](06-scenario-families/06-social.md) | `06_social` |
| Stress / controls | [07-stress](06-scenario-families/07-stress-scenarios.md) | `07_stress_controls` |

## Maps

Seven paper-ready map assets: [05 — Maps & map generation](05-maps-and-map-generation/README.md) · `assets/maps/` (7 PNG).

## Quick start

- [Installation](03-installation/README.md)
- [Running simulations](08-running-simulations/README.md)
- [Traffic profiles](07-traffic-profiles/README.md)
- [Protocol benchmarking](09-protocol-benchmarking/README.md)
- [Reproducibility](15-reproducibility-checklist/README.md)

## Scope

This wiki documents the **paper benchmark** (synthetic mobility + traffic, not real traces). Environmental diversity lives in `corpus_v1`; deliberate overload and parameter extremes live in `stress_controls` and aggressive TPs (especially TP10), documented separately from ambient families.
