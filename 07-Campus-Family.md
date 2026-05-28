# Campus family (`02_campus`)

Compact university-scale mobility on a single Kumpula OSM extract. All scenarios use shortest-path movement on the campus path network with event-driven density and speed levers.

## Map

| Item | Value |
|------|--------|
| Name | `KumpulaCampus` |
| Source | OSM (EPSG:3067, `network_type: all`) |
| `worldSize` | 1524 × 1416 m |
| Main movement models | ShortestPathMapBasedMovement |
| Status | **Paper-ready** |

![Kumpula campus map](assets/maps/KumpulaCampus.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Compact campus with internal paths and pedestrian-scale edges |
| Mobility model compatibility | Single SPMM model on one connected graph; no vehicular route complexity |
| Expected DTN/OppNet behaviour | Moderate contact rates in quads and corridors; event scenarios (hackathon, drill) change density |
| Main limitation | One Helsinki campus; not representative of all university layouts worldwide |

## Base scenarios

| ID | Scenario | Objective |
|----|----------|-----------|
| C1 | Campus_ClassChange | Class-to-class movement |
| C2 | ExamDay_LongStays | Exam day, long stays |
| C3 | Hackathon_24h | 24 h event (`endTime` 86400) |
| C4 | CampusEvent_IngressEgress | Mass event ingress/egress |
| C5 | Library_Quiet | Library, low speed |
| C6 | EmergencyDrill_Evacuation | Fast evacuation on campus graph |

## Movement models

- **ShortestPathMapBasedMovement:** all host groups walk on `roads.wkt` with family-specific speed and `waitTime` distributions.
- No `BusMovement` or `ClusterMovement` in the active campus corpus.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Campus path/road graph |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POI layers (where referenced) |
| `A_campus_shuttle.wkt` | Optional figure asset only — **no** `routeFile` in settings |

## Validation and closure

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_kumpula_campus.py --apply --install
```

Reports: `scenarios/analysis/reports/maps/KumpulaCampus_final_decision.md`

## Corpus size

6 base × 12 TP = **78** settings in `base_scenarios/02_campus/` and `corpus_v1/02_campus/`.
