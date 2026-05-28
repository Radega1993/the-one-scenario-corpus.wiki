[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Rural family (`04_rural`)

Sparse trail mobility on a single Nuuksio National Park OSM extract.

## Role in the benchmark

The rural family models **low-density trail networks**: sparse SPMM, cluster “villages”, wildlife dispersion, and ranger patrol routes. It targets **low contact opportunities**, long delays, and partitions — as expected outcomes, not errors.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `04_rural` |
| Map | `NuuksioSparseTrails` |
| Map type | OSM sparse trail network |
| `worldSize` | 2848 × 2945 m |
| Main movement models | ShortestPathMapBasedMovement, ClusterMovement, MapRouteMovement |
| Corpus role | Environmental corpus |

![Nuuksio sparse trails](../../assets/maps/NuuksioSparseTrails.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Sparse forest trails, large `worldSize`, low coverage |
| Mobility compatibility | SPMM, clusters, MapRoute patrol |
| Expected DTN/OppNet behaviour | Low delivery and encounter rates by design |
| Main limitation | Single park extract; heatmaps may look sparse |

## Methodological note

Low spatial coverage, low encounter rates, and low delivery ratios are **expected** in this family.

## Base scenarios

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| R1 | Rural_SparseSPMM | Few hosts on trails |
| R2 | VillagesTrails | Three cluster villages |
| R3 | WildlifeTracking | Dispersed nodes |
| R4 | ParkRangers | MapRoute on `A_ranger_patrol.wkt` |
| R5 | MountainRescue | Rescue SPMM |
| R6–R12 | Controls | Range, buffer, speed extremes |

## Movement models

- **SPMM:** trail walking (R1, R5, controls).
- **ClusterMovement:** R2 villages.
- **MapRouteMovement:** R4 ranger patrol.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Trail graph |
| `A_ranger_patrol.wkt` | R4 `routeFile` |
| POI layers | Where referenced |

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/04_rural/` — 12 scenarios.
- **Corpus:** `scenarios/corpus_v1/04_rural/` — × 12 TP → **144** files.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_nuuksio_sparse_trails.py --apply --install
```

Report: `scenarios/analysis/reports/maps/NuuksioSparseTrails_final_decision.md`

## Notes for the paper

The rural family uses a sparse OSM trail map to represent **challenging DTN conditions** with infrequent contacts. Low KPIs should be interpreted as structural properties of sparse mobility, not misconfiguration.

## Corpus size

12 base × 12 TP = **156** settings.
