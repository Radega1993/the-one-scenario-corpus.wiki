# Social family (`06_social`)

Compact urban community mobility on a single KallioCommunityCompact OSM extract (Kallio, Helsinki).

## Role in the benchmark

The social family models **community structure and mixing** in a dense residential barrio: strong vs weak communities, periodic rhythms, controls, two-layer populations, and family-scale local routines.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `06_social` |
| Map | `KallioCommunityCompact` |
| Map type | OSM compact residential neighbourhood |
| `worldSize` | 1458 × 1529 m |
| Main movement models | ShortestPathMapBasedMovement, MapRouteMovement |
| Corpus role | Environmental corpus |

![KallioCommunityCompact map](assets/maps/KallioCommunityCompact.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Compact dense residential neighbourhood |
| Mobility compatibility | SPMM mixing; MapRoute community/family loops |
| Expected DTN/OppNet behaviour | Repeated local contacts; S1/S6 structured communities |
| Main limitation | Community geometry from routes/clusters, not map alone |

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `S1_StrongCommunities_LimitedMixing` | Strong communities | 110 | MapRoute loops + bridges | [S1](#s1-strong-communities-limited-mixing) |
| `S2_WeakCommunities_HighMixing` | Weak communities | 80 | High SPMM mixing | [S2](#s2-weak-communities-high-mixing) |
| `S3_PeriodicMeetings_RegularRhythm` | Periodic meetings | 50 | Regular rhythm | [S3](#s3-periodic-meetings-regular-rhythm) |
| `S4_RandomMixing_NoHotspots` | Random mixing control | 60 | No hotspots | [S4](#s4-random-mixing-no-hotspots) |
| `S5_TwoLayer_StudentsStaff` | Students + staff | 75 | Two layers | [S5](#s5-two-layer-students-staff) |
| `S6_FamilyGroups_LocalRoutines` | Family groups | 46 | 12 micro-routes | [S6](#s6-family-groups-local-routines) |

## Movement models

- **SPMM (S2–S5):** map-constrained paths on `roads.wkt`.
- **MapRouteMovement (S1, S6):** community loops + bridge/civic routes (map-aware repair).

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Neighbourhood streets |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POIs |
| Community / family routes | Per-group `routeFile` on road graph |

Canonical: `scenarios/maps/wkt/KallioCommunityCompact/`. Runtime: `data/KallioCommunityCompact/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/06_social/` — 6 scenarios.
- **Corpus:** `scenarios/corpus_v1/06_social/` — × 12 TP → **72** settings.

Routing and spatial metrics use overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base has **12 traffic-profile variants**. Tables: manifest traffic params, **delivery / latency / overhead / drop** (`output_metrics.csv`), **`coverage_road_cells_pct`** (`spatial_occupancy_metrics.csv`). Heatmaps: analysis pipeline (`--zoom-mode roads`).

## S1 — Strong Communities Limited Mixing {#s1-strong-communities-limited-mixing}

Four communities on road loops + bridge nodes on civic route.

**Main lever:** MapRoute per community, SPMM bridges

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 110 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `S1_StrongCommunities_LimitedMixing__TP01_Baseline` | TP01 | 110 | 7200 | 60, 120 | 50k, 150k | 0.6253 | 1268.5 | 105.6 | 0.00 | 31.53 |
| `S1_StrongCommunities_LimitedMixing__TP02_LowLoad` | TP02 | 110 | 21600 | 300, 600 | 10k, 100k | 0.5258 | 1182.5 | 117.6 | 0.00 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP03_ManySmall` | TP03 | 110 | 7200 | 10, 30 | 1k, 10k | 0.6247 | 1360.1 | 107.2 | 0.00 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP04_FewLarge` | TP04 | 110 | 14400 | 180, 300 | 500k, 2M | 0.3278 | 1152.9 | 18360.9 | 5994.41 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP05_CriticalTTL` | TP05 | 110 | 5 | 60, 120 | 10k, 100k | 0.0998 | 58.8 | 104.4 | 11.37 | 31.53 |
| `S1_StrongCommunities_LimitedMixing__TP06_OneToMany` | TP06 | 110 | 7200 | 30, 60 | 10k, 100k | 0.7124 | 1476.8 | 467.0 | 256.68 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP07_BurstWindow` | TP07 | 110 | 7200 | 5, 15 | 50k, 150k | 0.6485 | 1381.1 | 105.3 | 0.00 | 31.65 |
| `S1_StrongCommunities_LimitedMixing__TP08_HubTarget` | TP08 | 110 | 7200 | 30, 60 | 50k, 150k | 0.5990 | 1695.4 | 2542.7 | 1474.85 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP09_Bimodal` | TP09 | 110 | 7200 | 60, 120 | 10k, 50k | 0.4881 | 1859.1 | 6373.5 | 3073.23 | 31.65 |
| `S1_StrongCommunities_LimitedMixing__TP10_Storm` | TP10 | 110 | 60 | 5, 10 | 100k, 500k | 0.5253 | 1470.6 | 504.0 | 263.51 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP11_ManyToOne` | TP11 | 110 | 7200 | 30, 60 | 10k, 100k | 0.7021 | 1471.6 | 92.6 | 0.00 | 31.59 |
| `S1_StrongCommunities_LimitedMixing__TP12_GroupToGroup` | TP12 | 110 | 7200 | 60, 120 | 50k, 150k | 0.9652 | 1473.6 | 81.7 | 0.00 | 31.59 |

### Spatial heatmaps

**TP01 — Baseline**

![S1_StrongCommunities_LimitedMixing__TP01_Baseline](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP01_Baseline.png)

**TP02 — LowLoad**

![S1_StrongCommunities_LimitedMixing__TP02_LowLoad](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP02_LowLoad.png)

**TP03 — ManySmall**

![S1_StrongCommunities_LimitedMixing__TP03_ManySmall](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP03_ManySmall.png)

**TP04 — FewLarge**

![S1_StrongCommunities_LimitedMixing__TP04_FewLarge](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![S1_StrongCommunities_LimitedMixing__TP05_CriticalTTL](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![S1_StrongCommunities_LimitedMixing__TP06_OneToMany](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP06_OneToMany.png)

**TP07 — BurstWindow**

![S1_StrongCommunities_LimitedMixing__TP07_BurstWindow](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP07_BurstWindow.png)

**TP08 — HubTarget**

![S1_StrongCommunities_LimitedMixing__TP08_HubTarget](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP08_HubTarget.png)

**TP09 — Bimodal**

![S1_StrongCommunities_LimitedMixing__TP09_Bimodal](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP09_Bimodal.png)

**TP10 — Storm**

![S1_StrongCommunities_LimitedMixing__TP10_Storm](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP10_Storm.png)

**TP11 — ManyToOne**

![S1_StrongCommunities_LimitedMixing__TP11_ManyToOne](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![S1_StrongCommunities_LimitedMixing__TP12_GroupToGroup](assets/social/heatmaps/S1_StrongCommunities_LimitedMixing/S1_StrongCommunities_LimitedMixing__TP12_GroupToGroup.png)

### Interpretation

Four spatial clusters in heatmaps with thin bridges; limited mixing visible between lobes.

## S2 — Weak Communities High Mixing {#s2-weak-communities-high-mixing}

High mixing, diffuse contacts across the barrio.

**Main lever:** SPMM high speed, short wait

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 80 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `S2_WeakCommunities_HighMixing__TP01_Baseline` | TP01 | 80 | 7200 | 60, 120 | 50k, 150k | 0.8560 | 1129.4 | 1392.8 | 1151.96 | 94.21 |
| `S2_WeakCommunities_HighMixing__TP02_LowLoad` | TP02 | 80 | 21600 | 300, 600 | 10k, 100k | 0.9688 | 921.1 | 78.4 | 0.00 | 94.39 |
| `S2_WeakCommunities_HighMixing__TP03_ManySmall` | TP03 | 80 | 7200 | 10, 30 | 1k, 10k | 0.9814 | 892.4 | 77.9 | 0.00 | 93.46 |
| `S2_WeakCommunities_HighMixing__TP04_FewLarge` | TP04 | 80 | 14400 | 180, 300 | 500k, 2M | 0.4916 | 1731.2 | 1349.8 | 655.68 | 94.02 |
| `S2_WeakCommunities_HighMixing__TP05_CriticalTTL` | TP05 | 80 | 5 | 60, 120 | 10k, 100k | 0.0453 | 178.9 | 87.5 | 4.95 | 94.21 |
| `S2_WeakCommunities_HighMixing__TP06_OneToMany` | TP06 | 80 | 7200 | 30, 60 | 10k, 100k | 0.9196 | 1288.0 | 778.5 | 680.38 | 94.21 |
| `S2_WeakCommunities_HighMixing__TP07_BurstWindow` | TP07 | 80 | 7200 | 5, 15 | 50k, 150k | 0.9780 | 971.6 | 2509.0 | 2399.85 | 93.64 |
| `S2_WeakCommunities_HighMixing__TP08_HubTarget` | TP08 | 80 | 7200 | 30, 60 | 50k, 150k | 0.7031 | 1525.4 | 1236.9 | 850.50 | 94.21 |
| `S2_WeakCommunities_HighMixing__TP09_Bimodal` | TP09 | 80 | 7200 | 60, 120 | 10k, 50k | 0.6357 | 1693.2 | 1199.0 | 745.07 | 94.21 |
| `S2_WeakCommunities_HighMixing__TP10_Storm` | TP10 | 80 | 60 | 5, 10 | 100k, 500k | 0.6238 | 1559.2 | 136.9 | 85.45 | 93.96 |
| `S2_WeakCommunities_HighMixing__TP11_ManyToOne` | TP11 | 80 | 7200 | 30, 60 | 10k, 100k | 0.8320 | 1249.1 | 813.4 | 641.49 | 94.21 |
| `S2_WeakCommunities_HighMixing__TP12_GroupToGroup` | TP12 | 80 | 7200 | 60, 120 | 50k, 150k | 0.8487 | 1165.9 | 1413.6 | 1160.85 | 94.70 |

### Spatial heatmaps

**TP01 — Baseline**

![S2_WeakCommunities_HighMixing__TP01_Baseline](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP01_Baseline.png)

**TP02 — LowLoad**

![S2_WeakCommunities_HighMixing__TP02_LowLoad](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP02_LowLoad.png)

**TP03 — ManySmall**

![S2_WeakCommunities_HighMixing__TP03_ManySmall](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP03_ManySmall.png)

**TP04 — FewLarge**

![S2_WeakCommunities_HighMixing__TP04_FewLarge](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![S2_WeakCommunities_HighMixing__TP05_CriticalTTL](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![S2_WeakCommunities_HighMixing__TP06_OneToMany](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP06_OneToMany.png)

**TP07 — BurstWindow**

![S2_WeakCommunities_HighMixing__TP07_BurstWindow](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP07_BurstWindow.png)

**TP08 — HubTarget**

![S2_WeakCommunities_HighMixing__TP08_HubTarget](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP08_HubTarget.png)

**TP09 — Bimodal**

![S2_WeakCommunities_HighMixing__TP09_Bimodal](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP09_Bimodal.png)

**TP10 — Storm**

![S2_WeakCommunities_HighMixing__TP10_Storm](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP10_Storm.png)

**TP11 — ManyToOne**

![S2_WeakCommunities_HighMixing__TP11_ManyToOne](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![S2_WeakCommunities_HighMixing__TP12_GroupToGroup](assets/social/heatmaps/S2_WeakCommunities_HighMixing/S2_WeakCommunities_HighMixing__TP12_GroupToGroup.png)

### Interpretation

More uniform road-cell coverage than S1; higher baseline delivery.

## S3 — Periodic Meetings Regular Rhythm {#s3-periodic-meetings-regular-rhythm}

Regular meeting rhythm via wait/speed structure.

**Main lever:** Periodic wait/speed

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 50 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `S3_PeriodicMeetings_RegularRhythm__TP01_Baseline` | TP01 | 50 | 7200 | 60, 120 | 50k, 150k | 0.9076 | 2043.1 | 207.1 | 149.14 | 86.67 |
| `S3_PeriodicMeetings_RegularRhythm__TP02_LowLoad` | TP02 | 50 | 21600 | 300, 600 | 10k, 100k | 0.9479 | 1945.7 | 48.0 | 0.00 | 86.67 |
| `S3_PeriodicMeetings_RegularRhythm__TP03_ManySmall` | TP03 | 50 | 7200 | 10, 30 | 1k, 10k | 0.9475 | 2055.9 | 48.2 | 0.00 | 87.29 |
| `S3_PeriodicMeetings_RegularRhythm__TP04_FewLarge` | TP04 | 50 | 14400 | 180, 300 | 500k, 2M | 0.4751 | 2934.0 | 612.5 | 283.03 | 86.67 |
| `S3_PeriodicMeetings_RegularRhythm__TP05_CriticalTTL` | TP05 | 50 | 5 | 60, 120 | 10k, 100k | 0.0231 | 150.8 | 42.2 | 1.97 | 86.67 |
| `S3_PeriodicMeetings_RegularRhythm__TP06_OneToMany` | TP06 | 50 | 7200 | 30, 60 | 10k, 100k | 0.9113 | 2028.2 | 176.5 | 127.04 | 87.04 |
| `S3_PeriodicMeetings_RegularRhythm__TP07_BurstWindow` | TP07 | 50 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 2180.2 | 48.0 | 0.00 | 87.91 |
| `S3_PeriodicMeetings_RegularRhythm__TP08_HubTarget` | TP08 | 50 | 7200 | 30, 60 | 50k, 150k | 0.7557 | 2505.7 | 380.5 | 269.44 | 87.04 |
| `S3_PeriodicMeetings_RegularRhythm__TP09_Bimodal` | TP09 | 50 | 7200 | 60, 120 | 10k, 50k | 0.6322 | 2943.2 | 422.2 | 255.98 | 86.67 |
| `S3_PeriodicMeetings_RegularRhythm__TP10_Storm` | TP10 | 50 | 60 | 5, 10 | 100k, 500k | 0.5937 | 2045.5 | 54.9 | 32.93 | 87.79 |
| `S3_PeriodicMeetings_RegularRhythm__TP11_ManyToOne` | TP11 | 50 | 7200 | 30, 60 | 10k, 100k | 0.8979 | 2257.6 | 173.1 | 122.08 | 87.04 |
| `S3_PeriodicMeetings_RegularRhythm__TP12_GroupToGroup` | TP12 | 50 | 7200 | 60, 120 | 50k, 150k | 0.9100 | 2174.0 | 235.5 | 177.33 | 86.67 |

### Spatial heatmaps

**TP01 — Baseline**

![S3_PeriodicMeetings_RegularRhythm__TP01_Baseline](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP01_Baseline.png)

**TP02 — LowLoad**

![S3_PeriodicMeetings_RegularRhythm__TP02_LowLoad](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP02_LowLoad.png)

**TP03 — ManySmall**

![S3_PeriodicMeetings_RegularRhythm__TP03_ManySmall](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP03_ManySmall.png)

**TP04 — FewLarge**

![S3_PeriodicMeetings_RegularRhythm__TP04_FewLarge](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![S3_PeriodicMeetings_RegularRhythm__TP05_CriticalTTL](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![S3_PeriodicMeetings_RegularRhythm__TP06_OneToMany](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP06_OneToMany.png)

**TP07 — BurstWindow**

![S3_PeriodicMeetings_RegularRhythm__TP07_BurstWindow](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP07_BurstWindow.png)

**TP08 — HubTarget**

![S3_PeriodicMeetings_RegularRhythm__TP08_HubTarget](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP08_HubTarget.png)

**TP09 — Bimodal**

![S3_PeriodicMeetings_RegularRhythm__TP09_Bimodal](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP09_Bimodal.png)

**TP10 — Storm**

![S3_PeriodicMeetings_RegularRhythm__TP10_Storm](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP10_Storm.png)

**TP11 — ManyToOne**

![S3_PeriodicMeetings_RegularRhythm__TP11_ManyToOne](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![S3_PeriodicMeetings_RegularRhythm__TP12_GroupToGroup](assets/social/heatmaps/S3_PeriodicMeetings_RegularRhythm/S3_PeriodicMeetings_RegularRhythm__TP12_GroupToGroup.png)

### Interpretation

Temporal structure shows in latency more than final coverage; heatmaps stable across TPs.

## S4 — Random Mixing No Hotspots {#s4-random-mixing-no-hotspots}

Control without explicit attractors.

**Main lever:** Uniform SPMM

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 60 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `S4_RandomMixing_NoHotspots__TP01_Baseline` | TP01 | 60 | 7200 | 60, 120 | 50k, 150k | 0.5768 | 2486.7 | 1386.1 | 778.60 | 87.48 |
| `S4_RandomMixing_NoHotspots__TP02_LowLoad` | TP02 | 60 | 21600 | 300, 600 | 10k, 100k | 0.9474 | 2106.6 | 58.4 | 0.00 | 88.47 |
| `S4_RandomMixing_NoHotspots__TP03_ManySmall` | TP03 | 60 | 7200 | 10, 30 | 1k, 10k | 0.9489 | 2034.8 | 58.0 | 0.00 | 88.47 |
| `S4_RandomMixing_NoHotspots__TP04_FewLarge` | TP04 | 60 | 14400 | 180, 300 | 500k, 2M | 0.3571 | 3033.9 | 649.8 | 227.16 | 88.47 |
| `S4_RandomMixing_NoHotspots__TP05_CriticalTTL` | TP05 | 60 | 5 | 60, 120 | 10k, 100k | 0.0211 | 108.5 | 46.7 | 1.97 | 87.48 |
| `S4_RandomMixing_NoHotspots__TP06_OneToMany` | TP06 | 60 | 7200 | 30, 60 | 10k, 100k | 0.8608 | 2801.6 | 609.6 | 506.04 | 87.48 |
| `S4_RandomMixing_NoHotspots__TP07_BurstWindow` | TP07 | 60 | 7200 | 5, 15 | 50k, 150k | 0.8719 | 2372.2 | 1565.8 | 1337.01 | 88.47 |
| `S4_RandomMixing_NoHotspots__TP08_HubTarget` | TP08 | 60 | 7200 | 30, 60 | 50k, 150k | 0.4536 | 2976.8 | 967.1 | 428.69 | 87.48 |
| `S4_RandomMixing_NoHotspots__TP09_Bimodal` | TP09 | 60 | 7200 | 60, 120 | 10k, 50k | 0.6292 | 3008.1 | 924.9 | 560.81 | 87.48 |
| `S4_RandomMixing_NoHotspots__TP10_Storm` | TP10 | 60 | 60 | 5, 10 | 100k, 500k | 0.4133 | 1928.2 | 83.8 | 35.19 | 88.41 |
| `S4_RandomMixing_NoHotspots__TP11_ManyToOne` | TP11 | 60 | 7200 | 30, 60 | 10k, 100k | 0.5938 | 2883.5 | 799.7 | 455.82 | 87.48 |
| `S4_RandomMixing_NoHotspots__TP12_GroupToGroup` | TP12 | 60 | 7200 | 60, 120 | 50k, 150k | 0.5501 | 2540.4 | 1269.0 | 677.29 | 87.48 |

### Spatial heatmaps

**TP01 — Baseline**

![S4_RandomMixing_NoHotspots__TP01_Baseline](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP01_Baseline.png)

**TP02 — LowLoad**

![S4_RandomMixing_NoHotspots__TP02_LowLoad](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP02_LowLoad.png)

**TP03 — ManySmall**

![S4_RandomMixing_NoHotspots__TP03_ManySmall](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP03_ManySmall.png)

**TP04 — FewLarge**

![S4_RandomMixing_NoHotspots__TP04_FewLarge](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![S4_RandomMixing_NoHotspots__TP05_CriticalTTL](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![S4_RandomMixing_NoHotspots__TP06_OneToMany](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP06_OneToMany.png)

**TP07 — BurstWindow**

![S4_RandomMixing_NoHotspots__TP07_BurstWindow](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP07_BurstWindow.png)

**TP08 — HubTarget**

![S4_RandomMixing_NoHotspots__TP08_HubTarget](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP08_HubTarget.png)

**TP09 — Bimodal**

![S4_RandomMixing_NoHotspots__TP09_Bimodal](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP09_Bimodal.png)

**TP10 — Storm**

![S4_RandomMixing_NoHotspots__TP10_Storm](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP10_Storm.png)

**TP11 — ManyToOne**

![S4_RandomMixing_NoHotspots__TP11_ManyToOne](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![S4_RandomMixing_NoHotspots__TP12_GroupToGroup](assets/social/heatmaps/S4_RandomMixing_NoHotspots/S4_RandomMixing_NoHotspots__TP12_GroupToGroup.png)

### Interpretation

Diffuse occupancy baseline for comparing structured S1/S6.

## S5 — Two Layer Students Staff {#s5-two-layer-students-staff}

Students vs staff mobility layers.

**Main lever:** Group1/2 speed and wait

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 75 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `S5_TwoLayer_StudentsStaff__TP01_Baseline` | TP01 | 75 | 7200 | 60, 120 | 50k, 150k | 0.9854 | 633.4 | 72.8 | 0.00 | 93.83 |
| `S5_TwoLayer_StudentsStaff__TP02_LowLoad` | TP02 | 75 | 21600 | 300, 600 | 10k, 100k | 0.9789 | 671.3 | 73.0 | 0.00 | 93.46 |
| `S5_TwoLayer_StudentsStaff__TP03_ManySmall` | TP03 | 75 | 7200 | 10, 30 | 1k, 10k | 0.9850 | 685.9 | 72.9 | 0.00 | 93.96 |
| `S5_TwoLayer_StudentsStaff__TP04_FewLarge` | TP04 | 75 | 14400 | 180, 300 | 500k, 2M | 0.7293 | 1207.5 | 1087.0 | 776.23 | 93.83 |
| `S5_TwoLayer_StudentsStaff__TP05_CriticalTTL` | TP05 | 75 | 5 | 60, 120 | 10k, 100k | 0.1229 | 160.4 | 54.6 | 7.69 | 93.83 |
| `S5_TwoLayer_StudentsStaff__TP06_OneToMany` | TP06 | 75 | 7200 | 30, 60 | 10k, 100k | 0.9753 | 578.0 | 153.8 | 82.05 | 94.21 |
| `S5_TwoLayer_StudentsStaff__TP07_BurstWindow` | TP07 | 75 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 747.6 | 73.0 | 0.00 | 92.83 |
| `S5_TwoLayer_StudentsStaff__TP08_HubTarget` | TP08 | 75 | 7200 | 30, 60 | 50k, 150k | 0.8938 | 862.8 | 803.7 | 681.52 | 94.21 |
| `S5_TwoLayer_StudentsStaff__TP09_Bimodal` | TP09 | 75 | 7200 | 60, 120 | 10k, 50k | 0.7861 | 1279.8 | 869.5 | 661.05 | 93.96 |
| `S5_TwoLayer_StudentsStaff__TP10_Storm` | TP10 | 75 | 60 | 5, 10 | 100k, 500k | 0.8281 | 1275.8 | 124.7 | 102.62 | 94.45 |
| `S5_TwoLayer_StudentsStaff__TP11_ManyToOne` | TP11 | 75 | 7200 | 30, 60 | 10k, 100k | 0.9732 | 605.6 | 166.0 | 94.51 | 94.21 |
| `S5_TwoLayer_StudentsStaff__TP12_GroupToGroup` | TP12 | 75 | 7200 | 60, 120 | 50k, 150k | 0.9836 | 745.1 | 73.2 | 0.00 | 93.40 |

### Spatial heatmaps

**TP01 — Baseline**

![S5_TwoLayer_StudentsStaff__TP01_Baseline](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP01_Baseline.png)

**TP02 — LowLoad**

![S5_TwoLayer_StudentsStaff__TP02_LowLoad](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP02_LowLoad.png)

**TP03 — ManySmall**

![S5_TwoLayer_StudentsStaff__TP03_ManySmall](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP03_ManySmall.png)

**TP04 — FewLarge**

![S5_TwoLayer_StudentsStaff__TP04_FewLarge](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![S5_TwoLayer_StudentsStaff__TP05_CriticalTTL](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![S5_TwoLayer_StudentsStaff__TP06_OneToMany](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP06_OneToMany.png)

**TP07 — BurstWindow**

![S5_TwoLayer_StudentsStaff__TP07_BurstWindow](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP07_BurstWindow.png)

**TP08 — HubTarget**

![S5_TwoLayer_StudentsStaff__TP08_HubTarget](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP08_HubTarget.png)

**TP09 — Bimodal**

![S5_TwoLayer_StudentsStaff__TP09_Bimodal](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP09_Bimodal.png)

**TP10 — Storm**

![S5_TwoLayer_StudentsStaff__TP10_Storm](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP10_Storm.png)

**TP11 — ManyToOne**

![S5_TwoLayer_StudentsStaff__TP11_ManyToOne](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![S5_TwoLayer_StudentsStaff__TP12_GroupToGroup](assets/social/heatmaps/S5_TwoLayer_StudentsStaff/S5_TwoLayer_StudentsStaff__TP12_GroupToGroup.png)

### Interpretation

Two effective speeds; KPI tables show class-dependent latency spread.

## S6 — Family Groups Local Routines {#s6-family-groups-local-routines}

Twelve families on micro-routes + shared civic loop.

**Main lever:** MapRoute per family

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 46 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `S6_FamilyGroups_LocalRoutines__TP01_Baseline` | TP01 | 46 | 7200 | 60, 120 | 50k, 150k | 0.8542 | 734.0 | 44.6 | 0.00 | 46.42 |
| `S6_FamilyGroups_LocalRoutines__TP02_LowLoad` | TP02 | 46 | 21600 | 300, 600 | 10k, 100k | 0.8211 | 653.6 | 45.5 | 0.00 | 46.60 |
| `S6_FamilyGroups_LocalRoutines__TP03_ManySmall` | TP03 | 46 | 7200 | 10, 30 | 1k, 10k | 0.8519 | 782.7 | 44.5 | 0.00 | 46.11 |
| `S6_FamilyGroups_LocalRoutines__TP04_FewLarge` | TP04 | 46 | 14400 | 180, 300 | 500k, 2M | 0.5337 | 880.9 | 2271.4 | 1202.29 | 46.23 |
| `S6_FamilyGroups_LocalRoutines__TP05_CriticalTTL` | TP05 | 46 | 5 | 60, 120 | 10k, 100k | 0.2083 | 139.2 | 38.4 | 8.96 | 46.42 |
| `S6_FamilyGroups_LocalRoutines__TP06_OneToMany` | TP06 | 46 | 7200 | 30, 60 | 10k, 100k | 0.8969 | 1034.7 | 115.9 | 65.58 | 45.92 |
| `S6_FamilyGroups_LocalRoutines__TP07_BurstWindow` | TP07 | 46 | 7200 | 5, 15 | 50k, 150k | 0.8669 | 673.3 | 44.8 | 0.00 | 46.60 |
| `S6_FamilyGroups_LocalRoutines__TP08_HubTarget` | TP08 | 46 | 7200 | 30, 60 | 50k, 150k | 0.7557 | 1023.5 | 1320.4 | 976.76 | 45.92 |
| `S6_FamilyGroups_LocalRoutines__TP09_Bimodal` | TP09 | 46 | 7200 | 60, 120 | 10k, 50k | 0.6568 | 1080.0 | 1731.6 | 1122.28 | 46.17 |
| `S6_FamilyGroups_LocalRoutines__TP10_Storm` | TP10 | 46 | 60 | 5, 10 | 100k, 500k | 0.6515 | 1022.7 | 258.4 | 168.31 | 45.73 |
| `S6_FamilyGroups_LocalRoutines__TP11_ManyToOne` | TP11 | 46 | 7200 | 30, 60 | 10k, 100k | 0.9247 | 976.8 | 65.5 | 22.99 | 45.92 |
| `S6_FamilyGroups_LocalRoutines__TP12_GroupToGroup` | TP12 | 46 | 7200 | 60, 120 | 50k, 150k | 0.9673 | 818.1 | 40.9 | 0.00 | 46.54 |

### Spatial heatmaps

**TP01 — Baseline**

![S6_FamilyGroups_LocalRoutines__TP01_Baseline](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP01_Baseline.png)

**TP02 — LowLoad**

![S6_FamilyGroups_LocalRoutines__TP02_LowLoad](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP02_LowLoad.png)

**TP03 — ManySmall**

![S6_FamilyGroups_LocalRoutines__TP03_ManySmall](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP03_ManySmall.png)

**TP04 — FewLarge**

![S6_FamilyGroups_LocalRoutines__TP04_FewLarge](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![S6_FamilyGroups_LocalRoutines__TP05_CriticalTTL](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![S6_FamilyGroups_LocalRoutines__TP06_OneToMany](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP06_OneToMany.png)

**TP07 — BurstWindow**

![S6_FamilyGroups_LocalRoutines__TP07_BurstWindow](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP07_BurstWindow.png)

**TP08 — HubTarget**

![S6_FamilyGroups_LocalRoutines__TP08_HubTarget](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP08_HubTarget.png)

**TP09 — Bimodal**

![S6_FamilyGroups_LocalRoutines__TP09_Bimodal](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP09_Bimodal.png)

**TP10 — Storm**

![S6_FamilyGroups_LocalRoutines__TP10_Storm](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP10_Storm.png)

**TP11 — ManyToOne**

![S6_FamilyGroups_LocalRoutines__TP11_ManyToOne](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![S6_FamilyGroups_LocalRoutines__TP12_GroupToGroup](assets/social/heatmaps/S6_FamilyGroups_LocalRoutines/S6_FamilyGroups_LocalRoutines__TP12_GroupToGroup.png)

### Interpretation

Many small loops in heatmaps; local routines with occasional civic-route overlap.

## Validation status

```bash
python3 scenarios/setup/regenerate_family_routes.py --map KallioCommunityCompact --apply --install
```

Report: `scenarios/analysis/reports/maps/KallioCommunityCompact_final_decision.md`  
  
QA figure (wiki): [validation](assets/social/KallioCommunityCompact_validation.png)

## Notes for the paper

The social family uses a compact OSM residential map for **community-scale DTN** scenarios. MapRoute-based scenarios (S1, S6) impose community geometry on the road network; SPMM scenarios (S2–S5) vary mixing and rhythm on the same topology.

## Corpus size

6 base × 12 TP = **72** corpus settings in `corpus_v1/06_social/` (plus 6 base files in `base_scenarios/06_social/`).

## Data sources and reproduction

| Artifact | Path |
|----------|------|
| Manifest | `scenarios/corpus_v1/manifest.csv` |
| Routing KPIs | `scenarios/analysis/data/output_metrics.csv` |
| Spatial occupancy | `scenarios/analysis/data/spatial_occupancy_metrics.csv` |
| Per-run reports | `reports/{scenario}_*.csv` |

**Simulate one scenario:**

```bash
python3 scenarios/analysis/run_all_scenarios.py \
  --corpus corpus_v1 \
  --settings scenarios/corpus_v1/06_social/S1_StrongCommunities_LimitedMixing__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 06_social \
  --zoom-mode roads
```

**Regenerate this wiki page:** `venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 06_social`

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](08-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
