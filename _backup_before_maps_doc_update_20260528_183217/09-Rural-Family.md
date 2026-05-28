# Rural family (`04_rural`)

Sparse trail mobility on a single Nuuksio National Park OSM extract.

## Map

| Item | Value |
|------|--------|
| Name | `NuuksioSparseTrails` |
| Source | OSM (EPSG:3067, trail network) |
| `worldSize` | 2848 × 2945 m |
| Movement | SPMM, ClusterMovement, MapRouteMovement (ranger patrol) |
| Status | **Paper-ready** |

![Nuuksio sparse trails](assets/maps/NuuksioSparseTrails.png)

## Methodological note

NuuksioSparseTrails is used as a sparse rural trail map. Low spatial coverage, low encounter rates, and low delivery ratios are **expected outcomes** in this family and should not be interpreted as configuration errors by default.

## Base scenarios

| ID | Category | Role |
|----|----------|------|
| R1 Rural_SparseSPMM | realistic | Few hosts, SPMM on trails (renamed from RandomWaypoint) |
| R2 VillagesTrails | realistic | Three cluster “villages” |
| R3 WildlifeTracking | realistic | Dispersed wildlife/sensor nodes |
| R4 ParkRangers | realistic | MapRoute on `A_ranger_patrol.wkt` (anchor scenario) |
| R5 MountainRescue | realistic | Mountain rescue SPMM |
| R6 SparseLongRange | control | Long transmit range |
| R7 SparseTinyBuffer | control | Minimal buffer |
| R8 IntermittentPower | realistic | Intermittent connectivity |
| R9 ExtremeRange_200m | control | 200 m range |
| R10 TinyRange_5m | control | 5 m range |
| R11 SpeedExtremeLow | control | Very low speed |
| R12 SpeedExtremeHigh | control | Very high speed |

## Ranger patrol route

`A_ranger_patrol.wkt` — waypoints on trails; solid line in figures = resolved path on `roads.wkt`, dotted = stop order. Legacy `A_bus.wkt` is not used.

## Validation

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_nuuksio_sparse_trails.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps NuuksioSparseTrails --validation
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps NuuksioSparseTrails --paper-ready
```

Reports: `scenarios/analysis/reports/maps/NuuksioSparseTrails_final_decision.md`

## Corpus size

12 base × 12 TP = **156** settings in `corpus_v1/04_rural/` and `base_scenarios/04_rural/`.
