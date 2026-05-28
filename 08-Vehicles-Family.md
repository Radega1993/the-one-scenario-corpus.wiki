# Vehicles family (`03_vehicles`)

Vehicle-centric mobility on a single Midtown Manhattan OSM grid extract. Scenarios combine taxis, buses, and optional car-ownership workday subsets on a drive-oriented network.

## Map

| Item | Value |
|------|--------|
| Name | `ManhattanMidtownGrid` |
| Source | OSM (EPSG:32618, drive network) |
| `worldSize` | 2500 × 2366 m |
| Main movement models | MapRouteMovement, BusMovement, WorkingDayMovement |
| Status | **Paper-ready** |

![Manhattan Midtown grid](assets/maps/ManhattanMidtownGrid.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Regular urban grid suited to vehicle routing and corridor mobility |
| Mobility model compatibility | `MapRouteMovement` and `BusMovement` on semantic vehicle routes; WDM + POIs for car-ownership subsets |
| Expected DTN/OppNet behaviour | Route-following carriers create structured encounter patterns; grid axes support A/B route separation |
| Main limitation | Single US bbox; sim-frame rotation can tilt the grid in figures without changing topology |

## Base scenarios

| ID | Scenario | Objective |
|----|----------|-----------|
| V1 | TaxiLow | Few taxis, high speed |
| V2 | TaxiHigh | Many taxis |
| V3 | BusOnlyCarriers | Two `BusMovement` groups on A/B vehicle routes |
| V4 | CarOwnership_0 | WorkingDayMovement, no private cars, POI files |
| V5 | CarOwnership_100 | WorkingDayMovement, full car ownership, POI files |

## Movement models

- **MapRouteMovement:** taxi hosts follow `A_vehicle_route.wkt` (and related) waypoints on the drive graph.
- **BusMovement:** bus groups on `A_vehicle_route.wkt` / `B_vehicle_route.wkt` (V3).
- **WorkingDayMovement:** pedestrian groups with POI files in V4/V5.

**Legacy / retired:** `A_bus.wkt` / `B_bus.wkt` are not on disk; settings reference `A_vehicle_route.wkt` and `B_vehicle_route.wkt` only.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Drive network |
| `A_vehicle_route.wkt` | N–S dominant route (V1–V5) |
| `B_vehicle_route.wkt` | E–W dominant route (V3 Group2) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POIs for V4/V5 |

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_manhattan_midtown.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps ManhattanMidtownGrid --validation
```

Reports: `scenarios/analysis/reports/maps/ManhattanMidtownGrid_final_decision.md`

## Corpus size

5 base × 12 TP = **60** in `corpus_v1/03_vehicles/` plus 5 base files = **65** total vehicle settings.
