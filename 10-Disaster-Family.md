# Disaster family (`05_disaster`)

Degraded urban mobility on a single HelsinkiDisrupted OSM extract (Kalasatama / Sörnäinen). Scenarios model shelters, partitions, emergency routes, and critical TTL controls on constrained industrial fabric.

## Map

| Item | Value |
|------|--------|
| Name | `HelsinkiDisrupted` |
| Source | OSM (EPSG:3067) |
| `worldSize` | 2067 × 2206 m |
| Main movement models | ShortestPathMapBasedMovement, ClusterMovement, MapRouteMovement |
| Status | **Paper-ready** |

![Helsinki disrupted map](assets/maps/HelsinkiDisrupted.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Industrial / harbour urban fabric with partial connectivity suitable for disruption narratives |
| Mobility model compatibility | Clusters for shelters, SPMM civilians/mules, MapRouteMovement for UAV/emergency waypoints |
| Expected DTN/OppNet behaviour | Low delivery, latency spikes, and partitioning can be **methodological outcomes** (especially D2, D6, D9) |
| Main limitation | Map is not a post-disaster survey; disaster story is encoded in scenario parameters |

## Methodological note

HelsinkiDisrupted is used as a degraded urban disaster map. Low delivery, high latency, and structural partitioning can be expected outcomes in specific scenarios and should not be interpreted as configuration errors by default.

## Base scenarios

| ID | Category | Objective |
|----|----------|-----------|
| D1 | realistic | Shelter hotspots (clusters) |
| D2 | bridge/mule | Partitioned city + SPMM mule |
| D3 | realistic | Aftershock erratic SPMM |
| D4 | realistic | Medical triage two classes |
| D5 | bridge/mule | UAV on emergency route; civilians SPMM |
| D6 | critical TTL | 5–10 min TTL window |
| D7 | stress control | High load traffic storm |
| D8 | realistic | Infrastructure returns (clusters) |
| D9 | critical TTL | 1 min TTL (extreme control) |

## Movement models

- **ClusterMovement:** shelter and return-to-infrastructure hotspots (D1, D8).
- **ShortestPathMapBasedMovement:** civilians, mules, erratic movement (D2–D5); D5 Group1 uses SPMM (not map-route on roads).
- **MapRouteMovement:** UAV on `A_emergency_route.wkt` (D5 Group2).

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Urban drive / path graph |
| `A_emergency_route.wkt` | Emergency / UAV waypoints (D5) |
| `B_mule_route.wkt` | Mule / bridge figure asset (D2 uses SPMM without `routeFile`) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POI layers |

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_disrupted.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps HelsinkiDisrupted --validation
```

Reports: `scenarios/analysis/reports/maps/HelsinkiDisrupted_final_decision.md`

## Corpus size

9 base × 12 TP = **117** settings in `base_scenarios/05_disaster/` and `corpus_v1/05_disaster/`.
