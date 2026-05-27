# Scenario families

**Status:** draft | **Updated:** 2026-05-27 14:14 UTC

## Purpose

Taxonomy of scenario bases: 45 environmental + 15 stress/control.

## Relevant data and paths

| Family | Bases | Role |
|--------|------:|------|
| 01_urban | 7 | WDM / Helsinki (U2/U4 Manhattan) |
| 02_campus | 6 | RWP / LinearMovement, compact world |
| 03_vehicles | 5 | MapRoute, bus carriers |
| 04_rural | 12 | Sparse RWP, clusters, extremes |
| 05_disaster | 9 | Post-disaster mobility patterns |
| 06_social | 6 | Communities, mixing |
| 07_stress_controls | 15 | Stress/control laboratory — lives under `stress_controls/` (not in `corpus_v1/`) |

**Benchmark splits** (`manifest_revision.csv`):
- **main:** TP01–TP08 on viable bases
- **stress:** TP09–TP11, TP04–TP06 on load, all 07_stress_controls
- **control:** TP12 partition, R1/R11 extremes

## Methodological interpretation

Families cover distinct mobility regimes. Environmental families (01–06) contribute **45** bases × active TP assignments → **540** runs in `corpus_v1/`. Family **07_stress_controls** contributes **15** bases × {TP01, TP10} → **30** runs in `stress_controls/`.

## Current status

60 unique scenario bases in the combined paper benchmark (45 + 15 stress).

## Pending items

Finalize main benchmark base list (~40–45) for protocol comparison subset.

## Internal links

[05-Traffic-Profiles](05-Traffic-Profiles), [06-Feature-Space](06-Feature-Space)

## Paper usage

Methods — scenario design table.
