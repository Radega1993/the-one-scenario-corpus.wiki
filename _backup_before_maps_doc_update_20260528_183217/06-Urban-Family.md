# Urban family (`01_urban`)

Dense pedestrian and commuter mobility on a single Helsinki city-centre map.

## Map

| Item | Value |
|------|--------|
| Name | `HelsinkiDowntown` |
| Source | OSM (EPSG:3067) |
| `worldSize` | 2093 × 1838 m |
| Roads | `data/HelsinkiDowntown/roads.wkt` |
| Status | **Paper-ready** (see `scenarios/analysis/reports/maps/HelsinkiDowntown_final_decision.md`) |

![HelsinkiDowntown urban map](assets/maps/HelsinkiDowntown.png)

*Solid lines: bus routes resolved on the road graph. Dotted lines: stop order. Blue: streets. Dots: POIs.*

## Base scenarios (U1–U7)

| ID | Scenario | Mobility focus |
|----|----------|----------------|
| U1 | CBD_Commuting | Concentrated offices, rush peaks |
| U2 | SparseUrban | Low density (fewer hosts/offices), same map |
| U3 | MicroMobility | Higher pedestrian speeds |
| U4 | CongestionHotspot | Hotspot / congestion |
| U5 | WorkdayShort | Shorter workday |
| U6 | OfficeWaitHeavyTail | Heavy-tail office waits |
| U7 | HighTimeVariance | High time variance |

U2 was renamed from `SparseSuburb` to **SparseUrban** because the geographic extract is downtown; sparsity is a density lever, not a suburban area.

## Movement models

Typical two-group layout:

1. **Group1 — BusMovement:** one bus host on `A_bus.wkt`.
2. **Group2 — WorkingDayMovement:** pedestrians with homes, offices, meeting spots.

Both pedestrian and default group set `Group.routeFile = data/HelsinkiDowntown/A_bus.wkt` when `busControlSystemNr = -1` (The ONE requires a registered bus route for stop lookup).

## WKT assets

| File | Role |
|------|------|
| `A_homes.wkt` | Home POIs |
| `A_offices.wkt` | Office POIs |
| `A_meetingspots.wkt` | Evening / meeting POIs |
| `A_bus.wkt` | Primary bus route (settings) |
| `B_bus.wkt` | Cross-axis route (optional) |
| `C_bus.wkt` | Peripheral loop (optional) |

Canonical sources: `scenarios/maps/wkt/HelsinkiDowntown/`. Runtime: `data/HelsinkiDowntown/`.

## Figures

| Purpose | Path |
|---------|------|
| Paper | `scenarios/analysis/figures/paper/maps/HelsinkiDowntown_paper_ready.png` |
| Validation | `scenarios/analysis/figures/maps/HelsinkiDowntown_validation.png` |

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_downtown.py --apply --install
```

Reports under `scenarios/analysis/reports/maps/HelsinkiDowntown_*.md` and data under `scenarios/analysis/data/maps/`.

**Re-simulation:** recommended after POI/bus WKT updates before publishing new urban KPIs.

## Corpus size

- 7 base scenarios in `base_scenarios/01_urban/`
- 84 TP variants in `corpus_v1/01_urban/` (7 × 12)
