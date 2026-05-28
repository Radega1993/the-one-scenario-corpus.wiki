[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Vehicles family (`03_vehicles`)

Vehicle-centric mobility on a single Midtown Manhattan OSM grid extract.

## Role in the benchmark

The vehicles family models **road-constrained carriers**: taxis (`MapRouteMovement`), buses on orthogonal routes, and optional car-ownership workday subsets. It targets **structured corridor mobility** and faster encounter dynamics on a grid-like drive network.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `03_vehicles` |
| Map | `ManhattanMidtownGrid` |
| Map type | OSM urban grid / vehicle-oriented |
| `worldSize` | 2500 × 2366 m |
| Main movement models | MapRouteMovement, BusMovement, WorkingDayMovement |
| Corpus role | Environmental corpus |

![Manhattan Midtown grid](../../assets/maps/ManhattanMidtownGrid.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Regular urban grid for vehicle routing |
| Mobility compatibility | Route-based taxis/buses; POI workday in V4/V5 |
| Expected DTN/OppNet behaviour | Repeated corridor contacts; axis-separated A/B routes |
| Main limitation | Single US grid; figure rotation is display-only |

## Base scenarios

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| V1 | TaxiLow | Few taxis, high speed |
| V2 | TaxiHigh | Many taxis |
| V3 | BusOnlyCarriers | Two bus groups on A/B vehicle routes |
| V4 | CarOwnership_0 | WDM, no cars, POIs |
| V5 | CarOwnership_100 | WDM, full car ownership, POIs |

## Movement models

- **MapRouteMovement:** taxis on `A_vehicle_route.wkt`.
- **BusMovement:** V3 on `A_vehicle_route.wkt` / `B_vehicle_route.wkt`.
- **WorkingDayMovement:** V4/V5 with POI files.

Bus and taxi groups use `A_vehicle_route.wkt` and `B_vehicle_route.wkt` (not separate `A_bus.wkt` filenames).

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Drive network |
| `A_vehicle_route.wkt`, `B_vehicle_route.wkt` | Vehicle waypoints |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | V4/V5 POIs |

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/03_vehicles/` — 5 scenarios.
- **Corpus:** `scenarios/corpus_v1/03_vehicles/` — × 12 TP → **60** files.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_manhattan_midtown.py --apply --install
```

Report: `scenarios/analysis/reports/maps/ManhattanMidtownGrid_final_decision.md`

## Notes for the paper

The vehicle family uses one OSM Midtown grid for all scenarios. It separates **route-following vehicular mobility** from pedestrian urban and campus families, enabling comparison of grid-constrained DTN behaviour under identical topology.

## Corpus size

5 base + 60 TP = **65** settings total.
