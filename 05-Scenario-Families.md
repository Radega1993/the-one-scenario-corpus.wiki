# Scenario families

The benchmark for **this project phase** defines **six environmental families** only. All paper simulations and diversity/correlation analysis use `corpus_v1/` (**540** scenarios).

See also: [Maps](02-Maps-and-Map-Generation) · [Installation](03-Installation) · [Usage](04-Usage) · [Traffic Profiles](06-Traffic-Profiles)

## Family index

| Family | Page | Map | Main purpose |
|--------|------|-----|--------------|
| `01_urban` | [09-Urban-Family](09-Urban-Family.md) | HelsinkiDowntown | Urban commuter and city-centre mobility |
| `02_campus` | [10-Campus-Family](10-Campus-Family.md) | KumpulaCampus | Campus mobility and local repeated encounters |
| `03_vehicles` | [11-Vehicles-Family](11-Vehicles-Family.md) | ManhattanMidtownGrid | Vehicle, taxi, bus and route-based mobility |
| `04_rural` | [12-Rural-Family](12-Rural-Family.md) | NuuksioSparseTrails | Sparse rural / trail mobility |
| `05_disaster` | [13-Disaster-Family](13-Disaster-Family.md) | HelsinkiDisrupted | Disrupted emergency / rescue mobility |
| `06_social` | [14-Social-Family](14-Social-Family.md) | KallioCommunityCompact | Social / community clustered mobility |

### Scenario counts (verified)

| Family | Base (`base_scenarios/`) | TP variants (`corpus_v1/`) |
|--------|-------------------------:|---------------------------:|
| `01_urban` | 7 | 84 |
| `02_campus` | 6 | 72 |
| `03_vehicles` | 5 | 60 |
| `04_rural` | 12 | 144 |
| `05_disaster` | 9 | 108 |
| `06_social` | 6 | 72 |
| **Total (active)** | **45** | **540** |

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

## Paper-ready status

All six environmental maps are **paper-ready** (validated WKT, settings audit, family wiki pages).
