[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Campus family (`02_campus`)

Compact university-scale mobility on a single Kumpula OSM extract.

## Role in the benchmark

The campus family models **pedestrian-scale movement** on a compact university path network: class changes, long stays, events, and evacuation drills. It emphasises **local mixing** and repeated encounters over short spatial scales.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `02_campus` |
| Map | `KumpulaCampus` |
| Map type | OSM campus-scale network |
| `worldSize` | 1524 × 1416 m |
| Main movement models | ShortestPathMapBasedMovement |
| Corpus role | Environmental corpus |

![Kumpula campus map](../../assets/maps/KumpulaCampus.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Compact campus paths and internal roads |
| Mobility compatibility | Uniform SPMM on one connected graph |
| Expected DTN/OppNet behaviour | Moderate contacts in corridors; event scenarios change density |
| Main limitation | One Helsinki campus layout |

## Base scenarios

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| C1 | Campus_ClassChange | Class-to-class movement |
| C2 | ExamDay_LongStays | Exam day, long stays |
| C3 | Hackathon_24h | 24 h event |
| C4 | CampusEvent_IngressEgress | Mass ingress/egress |
| C5 | Library_Quiet | Library, low speed |
| C6 | EmergencyDrill_Evacuation | Fast evacuation |

## Movement models

- **ShortestPathMapBasedMovement** for all groups on `roads.wkt` with family-specific speed and `waitTime`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Campus graph |
| `A_campus_shuttle.wkt` | Optional figure asset only (no `routeFile` in corpus) |
| POI layers | Where referenced in bases |

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/02_campus/` — 6 scenarios.
- **Corpus:** `scenarios/corpus_v1/02_campus/` — × 12 TP → **72** files.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_kumpula_campus.py --apply --install
```

Report: `scenarios/analysis/reports/maps/KumpulaCampus_final_decision.md`

## Notes for the paper

The campus family isolates **pedestrian shortest-path mobility** on a single compact OSM extract. It complements urban and vehicle families by removing buses and workday POI cycles while keeping a realistic path network for opportunistic contacts.

## Corpus size

6 base × 12 TP = **78** settings.
