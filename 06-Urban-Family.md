# Urban family (`01_urban`)

Dense pedestrian and commuter mobility on a single Helsinki city-centre OSM extract. Scenarios explore workday structure, bus lines, and urban density levers while holding the street graph fixed.

## Map

| Item | Value |
|------|--------|
| Name | `HelsinkiDowntown` |
| Source | OSM (EPSG:3067) |
| `worldSize` | 2093 × 1838 m |
| Main movement models | WorkingDayMovement, BusMovement |
| Status | **Paper-ready** |

![HelsinkiDowntown urban map](assets/maps/HelsinkiDowntown.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Dense urban downtown with homes, offices, meeting spots and a connected street grid |
| Mobility model compatibility | Supports `WorkingDayMovement` POI files and `BusMovement` on semantic bus routes |
| Expected DTN/OppNet behaviour | Frequent co-location at offices and along bus corridors; commute peaks from wait/speed levers |
| Main limitation | Single Finnish CBD extract; moderate road coverage % relative to `worldSize`; not globally representative |

## Base scenarios

| ID | Scenario | Objective |
|----|----------|-----------|
| U1 | CBD_Commuting | Concentrated offices, rush peaks |
| U2 | SparseUrban | Low density (fewer hosts/offices), same map |
| U3 | MicroMobility | Higher pedestrian speeds |
| U4 | CongestionHotspot | Hotspot / congestion |
| U5 | WorkdayShort | Shorter workday |
| U6 | OfficeWaitHeavyTail | Heavy-tail office waits |
| U7 | HighTimeVariance | High time variance |

U2 was renamed from `SparseSuburb` to **SparseUrban** — sparsity is a density lever, not a suburban geography change.

## Movement models

- **WorkingDayMovement (Group2):** pedestrians move between home, office, and meeting POIs on `roads.wkt` with workday timing.
- **BusMovement (Group1):** one bus host follows `A_bus.wkt` waypoints; resolved movement uses the road graph between stops.
- Both groups register `Group.routeFile = data/HelsinkiDowntown/A_bus.wkt` when `busControlSystemNr = -1` (The ONE requires a bus route for stop lookup).

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Street graph (`mapFile1`) |
| `A_homes.wkt` | Home POIs |
| `A_offices.wkt` | Office POIs |
| `A_meetingspots.wkt` | Meeting / evening POIs |
| `A_bus.wkt` | Primary bus route (settings) |
| `B_bus.wkt`, `C_bus.wkt` | Optional cross-axis / peripheral routes |

Canonical: `scenarios/maps/wkt/HelsinkiDowntown/`. Runtime: `data/HelsinkiDowntown/`.

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_downtown.py --apply --install
```

Reports: `scenarios/analysis/reports/maps/HelsinkiDowntown_final_decision.md`  
QA figures (not wiki gallery): `scenarios/analysis/figures/maps/HelsinkiDowntown_validation.png`, `.../paper/maps/HelsinkiDowntown_paper_ready.png`

**Re-simulation:** recommended after POI or bus WKT updates before publishing new urban KPIs.

## Corpus size

7 base × 12 TP = **91** settings in `base_scenarios/01_urban/` and `corpus_v1/01_urban/`.
