# Vehicles family (`03_vehicles`)

Vehicle-centric mobility on a single Midtown Manhattan OSM grid extract.

## Map

| Item | Value |
|------|--------|
| Name | `ManhattanMidtownGrid` |
| Source | OSM (EPSG:32618, drive network) |
| `worldSize` | 2500 × 2366 m |
| Movement | MapRouteMovement, BusMovement, WorkingDayMovement + bus |
| Status | **Paper-ready** |

![Manhattan Midtown grid](assets/maps/ManhattanMidtownGrid.png)

## Base scenarios

| ID | Name | Role |
|----|------|------|
| V1 | TaxiLow | Few taxis (`MapRouteMovement`), high speed |
| V2 | TaxiHigh | Many taxis |
| V3 | BusOnlyCarriers | Two `BusMovement` groups on A/B routes |
| V4 | CarOwnership_0 | WDM, no private cars, POI files |
| V5 | CarOwnership_100 | WDM, full car ownership, POI files |

## Vehicle routes

| File | Axis | Used by |
|------|------|---------|
| `A_vehicle_route.wkt` | N–S dominant | V1–V5 (`Group1` / default `Group.routeFile`) |
| `B_vehicle_route.wkt` | E–W dominant | V3 `Group2` only |

Legacy `A_bus.wkt` / `B_bus.wkt` are **not** on disk; settings reference `*_vehicle_route.wkt` only.

## Visual note

The sim-frame transform can tilt the grid in figures; street topology is unchanged.

## Validation

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_manhattan_midtown.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps ManhattanMidtownGrid --validation
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps ManhattanMidtownGrid --paper-ready
```

Reports: `scenarios/analysis/reports/maps/ManhattanMidtownGrid_final_decision.md`

## Corpus size

5 base × 12 TP + V3 dual-route variants = **65** settings in `corpus_v1/03_vehicles/` and `base_scenarios/03_vehicles/`.
