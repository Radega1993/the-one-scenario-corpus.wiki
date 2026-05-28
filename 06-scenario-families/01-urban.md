[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Urban family (`01_urban`)

Dense pedestrian and commuter mobility on a single Helsinki city-centre OSM extract.

## Role in the benchmark

The urban family models **commuter-like mobility** in a dense downtown: homes, offices, meeting spots, and a bus line on a fixed street graph. It targets moderate-to-high contact opportunities, congestion along corridors, and workday timing structure — without swapping maps between urban scenarios.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `01_urban` |
| Map | `HelsinkiDowntown` |
| Map type | OSM urban downtown |
| `worldSize` | 2093 × 1838 m |
| Main movement models | WorkingDayMovement, BusMovement |
| Corpus role | Environmental corpus (`base_scenarios/` + `corpus_v1/`) |

![HelsinkiDowntown urban map](../../assets/maps/HelsinkiDowntown.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Dense urban downtown with homes, offices, meeting spots and connected streets |
| Mobility compatibility | `WorkingDayMovement` POIs and `BusMovement` on `A_bus.wkt` |
| Expected DTN/OppNet behaviour | Frequent co-location at offices and bus corridors; rush peaks from wait/speed levers |
| Main limitation | Single Finnish CBD extract; not globally representative |

## Base scenarios

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| U1 | CBD_Commuting | Concentrated offices, rush peaks |
| U2 | SparseUrban | Low density on same map |
| U3 | MicroMobility | Higher pedestrian speeds |
| U4 | CongestionHotspot | Hotspot / congestion |
| U5 | WorkdayShort | Shorter workday |
| U6 | OfficeWaitHeavyTail | Heavy-tail office waits |
| U7 | HighTimeVariance | High time variance |

U2 was renamed from `SparseSuburb` to **SparseUrban** — sparsity is a parameter lever, not a map change.

## Movement models

- **WorkingDayMovement:** pedestrians between home, office, and meeting POIs on `roads.wkt`.
- **BusMovement:** bus host on `A_bus.wkt`; resolved paths follow the road graph.
- `Group.routeFile = data/HelsinkiDowntown/A_bus.wkt` when `busControlSystemNr = -1` (The ONE stop lookup requirement).

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Street graph (`mapFile1`) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POIs |
| `A_bus.wkt` | Primary bus route (in settings) |
| `B_bus.wkt`, `C_bus.wkt` | Optional extra routes |

Canonical: `scenarios/maps/wkt/HelsinkiDowntown/`. Runtime: `data/HelsinkiDowntown/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/01_urban/` — 7 scenarios without TP `Events*` blocks.
- **Corpus:** `scenarios/corpus_v1/01_urban/` — each base × 12 profiles (TP01–TP12) → **84** files.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_downtown.py --apply --install
```

Report: `scenarios/analysis/reports/maps/HelsinkiDowntown_final_decision.md`  
QA figures: `scenarios/analysis/figures/maps/HelsinkiDowntown_validation.png`

## Notes for the paper

The urban family uses a single OSM downtown extract (`HelsinkiDowntown`) for all scenarios. Within-family variation is driven by mobility and traffic parameters, not map changes. This supports commuter-like DTN evaluation with realistic POI structure and public-transit waypoints while holding street topology fixed.

## Corpus size

7 base × 12 TP = **91** settings in `base_scenarios/01_urban/` and `corpus_v1/01_urban/`.
