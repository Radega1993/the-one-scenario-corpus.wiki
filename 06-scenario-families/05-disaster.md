[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Disaster family (`05_disaster`)

Degraded urban mobility on a single HelsinkiDisrupted OSM extract (Kalasatama / Sörnäinen).

## Role in the benchmark

The disaster family models **disrupted urban response**: shelter clusters, partitions, emergency UAV routes, mule bridges, and critical TTL controls. It targets **constrained mobility**, hotspots, and low connectivity as methodological outcomes.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `05_disaster` |
| Map | `HelsinkiDisrupted` |
| Map type | OSM industrial / disrupted urban area |
| `worldSize` | 2067 × 2206 m |
| Main movement models | ShortestPathMapBasedMovement, ClusterMovement, MapRouteMovement |
| Corpus role | Environmental corpus |

![Helsinki disrupted map](../../assets/maps/HelsinkiDisrupted.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Industrial / harbour fabric, partial connectivity |
| Mobility compatibility | Clusters, SPMM civilians, MapRoute UAV |
| Expected DTN/OppNet behaviour | Partitioning, low delivery, latency spikes |
| Main limitation | Synthetic disaster narrative, not post-disaster survey |

## Methodological note

Low delivery, high latency, and partitioning can be **expected outcomes** and should not be read as map errors by default.

## Base scenarios

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| D1 | ShelterHotspots_Clusters | Shelter clusters |
| D2 | PartitionedCity | Partition + SPMM mule |
| D3 | AftershockErratic | Erratic SPMM |
| D4 | MedicalTriage | Two-class triage |
| D5 | UAVMule | UAV route + SPMM civilians |
| D6 | CriticalTTL | Short TTL window |
| D7 | TrafficStorm | High load control |
| D8 | InfrastructureReturns | Cluster return |
| D9 | ExtremeTTL | 1 min TTL control |

## Movement models

- **ClusterMovement:** D1, D8 shelters.
- **SPMM:** civilians, mules, erratic movement (D5 Group1 = SPMM).
- **MapRouteMovement:** D5 UAV on `A_emergency_route.wkt`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Urban graph |
| `A_emergency_route.wkt` | D5 UAV waypoints |
| `B_mule_route.wkt` | Figure asset (D2 SPMM without `routeFile`) |
| POI layers | As referenced |

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/05_disaster/` — 9 scenarios.
- **Corpus:** `scenarios/corpus_v1/05_disaster/` — × 12 TP → **108** files.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_disrupted.py --apply --install
```

Report: `scenarios/analysis/reports/maps/HelsinkiDisrupted_final_decision.md`

## Notes for the paper

The disaster family uses one degraded urban OSM extract for all scenarios. It supports evaluation under **emergency mobility narratives** while holding map topology fixed; poor connectivity in partition/TTL scenarios is an intended stress dimension.

## Corpus size

9 base × 12 TP = **117** settings.
