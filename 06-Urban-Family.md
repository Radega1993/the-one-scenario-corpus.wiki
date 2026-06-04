# Urban family (`01_urban`)

Dense pedestrian and commuter mobility on a single Helsinki city-centre OSM extract.

## Role in the benchmark

The urban family models **commuter-like mobility** in a dense downtown: homes, offices, meeting spots, and a bus line on a fixed street graph. It targets moderate-to-high contact opportunities, congestion along corridors, and workday timing structure — without swapping maps between urban scenarios.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `01_urban` |
| Map | `HelsinkiDowntown` |
| Map type | OSM urban downtown |
| `worldSize` | 2093 × 1838 m |
| Main movement models | WorkingDayMovement, BusMovement |
| Corpus role | Environmental corpus (`base_scenarios/` + `corpus_v1/`) |

![HelsinkiDowntown urban map](assets/maps/HelsinkiDowntown.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

> **Note:** Some analysis CSVs still label the dataset as `HelsinkiMedium` (legacy name). Runtime paths and WKT assets use **`data/HelsinkiDowntown/`**.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Dense urban downtown with homes, offices, meeting spots and connected streets |
| Mobility compatibility | `WorkingDayMovement` POIs and `BusMovement` on `A_bus.wkt` |
| Expected DTN/OppNet behaviour | Frequent co-location at offices and bus corridors; rush peaks from wait/speed levers |
| Main limitation | Single Finnish CBD extract; not globally representative |

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `U1_CBD_Commuting_HelsinkiDowntown` | Concentrated offices, rush peaks | 81 | `nrOfOffices=12`, `timeDiffSTD=1200` | [U1](#u1-cbd-commuting) |
| `U2_SparseUrban_HelsinkiDowntown` | Low density on same map | 36 | `nrofHosts=35`, `nrOfOffices=4` | [U2](#u2-sparse-urban) |
| `U3_MicroMobility_HelsinkiDowntown` | Many nodes, small buffers | 151 | `nrofHosts=150`, `bufferSize=2M` | [U3](#u3-micro-mobility) |
| `U4_CongestionHotspot_HelsinkiDowntown` | Corridor / buffer stress | 81 | `okMaps=1`, `nrOfOffices=14` | [U4](#u4-congestion-hotspot) |
| `U5_WorkdayShort_HelsinkiDowntown` | Shorter workday | 81 | `workDayLength=14400` | [U5](#u5-workday-short) |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown` | Heavy-tail office waits | 81 | Pareto office waits 600–2400 s | [U6](#u6-office-wait-heavy-tail) |
| `U7_HighTimeVariance_HelsinkiDowntown` | High activity time variance | 81 | `timeDiffSTD=3600` | [U7](#u7-high-time-variance) |

U2 was renamed from `SparseSuburb` to **SparseUrban** — sparsity is a parameter lever, not a map change.

## Movement models

- **WorkingDayMovement:** pedestrians between home, office, and meeting POIs on `roads.wkt`.
- **BusMovement:** bus host on `A_bus.wkt`; resolved paths follow the road graph.
- `Group.routeFile = data/HelsinkiDowntown/A_bus.wkt` when `busControlSystemNr = -1` (The ONE stop lookup requirement).

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Street graph (`mapFile1`) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POIs |
| `A_bus.wkt` | Primary bus route (in settings) |
| `B_bus.wkt`, `C_bus.wkt` | Optional extra routes |

Canonical: `scenarios/maps/wkt/HelsinkiDowntown/`. Runtime: `data/HelsinkiDowntown/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/01_urban/` — 7 scenarios without TP `Events*` blocks.
- **Corpus:** `scenarios/corpus_v1/01_urban/` — each base × 12 profiles (TP01–TP12) → **84** settings.

Routing and spatial metrics in the tables below use the standard analysis overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and aggregated CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base scenario has **12 traffic-profile variants**. Tables list manifest traffic parameters plus **delivery ratio**, **latency**, **overhead**, **drop ratio** (`output_metrics.csv`) and **road-cell coverage** (`coverage_road_cells_pct` from `spatial_occupancy_metrics.csv`). Spatial heatmaps are copied from the analysis pipeline (`--zoom-mode roads`).

## U1 — CBD Commuting {#u1-cbd-commuting}

Concentrated CBD offices and sharper morning/evening peaks via lower `timeDiffSTD` and more offices.

**Main lever:** `nrOfOffices=12`, `timeDiffSTD=1200`, `workDayLength=28800`

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 80 + 1 |
| Offices | 12 |
| timeDiffSTD | 1200 s |
| workDayLength | 28800 s (8 h) |
| Buffer (pedestrians) | 45M |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.5671 | 13512.1 | 75.3 | 0.00 | 69.83 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.5521 | 13422.6 | 77.1 | 0.00 | 66.21 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.5446 | 14119.1 | 69.8 | 0.00 | 70.44 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.4693 | 14380.7 | 659.9 | 296.72 | 72.10 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0203 | 60.4 | 87.1 | 2.76 | 69.83 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6969 | 10081.3 | 151.0 | 55.39 | 71.04 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.6995 | 22181.7 | 75.4 | 0.00 | 66.52 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4928 | 13022.7 | 504.3 | 220.58 | 71.04 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.4643 | 14427.8 | 603.1 | 264.83 | 69.83 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0970 | 1623.9 | 458.4 | 45.32 | 70.44 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.7165 | 10007.9 | 52.6 | 0.00 | 71.04 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.6953 | 9853.2 | 182.5 | 73.12 | 66.21 |

### Spatial heatmaps

**TP01 — Baseline**

![U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U1_CBD_Commuting_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U1_CBD_Commuting_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U1_CBD_Commuting_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U1_CBD_Commuting_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U1_CBD_Commuting_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U1_CBD_Commuting_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U1_CBD_Commuting_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U1_CBD_Commuting_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U1_CBD_Commuting_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U1_CBD_Commuting_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U1_CBD_Commuting_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U1_CBD_Commuting_HelsinkiDowntown/U1_CBD_Commuting_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

Heatmaps show occupancy along the bus corridor and office clusters in the CBD grid. Twelve traffic profiles separate routing stress from this fixed commuter geometry; `coverage_road_cells_pct` stays in a narrow band (~66–72%) because mobility is map-constrained.

## U2 — Sparse Urban {#u2-sparse-urban}

Same `HelsinkiDowntown` map with deliberately low host and office counts (sparsity lever, not a map swap).

**Main lever:** `nrofHosts=35`, `nrOfOffices=4`

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 35 + 1 |
| Offices | 4 |
| timeDiffSTD | 1800 s |
| workDayLength | 28800 s |
| Buffer | 50M |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U2_SparseUrban_HelsinkiDowntown__TP01_Baseline` | TP01 | 36 | 7200 | 60, 120 | 50k, 150k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP02_LowLoad` | TP02 | 36 | 21600 | 300, 600 | 10k, 100k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP03_ManySmall` | TP03 | 36 | 7200 | 10, 30 | 1k, 10k | nan | nan | nan | nan | 46.15 |
| `U2_SparseUrban_HelsinkiDowntown__TP04_FewLarge` | TP04 | 36 | 14400 | 180, 300 | 500k, 2M | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 36 | 5 | 60, 120 | 10k, 100k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP06_OneToMany` | TP06 | 36 | 7200 | 30, 60 | 10k, 100k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 36 | 7200 | 5, 15 | 50k, 150k | nan | nan | nan | nan | 49.32 |
| `U2_SparseUrban_HelsinkiDowntown__TP08_HubTarget` | TP08 | 36 | 7200 | 30, 60 | 50k, 150k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP09_Bimodal` | TP09 | 36 | 7200 | 60, 120 | 10k, 50k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP10_Storm` | TP10 | 36 | 60 | 5, 10 | 100k, 500k | nan | nan | nan | nan | 47.06 |
| `U2_SparseUrban_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 36 | 7200 | 30, 60 | 10k, 100k | nan | nan | nan | nan | 50.53 |
| `U2_SparseUrban_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 36 | 7200 | 60, 120 | 50k, 150k | nan | nan | nan | nan | 50.53 |

### Spatial heatmaps

**TP01 — Baseline**

![U2_SparseUrban_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U2_SparseUrban_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U2_SparseUrban_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U2_SparseUrban_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U2_SparseUrban_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U2_SparseUrban_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U2_SparseUrban_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U2_SparseUrban_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U2_SparseUrban_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U2_SparseUrban_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U2_SparseUrban_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U2_SparseUrban_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U2_SparseUrban_HelsinkiDowntown/U2_SparseUrban_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

Lower density reduces visited road cells versus U1/U4–U7 on the same topology. Useful as a within-map contrast for contact opportunity without changing the street graph.

## U3 — Micro Mobility {#u3-micro-mobility}

High pedestrian count with small buffers — many fast-turnover nodes on the downtown graph.

**Main lever:** `nrofHosts=150`, `bufferSize=2M`

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 150 + 1 |
| Offices | 10 |
| Buffer (pedestrians) | 2M |
| workDayLength | 28800 s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U3_MicroMobility_HelsinkiDowntown__TP01_Baseline` | TP01 | 151 | 7200 | 60, 120 | 50k, 150k | 0.0915 | 9275.2 | 14842.0 | 1353.04 | 79.19 |
| `U3_MicroMobility_HelsinkiDowntown__TP02_LowLoad` | TP02 | 151 | 21600 | 300, 600 | 10k, 100k | 0.4421 | 13269.7 | 11158.5 | 4888.76 | 78.13 |
| `U3_MicroMobility_HelsinkiDowntown__TP03_ManySmall` | TP03 | 151 | 7200 | 10, 30 | 1k, 10k | 0.3419 | 13979.2 | 914.9 | 293.98 | 77.22 |
| `U3_MicroMobility_HelsinkiDowntown__TP04_FewLarge` | TP04 | 151 | 14400 | 180, 300 | 500k, 2M | 0.0824 | 17333.0 | 3239.3 | 266.76 | 79.03 |
| `U3_MicroMobility_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 151 | 5 | 60, 120 | 10k, 100k | 0.0062 | 74.3 | 348.7 | 3.17 | 79.19 |
| `U3_MicroMobility_HelsinkiDowntown__TP06_OneToMany` | TP06 | 151 | 7200 | 30, 60 | 10k, 100k | 0.5825 | 9645.0 | 1703.5 | 987.30 | 77.38 |
| `U3_MicroMobility_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 151 | 7200 | 5, 15 | 50k, 150k | 0.2500 | 20746.2 | 5125.0 | 1275.52 | 79.34 |
| `U3_MicroMobility_HelsinkiDowntown__TP08_HubTarget` | TP08 | 151 | 7200 | 30, 60 | 50k, 150k | 0.0948 | 11916.9 | 10068.0 | 953.10 | 77.38 |
| `U3_MicroMobility_HelsinkiDowntown__TP09_Bimodal` | TP09 | 151 | 7200 | 60, 120 | 10k, 50k | 0.1920 | 12573.4 | 6803.3 | 1294.99 | 75.87 |
| `U3_MicroMobility_HelsinkiDowntown__TP10_Storm` | TP10 | 151 | 60 | 5, 10 | 100k, 500k | 0.0318 | 1237.5 | 2414.9 | 77.59 | 78.58 |
| `U3_MicroMobility_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 151 | 7200 | 30, 60 | 10k, 100k | 0.2320 | 7118.6 | 2501.7 | 576.39 | 77.38 |
| `U3_MicroMobility_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 151 | 7200 | 60, 120 | 50k, 150k | 0.5910 | 10436.0 | 3084.8 | 1818.12 | 79.03 |

### Spatial heatmaps

**TP01 — Baseline**

![U3_MicroMobility_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U3_MicroMobility_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U3_MicroMobility_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U3_MicroMobility_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U3_MicroMobility_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U3_MicroMobility_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U3_MicroMobility_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U3_MicroMobility_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U3_MicroMobility_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U3_MicroMobility_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U3_MicroMobility_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U3_MicroMobility_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U3_MicroMobility_HelsinkiDowntown/U3_MicroMobility_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

More hosts increase spatial sampling of road cells; heatmaps look busier along arterials. Routing metrics diverge strongly under TP03/TP04/TP10 because buffer pressure dominates.

## U4 — Congestion Hotspot {#u4-congestion-hotspot}

Restrict movement to the primary road map and tighten buffers to stress corridor hotspots.

**Main lever:** `okMaps=1`, `bufferSize=44M`, `nrOfOffices=14`

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 80 + 1 |
| Offices | 14 |
| okMaps | 1 (main roads) |
| Buffer | 44M |
| workDayLength | 27900 s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U4_CongestionHotspot_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.3821 | 13880.6 | 72.6 | 0.00 | 66.82 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.4063 | 10316.9 | 82.2 | 0.00 | 68.17 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.3715 | 13160.0 | 73.2 | 0.00 | 65.46 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.3017 | 13611.0 | 1054.2 | 307.35 | 67.72 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 15 | 60, 120 | 10k, 100k | 0.0183 | 468.1 | 123.0 | 3.23 | 66.82 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5753 | 8281.9 | 243.1 | 96.17 | 68.17 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.5000 | 21439.1 | 75.2 | 0.00 | 66.52 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4010 | 12393.0 | 515.0 | 182.75 | 68.17 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.2976 | 14320.3 | 847.2 | 237.94 | 66.82 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0784 | 1702.2 | 299.2 | 24.34 | 65.76 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6588 | 8555.5 | 42.8 | 0.00 | 68.17 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.5849 | 7954.0 | 153.0 | 44.78 | 64.56 |

### Spatial heatmaps

**TP01 — Baseline**

![U4_CongestionHotspot_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U4_CongestionHotspot_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U4_CongestionHotspot_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U4_CongestionHotspot_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U4_CongestionHotspot_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U4_CongestionHotspot_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U4_CongestionHotspot_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U4_CongestionHotspot_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U4_CongestionHotspot_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U4_CongestionHotspot_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U4_CongestionHotspot_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U4_CongestionHotspot_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U4_CongestionHotspot_HelsinkiDowntown/U4_CongestionHotspot_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

Spatial coverage resembles other 80-host bases but routing under burst/storm TPs shows higher drop ratios when buffers fill along shared corridors.

## U5 — Workday Short {#u5-workday-short}

Shorter office activity window — commuters leave the CBD earlier in the simulated day.

**Main lever:** `workDayLength=14400` (4 h)

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 80 + 1 |
| Offices | 10 |
| workDayLength | 14400 s (4 h) |
| timeDiffSTD | 1800 s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U5_WorkdayShort_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.2114 | 6446.8 | 74.2 | 0.00 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.2292 | 6828.4 | 73.6 | 0.00 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.2164 | 7710.0 | 71.1 | 0.00 | 66.97 |
| `U5_WorkdayShort_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.1955 | 7518.4 | 694.7 | 125.86 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0102 | 124.8 | 44.8 | 1.45 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.4175 | 4407.4 | 66.2 | 0.94 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.3689 | 8723.7 | 78.5 | 0.00 | 70.29 |
| `U5_WorkdayShort_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.2907 | 8676.9 | 52.5 | 0.00 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.1837 | 7667.2 | 622.9 | 104.47 | 68.78 |
| `U5_WorkdayShort_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0508 | 1570.6 | 167.4 | 9.41 | 65.46 |
| `U5_WorkdayShort_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.4268 | 4733.0 | 34.8 | 0.00 | 67.87 |
| `U5_WorkdayShort_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.4151 | 4358.3 | 72.7 | 0.65 | 67.72 |

### Spatial heatmaps

**TP01 — Baseline**

![U5_WorkdayShort_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U5_WorkdayShort_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U5_WorkdayShort_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U5_WorkdayShort_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U5_WorkdayShort_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U5_WorkdayShort_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U5_WorkdayShort_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U5_WorkdayShort_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U5_WorkdayShort_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U5_WorkdayShort_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U5_WorkdayShort_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U5_WorkdayShort_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U5_WorkdayShort_HelsinkiDowntown/U5_WorkdayShort_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

Shorter workdays slightly reduce late-day occupancy in heatmaps; morning peaks remain visible on bus and office cells.

## U6 — Office Wait Heavy Tail {#u6-office-wait-heavy-tail}

Long-tailed office dwell times (lower Pareto coefficient, higher min/max waits).

**Main lever:** `officeWaitTimeParetoCoeff=1.1`, `officeMinWaitTime=600`, `officeMaxWaitTime=2400`

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 80 + 1 |
| Offices | 6 |
| timeDiffSTD | 2400 s |
| office wait range | 600–2400 s |
| Buffer | 62M |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.3659 | 12543.3 | 75.9 | 0.00 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.4063 | 13046.5 | 74.6 | 0.00 | 65.76 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.3350 | 13044.0 | 68.3 | 0.00 | 64.40 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.3184 | 13259.1 | 457.5 | 131.22 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 15 | 60, 120 | 10k, 100k | 0.0224 | 262.8 | 70.8 | 2.56 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5670 | 8055.7 | 72.2 | 0.00 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.4727 | 20724.7 | 75.4 | 0.00 | 65.46 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.3206 | 12466.5 | 77.8 | 0.00 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.2908 | 12477.2 | 422.6 | 107.88 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0610 | 1749.9 | 60.5 | 4.58 | 64.25 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5835 | 9250.8 | 38.3 | 0.00 | 64.10 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.5930 | 7811.7 | 78.3 | 0.00 | 64.10 |

### Spatial heatmaps

**TP01 — Baseline**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U6_OfficeWaitHeavyTail_HelsinkiDowntown/U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

Nodes linger at offices longer, reinforcing hotspot cells in spatial heatmaps and increasing mean latency under several traffic profiles.

## U7 — High Time Variance {#u7-high-time-variance}

Wide spread in activity timing — smears rush peaks across the simulated workday.

**Main lever:** `timeDiffSTD=3600`

| Parameter | Value |
|-----------|-------|
| Pedestrian hosts (+ 1 bus) | 80 + 1 |
| Offices | 10 |
| timeDiffSTD | 3600 s |
| workDayLength | 29700 s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U7_HighTimeVariance_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.4837 | 14222.9 | 76.8 | 0.00 | 69.83 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.3438 | 12433.7 | 94.8 | 0.00 | 68.93 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.4400 | 14299.7 | 69.2 | 0.00 | 66.52 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.3296 | 10051.3 | 567.9 | 175.19 | 68.93 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0142 | 49.9 | 67.3 | 1.95 | 69.83 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6814 | 9964.1 | 276.5 | 141.05 | 65.16 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.5246 | 23458.5 | 75.1 | 0.00 | 64.71 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4485 | 14360.6 | 525.7 | 208.72 | 65.16 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.3827 | 13887.7 | 496.7 | 174.28 | 71.04 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0819 | 1682.8 | 76.2 | 6.99 | 69.68 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6897 | 9349.0 | 46.3 | 0.00 | 65.16 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.6605 | 9458.5 | 124.8 | 33.29 | 67.42 |

### Spatial heatmaps

**TP01 — Baseline**

![U7_HighTimeVariance_HelsinkiDowntown__TP01_Baseline](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP01_Baseline.png)

**TP02 — LowLoad**

![U7_HighTimeVariance_HelsinkiDowntown__TP02_LowLoad](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP02_LowLoad.png)

**TP03 — ManySmall**

![U7_HighTimeVariance_HelsinkiDowntown__TP03_ManySmall](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP03_ManySmall.png)

**TP04 — FewLarge**

![U7_HighTimeVariance_HelsinkiDowntown__TP04_FewLarge](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![U7_HighTimeVariance_HelsinkiDowntown__TP05_CriticalTTL](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![U7_HighTimeVariance_HelsinkiDowntown__TP06_OneToMany](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP06_OneToMany.png)

**TP07 — BurstWindow**

![U7_HighTimeVariance_HelsinkiDowntown__TP07_BurstWindow](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP07_BurstWindow.png)

**TP08 — HubTarget**

![U7_HighTimeVariance_HelsinkiDowntown__TP08_HubTarget](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP08_HubTarget.png)

**TP09 — Bimodal**

![U7_HighTimeVariance_HelsinkiDowntown__TP09_Bimodal](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP09_Bimodal.png)

**TP10 — Storm**

![U7_HighTimeVariance_HelsinkiDowntown__TP10_Storm](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP10_Storm.png)

**TP11 — ManyToOne**

![U7_HighTimeVariance_HelsinkiDowntown__TP11_ManyToOne](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![U7_HighTimeVariance_HelsinkiDowntown__TP12_GroupToGroup](assets/urban/heatmaps/U7_HighTimeVariance_HelsinkiDowntown/U7_HighTimeVariance_HelsinkiDowntown__TP12_GroupToGroup.png)

### Interpretation

Peaks are less sharp than U1; road-cell coverage is similar but contact timing differs, which shows up in latency variance across TPs rather than in final coverage alone.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_helsinki_downtown.py --apply --install
```

Report: `scenarios/analysis/reports/maps/HelsinkiDowntown_final_decision.md`  
QA figure (wiki): [HelsinkiDowntown validation](assets/urban/HelsinkiDowntown_validation.png)

## Notes for the paper

The urban family uses a single OSM downtown extract (`HelsinkiDowntown`) for all scenarios. Within-family variation is driven by mobility and traffic parameters, not map changes. This supports commuter-like DTN evaluation with realistic POI structure and public-transit waypoints while holding street topology fixed.

## Corpus size

7 base × 12 TP = **84** corpus settings in `corpus_v1/01_urban/` (plus 7 base files in `base_scenarios/01_urban/`).

## Data sources and reproduction

| Artifact | Path |
|----------|------|
| Manifest (traffic params) | `scenarios/corpus_v1/manifest.csv` |
| Routing KPIs | `scenarios/analysis/data/output_metrics.csv` |
| Spatial occupancy | `scenarios/analysis/data/spatial_occupancy_metrics.csv` |
| Spatial timeseries | `scenarios/analysis/data/spatial_coverage_timeseries.csv` |
| Per-run reports | `reports/{scenario}_MessageReport.csv`, `reports/{scenario}_spatial_occupancy_*.csv`, `reports/{scenario}_NodePositionReport.csv` |
| Map audit | `scenarios/analysis/data/maps/HelsinkiDowntown_urban_settings_audit.csv` |

**Simulate one urban scenario:**

```bash
python3 scenarios/analysis/run_all_scenarios.py \
  --corpus corpus_v1 \
  --settings scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis (full corpus):**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --zoom-mode roads
```

**Regenerate wiki tables** (filter `family == 01_urban` in manifest, merge `output_metrics.csv` and `spatial_occupancy_metrics.csv` by `scenario_name`).

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](13-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
