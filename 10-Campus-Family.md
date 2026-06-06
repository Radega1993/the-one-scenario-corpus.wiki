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

![KumpulaCampus map](assets/maps/KumpulaCampus.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Compact campus paths and internal roads |
| Mobility compatibility | Uniform SPMM on one connected graph |
| Expected DTN/OppNet behaviour | Moderate contacts in corridors; event scenarios change density |
| Main limitation | One Helsinki campus layout |

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `C1_Campus_ClassChange` | Class-to-class waves | 60 | SPMM class-change timing | [C1](#c1-campus-class-change) |
| `C2_ExamDay_LongStays` | Exam day, long stays | 48 | Long `waitTime`, low speed | [C2](#c2-exam-day-long-stays) |
| `C3_Hackathon_24h` | 24 h event | 40 | Extended simulation horizon | [C3](#c3-hackathon-24h) |
| `C4_CampusEvent_IngressEgress` | Ingress/egress peaks | 80 | Dual event time windows | [C4](#c4-campus-event-ingress-egress) |
| `C5_Library_Quiet` | Library quiet zone | 42 | Low mobility | [C5](#c5-library-quiet) |
| `C6_EmergencyDrill_Evacuation` | Evacuation drill | 80 | Fast evacuation speeds | [C6](#c6-emergency-drill-evacuation) |

## Design intent — what each scenario simulates

All campus scenarios share the **same map** (`KumpulaCampus`: `roads.wkt` on the University of Helsinki Kumpula extract). Differences between C1–C6 come from **pedestrian speed, dwell time, simulation horizon, host density, and timed traffic bursts** — not from swapping maps. Unlike the urban family there are **no buses, homes, or office POIs**: every node uses `ShortestPathMapBasedMovement` on the campus path graph. Each base is expanded with **12 traffic profiles (TP01–TP12)** that vary message load, TTL, and traffic patterns without changing mobility.

### Common mobility and communication model

Every scenario has a **single homogeneous group** of pedestrians on `roads.wkt`:

1. **Movement** (`ShortestPathMapBasedMovement`): nodes pick random destinations on the graph, walk shortest paths, then pause for a scenario-specific `waitTime` before moving again.
2. **Communication** (`SimpleBroadcastInterface` / `bt0`): opportunistic Bluetooth with family-tuned range (6–13 m) and transmit speed (~1.7–2.4 Mbit/s). Contacts happen when nodes co-locate on paths or at pause points.

The campus family isolates **pedestrian graph mobility** at university scale (~1.1 × 1.0 km). It complements urban (commuter POI cycles + bus ferry) and vehicle families by removing structured workday schedules while keeping a realistic, connected path network for opportunistic routing benchmarks.

### Research questions by scenario

| Scenario | Primary research question |
|----------|---------------------------|
| **C1** | Reference campus day: does routing work with **periodic corridor mixing** (class changes)? |
| **C2** | Can protocols exploit **long exam-room co-location** with very low movement? |
| **C3** | How do relays behave over a **24 h horizon** with sustained desk-bound activity? |
| **C4** | Can routing survive **ingress/egress bursts** when most activity is temporally concentrated? |
| **C5** | What happens under **ultra-low mobility** (library quiet zone, rare contacts)? |
| **C6** | How does routing change under **fast evacuation** (fleeting, high-speed corridor contacts)? |

### Benchmark usage

- **Main tier:** C1 TP01–TP08 for protocol comparison in typical campus conditions.
- **Duration stress:** C3 (24 h sim, high baseline latency/overhead).
- **Temporal stress:** C4 (dual peak windows), TP07/TP10 burst profiles.
- **Mobility extremes:** C5 (static) vs C6 (evacuation speed) as a **slow/fast contrast pair**.
- **Controls:** TP05 (critical TTL), TP12 (cross-group traffic).

Per-scenario detail below; KPI tables and heatmaps follow the narrative in each section.

## Movement models

- **ShortestPathMapBasedMovement** for all groups on `roads.wkt` with family-specific speed and `waitTime`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Campus graph |
| `A_campus_shuttle.wkt` | Optional figure asset only (no `routeFile` in corpus) |

Canonical: `scenarios/maps/wkt/KumpulaCampus/`. Runtime: `data/KumpulaCampus/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/02_campus/` — 6 scenarios.
- **Corpus:** `scenarios/corpus_v1/02_campus/` — × 12 TP → **72** settings.

Routing and spatial metrics use overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base has **12 traffic-profile variants**. Tables: manifest traffic params, **delivery / latency / overhead / drop** (`output_metrics.csv`), **`coverage_road_cells_pct`** (`spatial_occupancy_metrics.csv`). Heatmaps: analysis pipeline (`--zoom-mode roads`).

## C1 — Campus Class Change {#c1-campus-class-change}

**Narrative:** A **normal academic day** on campus: students and staff move between lecture buildings at regular intervals, creating recurring waves of corridor traffic. Campus **reference scenario**.

**What it simulates:** 60 hosts, 12 h sim (`endTime = 43200`), speed 0.8–1.5 m/s, `waitTime` 60–300 s, BT range 10 m. Base traffic interval ~50 min (`Events1.interval = 2900–3100` s) mimics class-change message bursts.

**Expected routing behaviour:** Very high delivery (~98% TP01), moderate mean latency (~21 min), road coverage ~91%. Periodic movement keeps the epidemic graph well mixed along main connectors.

**Contrast:** C1 = steady pedestrian day; C4 = **temporal spikes**; C5/C2 = much lower mobility.

**Main lever:** SPMM speed/wait + ~50 min message interval

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 60 |
| Simulation | 12 h |
| Speed | 0.8–1.5 m/s |
| Movement | ShortestPathMapBasedMovement |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `C1_Campus_ClassChange__TP01_Baseline` | TP01 | 60 | 7200 | 60, 120 | 50k, 150k | 0.9789 | 1270.7 | 57.4 | 0.00 | 91.41 |
| `C1_Campus_ClassChange__TP02_LowLoad` | TP02 | 60 | 21600 | 300, 600 | 10k, 100k | 0.9684 | 1254.1 | 58.3 | 0.00 | 91.23 |
| `C1_Campus_ClassChange__TP03_ManySmall` | TP03 | 60 | 7200 | 10, 30 | 1k, 10k | 0.9706 | 1284.6 | 57.8 | 0.00 | 92.29 |
| `C1_Campus_ClassChange__TP04_FewLarge` | TP04 | 60 | 14400 | 180, 300 | 500k, 2M | 0.6868 | 2039.4 | 595.1 | 396.19 | 91.23 |
| `C1_Campus_ClassChange__TP05_CriticalTTL` | TP05 | 60 | 5 | 60, 120 | 10k, 100k | 0.0463 | 168.6 | 37.1 | 2.71 | 91.41 |
| `C1_Campus_ClassChange__TP06_OneToMany` | TP06 | 60 | 7200 | 30, 60 | 10k, 100k | 0.9608 | 1256.8 | 64.0 | 7.60 | 91.23 |
| `C1_Campus_ClassChange__TP07_BurstWindow` | TP07 | 60 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1366.8 | 58.0 | 0.00 | 91.11 |
| `C1_Campus_ClassChange__TP08_HubTarget` | TP08 | 60 | 7200 | 30, 60 | 50k, 150k | 0.8629 | 1714.1 | 439.9 | 350.32 | 91.23 |
| `C1_Campus_ClassChange__TP09_Bimodal` | TP09 | 60 | 7200 | 60, 120 | 10k, 50k | 0.6924 | 1971.8 | 488.6 | 324.15 | 91.58 |
| `C1_Campus_ClassChange__TP10_Storm` | TP10 | 60 | 60 | 5, 10 | 100k, 500k | 0.8060 | 1828.1 | 64.3 | 51.62 | 92.29 |
| `C1_Campus_ClassChange__TP11_ManyToOne` | TP11 | 60 | 7200 | 30, 60 | 10k, 100k | 0.9464 | 1334.7 | 88.1 | 30.12 | 91.23 |
| `C1_Campus_ClassChange__TP12_GroupToGroup` | TP12 | 60 | 7200 | 60, 120 | 50k, 150k | 0.9632 | 1314.3 | 58.2 | 0.00 | 91.23 |

### Spatial heatmaps

**TP01 — Baseline**

![C1_Campus_ClassChange__TP01_Baseline](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP01_Baseline.png)

**TP02 — LowLoad**

![C1_Campus_ClassChange__TP02_LowLoad](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP02_LowLoad.png)

**TP03 — ManySmall**

![C1_Campus_ClassChange__TP03_ManySmall](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP03_ManySmall.png)

**TP04 — FewLarge**

![C1_Campus_ClassChange__TP04_FewLarge](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![C1_Campus_ClassChange__TP05_CriticalTTL](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![C1_Campus_ClassChange__TP06_OneToMany](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP06_OneToMany.png)

**TP07 — BurstWindow**

![C1_Campus_ClassChange__TP07_BurstWindow](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP07_BurstWindow.png)

**TP08 — HubTarget**

![C1_Campus_ClassChange__TP08_HubTarget](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP08_HubTarget.png)

**TP09 — Bimodal**

![C1_Campus_ClassChange__TP09_Bimodal](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP09_Bimodal.png)

**TP10 — Storm**

![C1_Campus_ClassChange__TP10_Storm](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP10_Storm.png)

**TP11 — ManyToOne**

![C1_Campus_ClassChange__TP11_ManyToOne](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![C1_Campus_ClassChange__TP12_GroupToGroup](assets/campus/heatmaps/C1_Campus_ClassChange/C1_Campus_ClassChange__TP12_GroupToGroup.png)

### Interpretation

Heatmaps show corridor use between lecture buildings; coverage is high and stable across TPs except under storm/critical-TTL loads.

## C2 — Exam Day Long Stays {#c2-exam-day-long-stays}

**Narrative:** **Exam day** — students spend long blocks in the same rooms with minimal movement between sessions.

**What it simulates:** 48 hosts, speed 0.2–0.5 m/s, `waitTime` 600–1800 s (10–30 min pauses), BT range 13 m (widest in family). Base message interval 180–420 s; spatial occupancy concentrates in fewer cells than C1.

**Expected routing behaviour:** Good delivery (~86% TP01) but **very high latency** (~92 min): nodes co-locate for long intervals, so copies spread slowly despite strong local mixing. Coverage ~82%.

**Contrast:** C1 = moving corridors; C2 = **static exam rooms** with longer contact duration.

**Main lever:** Low speed, very long `waitTime`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 48 |
| Speed | 0.2–0.5 m/s |
| Mobility pattern | Long stays, slow movement |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `C2_ExamDay_LongStays__TP01_Baseline` | TP01 | 48 | 7200 | 60, 120 | 50k, 150k | 0.8568 | 5501.5 | 46.4 | 0.00 | 81.87 |
| `C2_ExamDay_LongStays__TP02_LowLoad` | TP02 | 48 | 21600 | 300, 600 | 10k, 100k | 0.8737 | 5380.3 | 45.6 | 0.00 | 81.87 |
| `C2_ExamDay_LongStays__TP03_ManySmall` | TP03 | 48 | 7200 | 10, 30 | 1k, 10k | 0.8596 | 5600.6 | 46.2 | 0.00 | 81.87 |
| `C2_ExamDay_LongStays__TP04_FewLarge` | TP04 | 48 | 14400 | 180, 300 | 500k, 2M | 0.5138 | 6734.1 | 253.0 | 120.57 | 81.87 |
| `C2_ExamDay_LongStays__TP05_CriticalTTL` | TP05 | 48 | 5 | 60, 120 | 10k, 100k | 0.0083 | 138.8 | 40.5 | 1.33 | 81.87 |
| `C2_ExamDay_LongStays__TP06_OneToMany` | TP06 | 48 | 7200 | 30, 60 | 10k, 100k | 0.8845 | 5459.4 | 66.6 | 18.87 | 81.87 |
| `C2_ExamDay_LongStays__TP07_BurstWindow` | TP07 | 48 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 5852.4 | 46.0 | 0.00 | 81.87 |
| `C2_ExamDay_LongStays__TP08_HubTarget` | TP08 | 48 | 7200 | 30, 60 | 50k, 150k | 0.6619 | 5926.5 | 248.4 | 142.04 | 81.87 |
| `C2_ExamDay_LongStays__TP09_Bimodal` | TP09 | 48 | 7200 | 60, 120 | 10k, 50k | 0.5924 | 6900.1 | 245.6 | 130.00 | 81.87 |
| `C2_ExamDay_LongStays__TP10_Storm` | TP10 | 48 | 60 | 5, 10 | 100k, 500k | 0.2141 | 2229.4 | 43.8 | 9.90 | 81.87 |
| `C2_ExamDay_LongStays__TP11_ManyToOne` | TP11 | 48 | 7200 | 30, 60 | 10k, 100k | 0.8660 | 5386.9 | 55.3 | 8.57 | 81.87 |
| `C2_ExamDay_LongStays__TP12_GroupToGroup` | TP12 | 48 | 7200 | 60, 120 | 50k, 150k | 0.8773 | 5696.2 | 45.9 | 0.00 | 81.87 |

### Spatial heatmaps

**TP01 — Baseline**

![C2_ExamDay_LongStays__TP01_Baseline](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP01_Baseline.png)

**TP02 — LowLoad**

![C2_ExamDay_LongStays__TP02_LowLoad](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP02_LowLoad.png)

**TP03 — ManySmall**

![C2_ExamDay_LongStays__TP03_ManySmall](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP03_ManySmall.png)

**TP04 — FewLarge**

![C2_ExamDay_LongStays__TP04_FewLarge](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![C2_ExamDay_LongStays__TP05_CriticalTTL](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![C2_ExamDay_LongStays__TP06_OneToMany](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP06_OneToMany.png)

**TP07 — BurstWindow**

![C2_ExamDay_LongStays__TP07_BurstWindow](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP07_BurstWindow.png)

**TP08 — HubTarget**

![C2_ExamDay_LongStays__TP08_HubTarget](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP08_HubTarget.png)

**TP09 — Bimodal**

![C2_ExamDay_LongStays__TP09_Bimodal](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP09_Bimodal.png)

**TP10 — Storm**

![C2_ExamDay_LongStays__TP10_Storm](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP10_Storm.png)

**TP11 — ManyToOne**

![C2_ExamDay_LongStays__TP11_ManyToOne](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![C2_ExamDay_LongStays__TP12_GroupToGroup](assets/campus/heatmaps/C2_ExamDay_LongStays/C2_ExamDay_LongStays__TP12_GroupToGroup.png)

### Interpretation

Spatial occupancy concentrates in fewer cells than C1; routing latency rises when nodes remain co-located for long intervals.

## C3 — Hackathon 24h {#c3-hackathon-24h}

**Narrative:** A **24-hour hackathon** or overnight study event: participants stay at desks with very little roaming.

**What it simulates:** 40 hosts, `endTime = 86400` (24 h), speed 0.1–0.4 m/s, `waitTime` 1200–3600 s. Two event generators: day phase (0–6 h, prefix `M`) and night phase (6–24 h, prefix `N`, faster intervals). Base `msgTtl = 3200` min in settings.

**Expected routing behaviour:** Moderate delivery (~69% TP01), **extreme mean latency** (~3.2 h) and high overhead (~231) under baseline load. Prolonged co-location fills core paths (coverage ~86%) but relay chains are slow.

**Contrast:** C2 = half-day exam; C3 = **multi-day desk-bound** activity with dual traffic phases.

**Main lever:** Extended `Scenario.endTime`, very low mobility

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 40 |
| Simulation | 24 h |
| Speed | 0.1–0.4 m/s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `C3_Hackathon_24h__TP01_Baseline` | TP01 | 40 | 7200 | 60, 120 | 50k, 150k | 0.6929 | 11635.7 | 230.9 | 141.63 | 85.58 |
| `C3_Hackathon_24h__TP02_LowLoad` | TP02 | 40 | 21600 | 300, 600 | 10k, 100k | 0.8705 | 10141.6 | 37.3 | 0.00 | 85.58 |
| `C3_Hackathon_24h__TP03_ManySmall` | TP03 | 40 | 7200 | 10, 30 | 1k, 10k | 0.8496 | 11633.3 | 37.7 | 0.00 | 85.58 |
| `C3_Hackathon_24h__TP04_FewLarge` | TP04 | 40 | 14400 | 180, 300 | 500k, 2M | 0.3870 | 12226.1 | 162.2 | 59.64 | 85.58 |
| `C3_Hackathon_24h__TP05_CriticalTTL` | TP05 | 40 | 5 | 60, 120 | 10k, 100k | 0.0031 | 34.5 | 48.3 | 1.15 | 85.58 |
| `C3_Hackathon_24h__TP06_OneToMany` | TP06 | 40 | 7200 | 30, 60 | 10k, 100k | 0.7993 | 12574.3 | 155.0 | 107.98 | 85.58 |
| `C3_Hackathon_24h__TP07_BurstWindow` | TP07 | 40 | 7200 | 5, 15 | 50k, 150k | 0.9710 | 12006.6 | 344.8 | 309.96 | 85.58 |
| `C3_Hackathon_24h__TP08_HubTarget` | TP08 | 40 | 7200 | 30, 60 | 50k, 150k | 0.5409 | 12852.5 | 197.7 | 98.63 | 85.58 |
| `C3_Hackathon_24h__TP09_Bimodal` | TP09 | 40 | 7200 | 60, 120 | 10k, 50k | 0.5108 | 13376.7 | 184.7 | 84.73 | 85.58 |
| `C3_Hackathon_24h__TP10_Storm` | TP10 | 40 | 60 | 5, 10 | 100k, 500k | 0.0690 | 2039.3 | 37.0 | 3.48 | 85.64 |
| `C3_Hackathon_24h__TP11_ManyToOne` | TP11 | 40 | 7200 | 30, 60 | 10k, 100k | 0.6330 | 12730.3 | 173.5 | 94.36 | 85.58 |
| `C3_Hackathon_24h__TP12_GroupToGroup` | TP12 | 40 | 7200 | 60, 120 | 50k, 150k | 0.6534 | 12213.3 | 239.4 | 139.07 | 85.58 |

### Spatial heatmaps

**TP01 — Baseline**

![C3_Hackathon_24h__TP01_Baseline](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP01_Baseline.png)

**TP02 — LowLoad**

![C3_Hackathon_24h__TP02_LowLoad](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP02_LowLoad.png)

**TP03 — ManySmall**

![C3_Hackathon_24h__TP03_ManySmall](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP03_ManySmall.png)

**TP04 — FewLarge**

![C3_Hackathon_24h__TP04_FewLarge](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![C3_Hackathon_24h__TP05_CriticalTTL](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![C3_Hackathon_24h__TP06_OneToMany](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP06_OneToMany.png)

**TP07 — BurstWindow**

![C3_Hackathon_24h__TP07_BurstWindow](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP07_BurstWindow.png)

**TP08 — HubTarget**

![C3_Hackathon_24h__TP08_HubTarget](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP08_HubTarget.png)

**TP09 — Bimodal**

![C3_Hackathon_24h__TP09_Bimodal](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP09_Bimodal.png)

**TP10 — Storm**

![C3_Hackathon_24h__TP10_Storm](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP10_Storm.png)

**TP11 — ManyToOne**

![C3_Hackathon_24h__TP11_ManyToOne](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![C3_Hackathon_24h__TP12_GroupToGroup](assets/campus/heatmaps/C3_Hackathon_24h/C3_Hackathon_24h__TP12_GroupToGroup.png)

### Interpretation

Prolonged activity fills core path cells; road coverage is among the highest in the family for baseline TP.

## C4 — Campus Event Ingress/Egress {#c4-campus-event-ingress-egress}

**Narrative:** A **campus event** (open day, concert, graduation): a crowd **arrives in a short window**, disperses, then **leaves in another burst**.

**What it simulates:** 80 hosts, 3 h sim (`endTime = 10800`), speed 0.5–1.2 m/s. Dual timed generators: ingress `I` (0–900 s, interval 5–15 s) and egress `E` (6300–7200 s). Long quiet middle — most mobility and traffic are temporally concentrated.

**Expected routing behaviour:** Strong delivery (~86% TP01), **low latency** (~24 min): dense corridor contacts during peaks carry copies quickly. Coverage ~80%. TP07 burst can reach 100% delivery.

**Contrast:** C1 = steady 12 h day; C4 = **bimodal temporal stress** with idle middle.

**Main lever:** `Events1` / `Events2` time windows for ingress + egress

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 80 |
| Simulation | 3 h |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `C4_CampusEvent_IngressEgress__TP01_Baseline` | TP01 | 80 | 7200 | 60, 120 | 50k, 150k | 0.8595 | 1413.5 | 78.8 | 0.00 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP02_LowLoad` | TP02 | 80 | 21600 | 300, 600 | 10k, 100k | 0.8750 | 1185.9 | 78.2 | 0.00 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP03_ManySmall` | TP03 | 80 | 7200 | 10, 30 | 1k, 10k | 0.8505 | 1410.3 | 78.1 | 0.00 | 79.40 |
| `C4_CampusEvent_IngressEgress__TP04_FewLarge` | TP04 | 80 | 14400 | 180, 300 | 500k, 2M | 0.8409 | 1264.6 | 189.7 | 101.32 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP05_CriticalTTL` | TP05 | 80 | 5 | 60, 120 | 10k, 100k | 0.0248 | 198.2 | 85.0 | 3.07 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP06_OneToMany` | TP06 | 80 | 7200 | 30, 60 | 10k, 100k | 0.8689 | 1312.8 | 77.5 | 0.00 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP07_BurstWindow` | TP07 | 80 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1339.5 | 78.0 | 0.00 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP08_HubTarget` | TP08 | 80 | 7200 | 30, 60 | 50k, 150k | 0.8689 | 1411.7 | 77.9 | 0.00 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP09_Bimodal` | TP09 | 80 | 7200 | 60, 120 | 10k, 50k | 0.8056 | 1401.7 | 196.2 | 99.48 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP10_Storm` | TP10 | 80 | 60 | 5, 10 | 100k, 500k | 0.6283 | 1681.4 | 127.8 | 75.07 | 80.99 |
| `C4_CampusEvent_IngressEgress__TP11_ManyToOne` | TP11 | 80 | 7200 | 30, 60 | 10k, 100k | 0.9016 | 1309.7 | 74.2 | 0.00 | 80.16 |
| `C4_CampusEvent_IngressEgress__TP12_GroupToGroup` | TP12 | 80 | 7200 | 60, 120 | 50k, 150k | 0.8500 | 1380.2 | 78.3 | 0.00 | 80.16 |

### Spatial heatmaps

**TP01 — Baseline**

![C4_CampusEvent_IngressEgress__TP01_Baseline](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP01_Baseline.png)

**TP02 — LowLoad**

![C4_CampusEvent_IngressEgress__TP02_LowLoad](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP02_LowLoad.png)

**TP03 — ManySmall**

![C4_CampusEvent_IngressEgress__TP03_ManySmall](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP03_ManySmall.png)

**TP04 — FewLarge**

![C4_CampusEvent_IngressEgress__TP04_FewLarge](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![C4_CampusEvent_IngressEgress__TP05_CriticalTTL](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![C4_CampusEvent_IngressEgress__TP06_OneToMany](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP06_OneToMany.png)

**TP07 — BurstWindow**

![C4_CampusEvent_IngressEgress__TP07_BurstWindow](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP07_BurstWindow.png)

**TP08 — HubTarget**

![C4_CampusEvent_IngressEgress__TP08_HubTarget](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP08_HubTarget.png)

**TP09 — Bimodal**

![C4_CampusEvent_IngressEgress__TP09_Bimodal](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP09_Bimodal.png)

**TP10 — Storm**

![C4_CampusEvent_IngressEgress__TP10_Storm](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP10_Storm.png)

**TP11 — ManyToOne**

![C4_CampusEvent_IngressEgress__TP11_ManyToOne](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![C4_CampusEvent_IngressEgress__TP12_GroupToGroup](assets/campus/heatmaps/C4_CampusEvent_IngressEgress/C4_CampusEvent_IngressEgress__TP12_GroupToGroup.png)

### Interpretation

Heatmaps show burst occupancy along main connectors during event windows; delivery ratio swings with TP07/TP10 burst profiles.

## C5 — Library Quiet {#c5-library-quiet}

**Narrative:** **Library or quiet study zone** — people sit almost still for long periods with rare short walks.

**What it simulates:** 42 hosts, speed 0.05–0.2 m/s (slowest in family), `waitTime` 900–2400 s, BT range **6 m** (shortest). 12 h sim; nodes barely roam beyond a small set of path cells.

**Expected routing behaviour:** Moderate delivery (~60% TP01), **very high latency** (~3.6 h), lowest family coverage (~73%). Contacts are rare but can be long when they occur; epidemic spread is slow and local.

**Contrast:** C2 = exam rooms with wider radio; C5 = **quieter, shorter range, least roaming**. Opposite pole to C6.

**Main lever:** Very low speed, high `waitTime`, short `transmitRange`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 42 |
| Speed | 0.05–0.2 m/s |
| BT range | 6 m |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `C5_Library_Quiet__TP01_Baseline` | TP01 | 42 | 7200 | 60, 120 | 50k, 150k | 0.6037 | 13079.4 | 38.6 | 0.00 | 73.28 |
| `C5_Library_Quiet__TP02_LowLoad` | TP02 | 42 | 21600 | 300, 600 | 10k, 100k | 0.6000 | 13331.3 | 38.7 | 0.00 | 73.28 |
| `C5_Library_Quiet__TP03_ManySmall` | TP03 | 42 | 7200 | 10, 30 | 1k, 10k | 0.5733 | 13266.4 | 39.9 | 0.00 | 73.28 |
| `C5_Library_Quiet__TP04_FewLarge` | TP04 | 42 | 14400 | 180, 300 | 500k, 2M | 0.4254 | 12847.8 | 89.8 | 29.41 | 73.28 |
| `C5_Library_Quiet__TP05_CriticalTTL` | TP05 | 42 | 5 | 60, 120 | 10k, 100k | 0.0021 | 25.2 | 54.0 | 1.10 | 73.28 |
| `C5_Library_Quiet__TP06_OneToMany` | TP06 | 42 | 7200 | 30, 60 | 10k, 100k | 0.6412 | 11521.1 | 40.1 | 0.01 | 73.28 |
| `C5_Library_Quiet__TP07_BurstWindow` | TP07 | 42 | 7200 | 5, 15 | 50k, 150k | 0.9707 | 14136.5 | 39.3 | 0.00 | 73.28 |
| `C5_Library_Quiet__TP08_HubTarget` | TP08 | 42 | 7200 | 30, 60 | 50k, 150k | 0.5629 | 13169.0 | 52.7 | 9.34 | 73.28 |
| `C5_Library_Quiet__TP09_Bimodal` | TP09 | 42 | 7200 | 60, 120 | 10k, 50k | 0.4162 | 13324.2 | 75.2 | 22.78 | 73.28 |
| `C5_Library_Quiet__TP10_Storm` | TP10 | 42 | 60 | 5, 10 | 100k, 500k | 0.0427 | 1958.2 | 39.0 | 2.57 | 73.28 |
| `C5_Library_Quiet__TP11_ManyToOne` | TP11 | 42 | 7200 | 30, 60 | 10k, 100k | 0.7258 | 11381.0 | 31.5 | 0.00 | 73.28 |
| `C5_Library_Quiet__TP12_GroupToGroup` | TP12 | 42 | 7200 | 60, 120 | 50k, 150k | 0.5787 | 12938.8 | 39.4 | 0.00 | 73.28 |

### Spatial heatmaps

**TP01 — Baseline**

![C5_Library_Quiet__TP01_Baseline](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP01_Baseline.png)

**TP02 — LowLoad**

![C5_Library_Quiet__TP02_LowLoad](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP02_LowLoad.png)

**TP03 — ManySmall**

![C5_Library_Quiet__TP03_ManySmall](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP03_ManySmall.png)

**TP04 — FewLarge**

![C5_Library_Quiet__TP04_FewLarge](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![C5_Library_Quiet__TP05_CriticalTTL](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![C5_Library_Quiet__TP06_OneToMany](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP06_OneToMany.png)

**TP07 — BurstWindow**

![C5_Library_Quiet__TP07_BurstWindow](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP07_BurstWindow.png)

**TP08 — HubTarget**

![C5_Library_Quiet__TP08_HubTarget](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP08_HubTarget.png)

**TP09 — Bimodal**

![C5_Library_Quiet__TP09_Bimodal](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP09_Bimodal.png)

**TP10 — Storm**

![C5_Library_Quiet__TP10_Storm](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP10_Storm.png)

**TP11 — ManyToOne**

![C5_Library_Quiet__TP11_ManyToOne](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![C5_Library_Quiet__TP12_GroupToGroup](assets/campus/heatmaps/C5_Library_Quiet/C5_Library_Quiet__TP12_GroupToGroup.png)

### Interpretation

Low `coverage_road_cells_pct` reflects limited roaming; when contacts occur they can yield relatively high delivery under baseline traffic.

## C6 — Emergency Drill Evacuation {#c6-emergency-drill-evacuation}

**Narrative:** **Emergency evacuation drill** — everyone moves quickly along corridors toward exits with almost no pauses.

**What it simulates:** 80 hosts, 2 h sim (`endTime = 7200`), speed **2–4 m/s** (running pace), `waitTime` 0–10 s, `updateInterval = 0.5`. Fast SPMM on the same campus graph — no special exit POIs, but mobility mimics a directed surge.

**Expected routing behaviour:** Very high delivery (~94% TP01), **very low latency** (~6 min): many fleeting corridor contacts at high speed create a fast-moving relay front. Coverage ~77%.

**Contrast:** C5 = static library; C6 = **high-velocity sweep**. Tests routing under short contact duration, not sparse graphs.

**Main lever:** High SPMM speed, minimal `waitTime`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 80 |
| Speed | 2–4 m/s |
| Simulation | 2 h |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `C6_EmergencyDrill_Evacuation__TP01_Baseline` | TP01 | 80 | 7200 | 60, 120 | 50k, 150k | 0.9383 | 351.2 | 78.8 | 0.00 | 76.63 |
| `C6_EmergencyDrill_Evacuation__TP02_LowLoad` | TP02 | 80 | 21600 | 300, 600 | 10k, 100k | 0.9412 | 397.7 | 76.0 | 0.00 | 75.63 |
| `C6_EmergencyDrill_Evacuation__TP03_ManySmall` | TP03 | 80 | 7200 | 10, 30 | 1k, 10k | 0.9432 | 399.4 | 78.1 | 0.00 | 76.04 |
| `C6_EmergencyDrill_Evacuation__TP04_FewLarge` | TP04 | 80 | 14400 | 180, 300 | 500k, 2M | 1.0000 | 334.8 | 75.5 | 0.00 | 75.81 |
| `C6_EmergencyDrill_Evacuation__TP05_CriticalTTL` | TP05 | 80 | 5 | 60, 120 | 10k, 100k | 0.2840 | 174.1 | 64.9 | 19.04 | 76.63 |
| `C6_EmergencyDrill_Evacuation__TP06_OneToMany` | TP06 | 80 | 7200 | 30, 60 | 10k, 100k | 0.9627 | 378.9 | 77.3 | 0.00 | 74.40 |
| `C6_EmergencyDrill_Evacuation__TP07_BurstWindow` | TP07 | 80 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 418.8 | 78.0 | 0.00 | 74.87 |
| `C6_EmergencyDrill_Evacuation__TP08_HubTarget` | TP08 | 80 | 7200 | 30, 60 | 50k, 150k | 0.9441 | 342.2 | 78.2 | 0.00 | 74.40 |
| `C6_EmergencyDrill_Evacuation__TP09_Bimodal` | TP09 | 80 | 7200 | 60, 120 | 10k, 50k | 0.9583 | 382.2 | 77.2 | 0.00 | 76.04 |
| `C6_EmergencyDrill_Evacuation__TP10_Storm` | TP10 | 80 | 60 | 5, 10 | 100k, 500k | 0.8244 | 965.0 | 62.2 | 43.20 | 74.63 |
| `C6_EmergencyDrill_Evacuation__TP11_ManyToOne` | TP11 | 80 | 7200 | 30, 60 | 10k, 100k | 0.9379 | 372.8 | 78.9 | 0.00 | 74.40 |
| `C6_EmergencyDrill_Evacuation__TP12_GroupToGroup` | TP12 | 80 | 7200 | 60, 120 | 50k, 150k | 0.9875 | 351.6 | 76.2 | 0.00 | 77.63 |

### Spatial heatmaps

**TP01 — Baseline**

![C6_EmergencyDrill_Evacuation__TP01_Baseline](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP01_Baseline.png)

**TP02 — LowLoad**

![C6_EmergencyDrill_Evacuation__TP02_LowLoad](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP02_LowLoad.png)

**TP03 — ManySmall**

![C6_EmergencyDrill_Evacuation__TP03_ManySmall](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP03_ManySmall.png)

**TP04 — FewLarge**

![C6_EmergencyDrill_Evacuation__TP04_FewLarge](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![C6_EmergencyDrill_Evacuation__TP05_CriticalTTL](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![C6_EmergencyDrill_Evacuation__TP06_OneToMany](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP06_OneToMany.png)

**TP07 — BurstWindow**

![C6_EmergencyDrill_Evacuation__TP07_BurstWindow](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP07_BurstWindow.png)

**TP08 — HubTarget**

![C6_EmergencyDrill_Evacuation__TP08_HubTarget](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP08_HubTarget.png)

**TP09 — Bimodal**

![C6_EmergencyDrill_Evacuation__TP09_Bimodal](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP09_Bimodal.png)

**TP10 — Storm**

![C6_EmergencyDrill_Evacuation__TP10_Storm](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP10_Storm.png)

**TP11 — ManyToOne**

![C6_EmergencyDrill_Evacuation__TP11_ManyToOne](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![C6_EmergencyDrill_Evacuation__TP12_GroupToGroup](assets/campus/heatmaps/C6_EmergencyDrill_Evacuation/C6_EmergencyDrill_Evacuation__TP12_GroupToGroup.png)

### Interpretation

Heatmaps trace rapid sweep along evacuation paths; contacts are fleeting but spatial coverage along corridors increases versus C5.

## Validation status

```bash
python3 scenarios/setup/regenerate_family_routes.py --map KumpulaCampus --apply --install
```

Report: `scenarios/analysis/reports/maps/KumpulaCampus_final_decision.md`  
  
QA figure (wiki): [validation](assets/campus/KumpulaCampus_validation.png)

## Notes for the paper

The campus family isolates **pedestrian shortest-path mobility** on a single compact OSM extract. It complements urban and vehicle families by removing buses and workday POI cycles while keeping a realistic path network for opportunistic contacts.

## Corpus size

6 base × 12 TP = **72** corpus settings in `corpus_v1/02_campus/` (plus 6 base files in `base_scenarios/02_campus/`).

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
  --settings scenarios/corpus_v1/02_campus/C1_Campus_ClassChange__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 02_campus \
  --zoom-mode roads
```

**Regenerate this wiki page:** `venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 02_campus`

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](08-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
