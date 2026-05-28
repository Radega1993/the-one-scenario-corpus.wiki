# Disaster family (`05_disaster`)

Degraded urban mobility on a single HelsinkiDisrupted OSM extract (Kalasatama / Sörnäinen).

## Map

| Item | Value |
|------|--------|
| Name | `HelsinkiDisrupted` |
| Source | OSM (EPSG:3067) |
| `worldSize` | 2067 × 2206 m |
| Movement | ClusterMovement, SPMM, MapRouteMovement |
| Status | **Paper-ready** |

![Helsinki disrupted map](assets/maps/HelsinkiDisrupted.png)

## Methodological note

HelsinkiDisrupted is used as a degraded urban disaster map. Low delivery, high latency, and structural partitioning can be expected outcomes in specific scenarios and should not be interpreted as configuration errors by default.

## Disaster routes

| File | Role |
|------|------|
| `A_emergency_route.wkt` | Emergency response / UAV fast path (D5 Group2) |
| `B_mule_route.wkt` | Mule / backbone bridge (figure asset; D2 uses SPMM mule without routeFile) |

Solid line in figures = resolved path on `roads.wkt`; dotted = stop order.

## Base scenarios

| ID | Category | Role |
|----|----------|------|
| D1 | realistic | Shelter hotspots (clusters) |
| D2 | bridge/mule | Partitioned city + SPMM mule |
| D3 | realistic | Aftershock erratic SPMM |
| D4 | realistic | Medical triage two classes |
| D5 | bridge/mule | UAV on emergency route; civilians SPMM |
| D6 | critical TTL | 5–10 min TTL window |
| D7 | stress control | High load traffic storm |
| D8 | realistic | Infrastructure returns (clusters) |
| D9 | critical TTL | 1 min TTL (extreme control) |

## Validation

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_disrupted.py --apply --install
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps HelsinkiDisrupted --validation
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --maps HelsinkiDisrupted --paper-ready
```

Reports: `scenarios/analysis/reports/maps/HelsinkiDisrupted_final_decision.md`

## Corpus size

9 base × 12 TP = **117** settings in `corpus_v1/05_disaster/` and `base_scenarios/05_disaster/`.
