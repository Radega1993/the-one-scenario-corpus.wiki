# Scenario families

**Status:** draft | **Updated:** 2026-05-24 10:28 UTC

## Purpose

Taxonomy of the 60 scenario bases across 7 families.

## Relevant data and paths

| Family | Bases | Role |
|--------|------:|------|
| 01_urban | 7 | WDM / Helsinki (U2/U4 Manhattan) |
| 02_campus | 6 | RWP / LinearMovement, compact world |
| 03_vehicles | 5 | MapRoute, bus carriers |
| 04_rural | 12 | Sparse RWP, clusters, extremes |
| 05_disaster | 9 | Post-disaster mobility patterns |
| 06_social | 6 | Communities, mixing |
| 07_stress_controls | 15 | Traffic-pattern laboratory (stress) |

**Benchmark splits** (`manifest_revision.csv`):
- **main:** TP01–TP08 on viable bases
- **stress:** TP09–TP11, TP04–TP06 on load, all 07_stress_controls
- **control:** TP12 partition, R1/R11 extremes

## Methodological interpretation

Families cover distinct mobility regimes (urban WDM, campus RWP, vehicles, rural sparse, disaster, social clusters, traffic lab). Each base is crossed with all 12 TPs → 720 total scenarios (e.g. 01_urban: 7 bases × 12 TP = 84).

## Current status

60 bases documented; family structure mirrors corpus_v1 layout.

## Pending items

Finalize main benchmark base list (~40–45) for protocol comparison subset.

## Internal links

[04-Traffic-Profiles](04-Traffic-Profiles), [05-Feature-Space](05-Feature-Space)

## Paper usage

Methods — scenario design table.
