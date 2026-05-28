# Rural family (`04_rural`)

Sparse trail mobility on a single Nuuksio National Park OSM extract. Scenarios target low contact density, wildlife-style dispersion, ranger patrol routes, and rural control extremes.

## Map

| Item | Value |
|------|--------|
| Name | `NuuksioSparseTrails` |
| Source | OSM (EPSG:3067, trail network) |
| `worldSize` | 2848 × 2945 m |
| Main movement models | ShortestPathMapBasedMovement, ClusterMovement, MapRouteMovement |
| Status | **Paper-ready** |

![Nuuksio sparse trails](assets/maps/NuuksioSparseTrails.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Sparse forest trail network with large `worldSize` and low road coverage |
| Mobility model compatibility | SPMM on trails, cluster “villages”, and `MapRouteMovement` on ranger patrol waypoints |
| Expected DTN/OppNet behaviour | Low encounter rates and delivery ratios are **expected**, not configuration errors |
| Main limitation | Single Finnish park extract; very low coverage % can look “empty” in occupancy heatmaps |

## Methodological note

NuuksioSparseTrails is used as a sparse rural trail map. Low spatial coverage, low encounter rates, and low delivery ratios are expected outcomes in this family and should not be interpreted as configuration errors by default.

## Base scenarios

| ID | Category | Objective |
|----|----------|-----------|
| R1 | realistic | Few hosts, SPMM on trails (**renamed from legacy RandomWaypoint** → `R1_Rural_SparseSPMM`) |
| R2 | realistic | Three cluster “villages” |
| R3 | realistic | Dispersed wildlife/sensor nodes |
| R4 | realistic | MapRoute on `A_ranger_patrol.wkt` (anchor scenario) |
| R5 | realistic | Mountain rescue SPMM |
| R6 | control | Long transmit range |
| R7 | control | Minimal buffer |
| R8 | realistic | Intermittent connectivity |
| R9 | control | 200 m range |
| R10 | control | 5 m range |
| R11 | control | Very low speed |
| R12 | control | Very high speed |

## Movement models

- **ShortestPathMapBasedMovement:** trail walking with sparse hosts (R1, R5, controls).
- **ClusterMovement:** village-style clusters (R2).
- **MapRouteMovement:** ranger patrol on `A_ranger_patrol.wkt` (R4).

**Legacy / retired:** `A_bus.wkt` is not used; patrol route is `A_ranger_patrol.wkt`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Trail graph |
| `A_ranger_patrol.wkt` | Ranger patrol waypoints (R4 `routeFile`) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POI layers where referenced |

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_nuuksio_sparse_trails.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps NuuksioSparseTrails --validation
```

Reports: `scenarios/analysis/reports/maps/NuuksioSparseTrails_final_decision.md`

## Corpus size

12 base × 12 TP = **156** settings in `base_scenarios/04_rural/` and `corpus_v1/04_rural/`.
