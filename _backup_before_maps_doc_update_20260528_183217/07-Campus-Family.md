# Campus family (`02_campus`)

Compact university mobility on a single Kumpula OSM extract.

## Map

| Item | Value |
|------|--------|
| Name | `KumpulaCampus` |
| Source | OSM (EPSG:3067, `network_type: all`) |
| `worldSize` | 1524 × 1416 m |
| Movement | `ShortestPathMapBasedMovement` on `roads.wkt` |
| Status | **Paper-ready** |

![Kumpula campus map](assets/maps/KumpulaCampus.png)

## Base scenarios

| ID | Name | Role |
|----|------|------|
| C1 | Campus_ClassChange | Class-to-class movement |
| C2 | ExamDay_LongStays | Exam day, long stays |
| C3 | Hackathon_24h | 24 h event (`endTime` 86400) |
| C4 | CampusEvent_IngressEgress | Mass event ingress/egress (renamed from Stadium) |
| C5 | Library_Quiet | Library, low speed |
| C6 | EmergencyDrill_Evacuation | Fast evacuation on campus graph |

## Shuttle route

`A_campus_shuttle.wkt` — optional asset for figures only (no `routeFile` in settings).

## Validation

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_kumpula_campus.py --apply --install
```

Reports: `scenarios/analysis/reports/maps/KumpulaCampus_final_decision.md`

## Corpus size

6 base × 12 TP = **78** settings in `corpus_v1/02_campus/`.
