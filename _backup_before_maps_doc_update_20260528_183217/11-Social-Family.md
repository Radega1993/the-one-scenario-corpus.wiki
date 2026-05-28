# Social family (`06_social`)

Compact urban community mobility on a single KallioCommunityCompact OSM extract (Kallio, Helsinki).

## Map

| Item | Value |
|------|--------|
| Name | `KallioCommunityCompact` |
| Source | OSM (EPSG:3067) |
| `worldSize` | 1458 × 1529 m |
| Movement | ClusterMovement (S1, S6), ShortestPathMapBasedMovement (S2–S5) |
| Status | **Paper-ready** |

![Kallio community map](assets/maps/KallioCommunityCompact.png)

## ClusterMovement note

In scenarios based on **ClusterMovement** (S1, S6), community structure is explicitly imposed through `clusterCenter` and `clusterRange`. The road network is **not** used as a path constraint; the map supplies spatial context and a consistent coordinate frame only.

## Community routes (optional figure assets)

| File | Role |
|------|------|
| `A_community_route.wkt` | Primary community axis (residential–commercial) |
| `B_community_route.wkt` | Secondary axis (meeting / civic loop) |

No `routeFile` in any social `.settings` — routes are for validation and paper figures only.

Solid line in figures = resolved path on `roads.wkt`; dotted = stop order.

## Base scenarios

| ID | Category | Movement | Map-constrained |
|----|----------|----------|-----------------|
| S1 | social_strong_communities | ClusterMovement ×4 | No |
| S2 | social_weak_communities | SPMM | Yes |
| S3 | social_periodic_meetings | SPMM | Yes |
| S4 | social_random_mixing_control | SPMM | Yes |
| S5 | social_two_layer_population | SPMM | Yes |
| S6 | social_persistent_family_groups | ClusterMovement ×12 | No |

## Runtime risk

S1 (110 hosts, 4 dense clusters) and S6 (12 microclusters, `clusterRange=16`) with EpidemicRouter can produce very high contact rates under heavy traffic profiles. Document timeouts as TP/protocol limits, not map errors. See `KallioCommunityCompact_social_runtime_risk.md`.

## Validation

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_kallio_community_compact.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps KallioCommunityCompact --validation
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps KallioCommunityCompact --paper-ready
```

Reports: `scenarios/analysis/reports/maps/KallioCommunityCompact_final_decision.md`

## Corpus size

6 base × 12 TP = **78** settings in `corpus_v1/06_social/` and `base_scenarios/06_social/`.
