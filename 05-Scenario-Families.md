# Scenario families

The benchmark defines **six environmental families** for the paper plus **one separate protocol stress/control family** (`07_stress_controls`). Stress scenarios are **not** part of the environmental corpus in `corpus_v1/`.

See also: [Maps](02-Maps-and-Map-Generation) · [Installation](03-Installation) · [Usage](04-Usage) · [Traffic Profiles](06-Traffic-Profiles)

## Family index

| Family | Page | Map | Main purpose | Corpus role |
|--------|------|-----|--------------|-------------|
| `01_urban` | [09-Urban-Family](09-Urban-Family.md) | HelsinkiDowntown | Urban commuter and city-centre mobility | Environmental corpus |
| `02_campus` | [10-Campus-Family](10-Campus-Family.md) | KumpulaCampus | Campus mobility and local repeated encounters | Environmental corpus |
| `03_vehicles` | [11-Vehicles-Family](11-Vehicles-Family.md) | ManhattanMidtownGrid | Vehicle, taxi, bus and route-based mobility | Environmental corpus |
| `04_rural` | [12-Rural-Family](12-Rural-Family.md) | NuuksioSparseTrails | Sparse rural / trail mobility | Environmental corpus |
| `05_disaster` | [13-Disaster-Family](13-Disaster-Family.md) | HelsinkiDisrupted | Disrupted emergency / rescue mobility | Environmental corpus |
| `06_social` | [14-Social-Family](14-Social-Family.md) | KallioCommunityCompact | Social / community clustered mobility | Environmental corpus |
| `07_stress_controls` | [15-Stress-Controls-Family](15-Stress-Controls-Family.md) | ControlCompactGrid | Protocol stress and control cases | **Stress / control only** |

### Scenario counts (verified)

| Family | Base (`base_scenarios/`) | TP variants (`corpus_v1/`) |
|--------|-------------------------:|---------------------------:|
| `01_urban` | 7 | 84 |
| `02_campus` | 6 | 72 |
| `03_vehicles` | 5 | 60 |
| `04_rural` | 12 | 144 |
| `05_disaster` | 9 | 108 |
| `06_social` | 6 | 72 |
| **Environmental subtotal** | **45** | **540** |
| `07_stress_controls` (`stress_controls/` only) | — | **30** |

**Total active settings:** 615 (585 environmental + 30 stress).

## What stays constant within a family

- **Map** (`MapBasedMovement.mapFile1` → one `roads.wkt` per family).
- **Environmental archetype** (urban, campus, vehicle grid, rural trail, disaster, social).
- **Narrative intent** of the base scenario design (e.g. sparse urban vs CBD commuting — still on the same map).

## What varies within a family

- Number of hosts and host groups.
- Movement model parameters (speed, wait time, cluster geometry).
- Traffic Profiles (TP01–TP12) in `corpus_v1/`.
- Routing protocol overlays (in analysis / experiment phases).
- Buffers, TTL, interface range, and report configuration.

Between families, differences additionally include **map topology** and **movement model families** (e.g. WorkingDayMovement vs ClusterMovement).

## Corpus layout

| Tree | Path | Role |
|------|------|------|
| Base | `scenarios/base_scenarios/{family}/` | Mobility and structure only (no `Events*` TP block) |
| Main corpus | `scenarios/corpus_v1/{family}/` | Base × 12 traffic profiles (TP01–TP12) |
| Stress lab | `scenarios/stress_controls/` | Protocol stress on `ControlCompactGrid` |

## Paper-ready status

All six environmental maps are **paper-ready** (validated WKT, settings audit, family wiki pages). `ControlCompactGrid` is documented for protocol stress only and is **not** an environmental scenario family in the paper.
