[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Social family (`06_social`)

Compact urban community mobility on a single KallioCommunityCompact OSM extract (Kallio, Helsinki).

## Role in the benchmark

The social family models **community structure and mixing** in a dense residential barrio: strong vs weak communities, periodic rhythms, controls, two-layer populations, and persistent family-scale clusters.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `06_social` |
| Map | `KallioCommunityCompact` |
| Map type | OSM compact residential neighbourhood |
| `worldSize` | 1458 × 1529 m |
| Main movement models | ShortestPathMapBasedMovement, ClusterMovement |
| Corpus role | Environmental corpus |

![Kallio community map](../../assets/maps/KallioCommunityCompact.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Compact dense residential neighbourhood |
| Mobility compatibility | SPMM mixing; ClusterMovement for imposed communities |
| Expected DTN/OppNet behaviour | Repeated local contacts; S1/S6 high intra-cluster load |
| Main limitation | S1/S6 structure from cluster params, not map alone |

## Base scenarios

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| S1 | StrongCommunities_SeparateClusters | 4 isolated clusters |
| S2 | WeakCommunities_HighMixing | High SPMM mixing |
| S3 | PeriodicMeetings_RegularRhythm | Long wait rhythm |
| S4 | RandomMixing_NoHotspots | Control without attractors |
| S5 | TwoLayer_StudentsStaff | Student vs staff layers |
| S6 | FamilyGroups_SmallPersistent | 12 microclusters |

## Movement models

- **SPMM (S2–S5):** map-constrained paths on `roads.wkt`.
- **ClusterMovement (S1, S6):** structure via `clusterCenter` / `clusterRange`; map provides spatial context only, not path constraint.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Neighbourhood streets |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POIs |
| `A_community_route.wkt`, `B_community_route.wkt` | Optional figure assets (no `routeFile` in settings) |

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/06_social/` — 6 scenarios.
- **Corpus:** `scenarios/corpus_v1/06_social/` — × 12 TP → **72** files.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_kallio_community_compact.py --apply --install
```

Reports: `scenarios/analysis/reports/maps/KallioCommunityCompact_final_decision.md`, `KallioCommunityCompact_social_runtime_risk.md`

## Notes for the paper

The social family uses a compact OSM residential map for **community-scale DTN** scenarios. Cluster-based scenarios (S1, S6) impose community geometry explicitly; map-based scenarios (S2–S5) use shortest-path mobility on the same fixed topology.

## Corpus size

6 base × 12 TP = **78** settings.
