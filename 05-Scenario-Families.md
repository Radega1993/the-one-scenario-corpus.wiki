# Scenario families

The benchmark defines **six environmental families** (maps + mobility archetypes for the paper) plus **one separate protocol stress/control family** that is not part of the environmental corpus.

Within each environmental family, **one fixed map** holds topology constant; scenario differences come from mobility parameters, host structure, traffic profiles, and routing — not from swapping maps.

## Family index

| Family | Assigned map | Wiki page | Base scenarios | TP variants (`corpus_v1`) | Notes |
|--------|--------------|-----------|---------------:|--------------------------:|-------|
| `01_urban` | HelsinkiDowntown | [06-Urban-Family](06-Urban-Family.md) | 7 | 84 | Commuter / workday + bus |
| `02_campus` | KumpulaCampus | [07-Campus-Family](07-Campus-Family.md) | 6 | 72 | Pedestrian SPMM |
| `03_vehicles` | ManhattanMidtownGrid | [08-Vehicles-Family](08-Vehicles-Family.md) | 5 | 60 | Taxis, buses, car ownership |
| `04_rural` | NuuksioSparseTrails | [09-Rural-Family](09-Rural-Family.md) | 12 | 144 | Sparse trails, ranger patrol |
| `05_disaster` | HelsinkiDisrupted | [10-Disaster-Family](10-Disaster-Family.md) | 9 | 108 | Clusters, SPMM, emergency routes |
| `06_social` | KallioCommunityCompact | [11-Social-Family](11-Social-Family.md) | 6 | 72 | ClusterMovement + SPMM |
| `07_stress_controls` | ControlCompactGrid | [02-Maps — stress](02-Maps-and-Map-Generation.md#map-assignment-by-family) | — | — | 30 scenarios in `stress_controls/` only |

**Environmental totals:** 45 base + 540 TP = **585** settings in `base_scenarios/` + `corpus_v1/`. With stress: **615** active settings.

## Corpus layout

| Tree | Path | Role |
|------|------|------|
| Base | `scenarios/base_scenarios/{family}/` | Mobility and structure only (no TP block) |
| Main corpus | `scenarios/corpus_v1/{family}/` | Base × 12 traffic profiles (TP01–TP12) |
| Stress lab | `scenarios/stress_controls/` | Protocol stress on `ControlCompactGrid` |

## Related documentation

- **Maps and WKT policy:** [02-Maps-and-Map-Generation](02-Maps-and-Map-Generation.md)
- **Traffic profiles:** [Traffic Profiles](Traffic-Profiles) (TP01–TP12)

## Paper-ready status

All six environmental maps are **paper-ready** (validated WKT, settings audit, family wiki pages). `ControlCompactGrid` is documented for protocol stress only and is **not** an environmental scenario family in the paper.
