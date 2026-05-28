# Social family (`06_social`)

Compact urban community mobility on a single KallioCommunityCompact OSM extract (Kallio, Helsinki). Scenarios study strong vs weak communities, periodic mixing, controls, two-layer populations, and persistent family-scale clusters.

## Map

| Item | Value |
|------|--------|
| Name | `KallioCommunityCompact` |
| Source | OSM (EPSG:3067) |
| `worldSize` | 1458 × 1529 m |
| Main movement models | ShortestPathMapBasedMovement, ClusterMovement |
| Status | **Paper-ready** |

![Kallio community map](assets/maps/KallioCommunityCompact.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Compact dense residential neighbourhood (Kallio barrio) |
| Mobility model compatibility | SPMM on `roads.wkt` for mixing scenarios; ClusterMovement for imposed community geometry |
| Expected DTN/OppNet behaviour | Repeated local contacts in barrio; S1/S6 can yield very high intra-cluster load under Epidemic + heavy TP |
| Main limitation | Community structure in S1/S6 comes from cluster parameters, not from the map alone |

## Base scenarios

| ID | Category | Objective |
|----|----------|-----------|
| S1 | social_strong_communities | 4 separated clusters; low inter-community delivery (TP12) |
| S2 | social_weak_communities | 80 hosts SPMM; high mixing |
| S3 | social_periodic_meetings | Long `waitTime`; regular rhythm by params |
| S4 | social_random_mixing_control | SPMM without POI/cluster attractors |
| S5 | social_two_layer_population | Students vs staff heterogeneity |
| S6 | social_persistent_family_groups | 12 microclusters; `clusterRange=16` |

## Movement models

- **ShortestPathMapBasedMovement (S2–S5):** map-constrained paths on `roads.wkt`.
- **ClusterMovement (S1, S6):** community structure imposed through `clusterCenter` and `clusterRange`. The road network is **not** used as a path constraint; the map provides spatial context and a consistent coordinate frame only.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Neighbourhood street graph |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POI layers |
| `A_community_route.wkt`, `B_community_route.wkt` | Optional figure assets — **no** `routeFile` in any social `.settings` |

## Runtime risk

S1 (110 hosts, 4 dense clusters) and S6 (12 microclusters) with EpidemicRouter can produce very high contact rates under TP03/TP06/TP07/TP09/TP10. Document timeouts as TP/protocol limits, not map errors. See `KallioCommunityCompact_social_runtime_risk.md`.

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_kallio_community_compact.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps KallioCommunityCompact --validation
```

Reports: `scenarios/analysis/reports/maps/KallioCommunityCompact_final_decision.md`

## Corpus size

6 base × 12 TP = **78** settings in `base_scenarios/06_social/` and `corpus_v1/06_social/`.
