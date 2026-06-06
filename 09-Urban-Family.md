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
| `worldSize` | 1713 × 1459 m |
| Main movement models | WorkingDayMovement, BusMovement |
| Corpus role | Environmental corpus |

![HelsinkiDowntown map](assets/maps/HelsinkiDowntown.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

> **Note:** Some analysis CSVs still label the dataset as `HelsinkiMedium` (legacy name). Runtime paths and WKT assets use **`data/HelsinkiDowntown/`.**

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Dense urban downtown with homes, offices, meeting spots and connected streets |
| Mobility compatibility | WorkingDayMovement POIs and BusMovement on `A_bus.wkt` |
| Expected DTN/OppNet behaviour | Frequent co-location at offices and bus corridors; rush peaks from wait/speed levers |
| Main limitation | Single Finnish CBD extract; not globally representative |

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `U1_CBD_Commuting_HelsinkiDowntown` | CBD commuting | 81 | `nrOfOffices=12` | [U1](#u1-cbd-commuting) |
| `U2_SparseUrban_HelsinkiDowntown` | Sparse urban | 36 | Low density | [U2](#u2-sparse-urban) |
| `U3_MicroMobility_HelsinkiDowntown` | Micro mobility | 151 | Many hosts, small buffers | [U3](#u3-micro-mobility) |
| `U4_CongestionHotspot_HelsinkiDowntown` | Congestion hotspot | 81 | Corridor stress | [U4](#u4-congestion-hotspot) |
| `U5_WorkdayShort_HelsinkiDowntown` | Short workday | 81 | `workDayLength=14400` | [U5](#u5-workday-short) |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown` | Heavy-tail waits | 81 | Pareto office waits | [U6](#u6-office-wait-heavy-tail) |
| `U7_HighTimeVariance_HelsinkiDowntown` | High time variance | 81 | `timeDiffSTD=3600` | [U7](#u7-high-time-variance) |

## Design intent — what each scenario simulates

All urban scenarios share the **same map** (`HelsinkiDowntown`: `roads.wkt`, homes, offices, meeting spots, bus route `A_bus.wkt`). Differences between U1–U7 come from **density, workday timing, buffer size, and corridor constraints** — not from swapping cities. Each base is expanded with **12 traffic profiles (TP01–TP12)** that vary message load, TTL, and traffic patterns without changing mobility.

### Common mobility and communication model

Every scenario has two node types:

1. **Pedestrians** (`WorkingDayMovement`): home → office → meeting spots / shopping → home on the street graph. Many pedestrians use the bus (`busControlSystemNr = -1`).
2. **One bus** (`BusMovement` on `A_bus.wkt`): acts as a **mobile ferry** linking parts of the map where pedestrians rarely meet directly.

Communication is **opportunistic Bluetooth** (range 6–12 m depending on scenario). Contacts occur at offices, bus stops, and corridor choke points. For DTN/OppNet benchmarking, this family offers **structured but frequent** contact opportunities — morning/evening peaks, office co-location, and bus-mediated mixing.

### Research questions by scenario

| Scenario | Primary research question |
|----------|---------------------------|
| **U1** | Reference CBD: routing in “normal” dense urban commuting |
| **U2** | How does performance scale with **low node density**? |
| **U3** | Can routing survive **micro-device buffer stress** (many nodes, tiny buffers)? |
| **U4** | Does routing work under **viario bottlenecks** (few corridors, many hosts)? |
| **U5** | What happens with a **short active window** (half-day economy)? |
| **U6** | Can protocols exploit **long office co-location** (heavy-tail waits)? |
| **U7** | How does routing behave when **schedules are desynchronised** (no clear rush)? |

### Benchmark usage

- **Main tier:** U1 TP01–TP08 for protocol comparison in typical urban conditions.
- **Stress:** U3 (buffer), U4 (corridor), TP04/TP09/TP10 (load/TTL extremes).
- **Controls:** TP12 (cross-group), TP05 (critical TTL).

Per-scenario detail below; KPI tables and heatmaps follow the narrative in each section.

## Movement models

- **WorkingDayMovement:** pedestrians between home, office, and meeting POIs on `roads.wkt`.
- **BusMovement:** bus host on `A_bus.wkt`; resolved paths follow the road graph.
- `Group.routeFile = data/HelsinkiDowntown/A_bus.wkt` when `busControlSystemNr = -1`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Street graph (`mapFile1`) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POIs |
| `A_bus.wkt` | Primary bus route (in settings) |
| `B_bus.wkt`, `C_bus.wkt` | Optional extra routes |

Canonical: `scenarios/maps/wkt/HelsinkiDowntown/`. Runtime: `data/HelsinkiDowntown/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/01_urban/` — 7 scenarios.
- **Corpus:** `scenarios/corpus_v1/01_urban/` — × 12 TP → **84** settings.

Routing and spatial metrics use overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base has **12 traffic-profile variants**. Tables: manifest traffic params, **delivery / latency / overhead / drop** (`output_metrics.csv`), **`coverage_road_cells_pct`** (`spatial_occupancy_metrics.csv`). Heatmaps: analysis pipeline (`--zoom-mode roads`).

## U1 — CBD Commuting {#u1-cbd-commuting}

**Narrative:** a concentrated **central business district** where many workers commute to a small set of large offices. This is the urban **reference scenario** — a typical full workday in a dense CBD.

**What it simulates:** 12 large offices (`officeSize = 60`), sharper morning/evening rush (`timeDiffSTD = 1200`), full 8 h workday (`workDayLength = 28800`), 81 hosts (80 pedestrians + 1 bus).

**Expected routing behaviour:** moderate delivery (~48% TP01), high road coverage (~65%), high mean latency (~3.5 h) as messages wait for office/corridor contact windows. Neither trivial nor impossible — the anchor for comparing other urban variants.

**Main lever:** `nrOfOffices=12`, `timeDiffSTD=1200`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 81 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.4756 | 12833.9 | 76.3 | 0.00 | 65.27 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.4896 | 12261.4 | 80.0 | 0.00 | 62.32 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.4585 | 12987.5 | 68.1 | 0.00 | 64.59 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.3296 | 11330.0 | 697.8 | 217.89 | 67.08 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0081 | 107.1 | 102.2 | 1.83 | 65.27 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6495 | 8368.1 | 106.1 | 23.46 | 66.86 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.6148 | 17773.4 | 73.5 | 0.00 | 62.77 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.3876 | 13250.2 | 359.1 | 113.25 | 66.86 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.3588 | 12749.3 | 480.7 | 158.24 | 65.27 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0899 | 1684.5 | 247.5 | 23.13 | 65.38 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6794 | 7932.3 | 44.1 | 0.00 | 66.86 |
| `U1_CBD_Commuting_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.6442 | 7962.5 | 89.0 | 7.02 | 62.32 |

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

Heatmaps show office and corridor hotspots. U1 is the baseline “city that works on a predictable schedule”: compare U2 (sparse), U5 (short day), and U7 (desynchronised timing) against this anchor.

## U2 — Sparse Urban {#u2-sparse-urban}

**Narrative:** the **same downtown map** with few people and few points of interest — a sparse suburb or small town overlaid on the Helsinki graph.

**What it simulates:** only 36 hosts (35 pedestrians + bus), 4 offices, 6 meeting spots, slightly larger BT range (12 m) to offset dispersion.

**Expected routing behaviour:** fewer contacts → lower delivery (~32% TP01), lower road coverage (~46%), low overhead (~31). Tests whether protocols **degrade gracefully** when the network is sparse, not only when it is congested.

**Contrast with U1:** same map, fewer opportunities — isolates the **density** lever from the **map** lever.

**Main lever:** `nrofHosts=35`, `nrOfOffices=4`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 36 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U2_SparseUrban_HelsinkiDowntown__TP01_Baseline` | TP01 | 36 | 7200 | 60, 120 | 50k, 150k | 0.3243 | 13334.1 | 31.5 | 0.00 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP02_LowLoad` | TP02 | 36 | 21600 | 300, 600 | 10k, 100k | 0.3196 | 10898.7 | 33.8 | 0.00 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP03_ManySmall` | TP03 | 36 | 7200 | 10, 30 | 1k, 10k | 0.3161 | 12803.0 | 29.6 | 0.00 | 43.25 |
| `U2_SparseUrban_HelsinkiDowntown__TP04_FewLarge` | TP04 | 36 | 14400 | 180, 300 | 500k, 2M | 0.2376 | 11077.1 | 165.6 | 34.78 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 36 | 5 | 60, 120 | 10k, 100k | 0.0126 | 84.4 | 26.5 | 1.33 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP06_OneToMany` | TP06 | 36 | 7200 | 30, 60 | 10k, 100k | 0.5093 | 9080.3 | 34.3 | 1.67 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 36 | 7200 | 5, 15 | 50k, 150k | 0.4679 | 19167.4 | 30.8 | 0.00 | 44.04 |
| `U2_SparseUrban_HelsinkiDowntown__TP08_HubTarget` | TP08 | 36 | 7200 | 30, 60 | 50k, 150k | 0.2247 | 11523.3 | 85.1 | 10.14 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP09_Bimodal` | TP09 | 36 | 7200 | 60, 120 | 10k, 50k | 0.2674 | 13117.7 | 118.7 | 26.02 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP10_Storm` | TP10 | 36 | 60 | 5, 10 | 100k, 500k | 0.0822 | 1418.6 | 52.9 | 5.24 | 42.79 |
| `U2_SparseUrban_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 36 | 7200 | 30, 60 | 10k, 100k | 0.5619 | 9280.1 | 13.1 | 0.00 | 46.20 |
| `U2_SparseUrban_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 36 | 7200 | 60, 120 | 50k, 150k | 0.5051 | 9529.1 | 34.1 | 0.00 | 46.20 |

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

Lower host count reduces corridor saturation; coverage and delivery drop versus U1. Use U2 to ask “what if there are too few nodes?” rather than “what if the map is different?”.

## U3 — Micro Mobility {#u3-micro-mobility}

**Narrative:** **many small devices** (wearables, sensors, connected scooters) in the same urban environment — high presence, **tiny buffers**, short messages.

**What it simulates:** 151 hosts, `bufferSize = 2M`, restrictive TTL in base settings, BT range 9 m, lower transfer speed.

**Expected routing behaviour:** buffer and storage stress dominate: TP01 delivery ~11%, extreme overhead and drops (~720%). High road coverage (~75%) — nodes move, but **cannot store** epidemic floods. Tests buffer management, drop policies, and replication control.

**Contrast:** U1 asks “can you deliver in a dense city?”; U3 asks “can you survive when **every node is an IoT device** with minimal memory?”.

**Main lever:** `nrofHosts=150`, `bufferSize=2M`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 151 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U3_MicroMobility_HelsinkiDowntown__TP01_Baseline` | TP01 | 151 | 7200 | 60, 120 | 50k, 150k | 0.1143 | 11603.5 | 6331.1 | 719.51 | 74.80 |
| `U3_MicroMobility_HelsinkiDowntown__TP02_LowLoad` | TP02 | 151 | 21600 | 300, 600 | 10k, 100k | 0.4316 | 10945.2 | 8144.5 | 3469.95 | 73.78 |
| `U3_MicroMobility_HelsinkiDowntown__TP03_ManySmall` | TP03 | 151 | 7200 | 10, 30 | 1k, 10k | 0.3193 | 12725.9 | 896.8 | 267.46 | 72.30 |
| `U3_MicroMobility_HelsinkiDowntown__TP04_FewLarge` | TP04 | 151 | 14400 | 180, 300 | 500k, 2M | 0.0989 | 8723.5 | 2113.7 | 208.80 | 74.23 |
| `U3_MicroMobility_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 151 | 5 | 60, 120 | 10k, 100k | 0.0042 | 31.6 | 342.5 | 2.42 | 74.80 |
| `U3_MicroMobility_HelsinkiDowntown__TP06_OneToMany` | TP06 | 151 | 7200 | 30, 60 | 10k, 100k | 0.5619 | 9420.6 | 1084.0 | 604.23 | 72.08 |
| `U3_MicroMobility_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 151 | 7200 | 5, 15 | 50k, 150k | 0.2283 | 17682.9 | 3465.0 | 784.62 | 74.01 |
| `U3_MicroMobility_HelsinkiDowntown__TP08_HubTarget` | TP08 | 151 | 7200 | 30, 60 | 50k, 150k | 0.1216 | 12666.1 | 4055.2 | 491.44 | 72.08 |
| `U3_MicroMobility_HelsinkiDowntown__TP09_Bimodal` | TP09 | 151 | 7200 | 60, 120 | 10k, 50k | 0.2007 | 14230.7 | 3740.1 | 739.42 | 71.17 |
| `U3_MicroMobility_HelsinkiDowntown__TP10_Storm` | TP10 | 151 | 60 | 5, 10 | 100k, 500k | 0.0356 | 1407.5 | 1321.6 | 48.02 | 73.21 |
| `U3_MicroMobility_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 151 | 7200 | 30, 60 | 10k, 100k | 0.3351 | 7124.4 | 985.9 | 325.94 | 72.08 |
| `U3_MicroMobility_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 151 | 7200 | 60, 120 | 50k, 150k | 0.5481 | 9585.4 | 1826.4 | 995.87 | 74.23 |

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

Dense occupancy along paths; drop ratios rise under storm/large-message TPs. U3 is the family's primary **buffer-stress** scenario.

## U4 — Congestion Hotspot {#u4-congestion-hotspot}

**Narrative:** a **traffic bottleneck** — road works, closure of side streets, or a main corridor where all flow concentrates.

**What it simulates:** `okMaps = 1` forces pedestrians onto main roads only; 14 offices in a bounded zone; very low BT range (5 m); moderate-low buffer (`44M`).

**Expected routing behaviour:** visible corridor hotspots in heatmaps; delivery ~36% baseline; overhead spikes under hub/burst TPs. Tests routing under **spatial contention** — many nodes competing for the same narrow contact windows.

**Contrast with U3:** U3 stresses **buffers**; U4 stresses **contact topology** (few paths, many people).

**Main lever:** `okMaps=1`, `nrOfOffices=14`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 81 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U4_CongestionHotspot_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.3577 | 13496.7 | 72.7 | 0.00 | 61.41 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.3542 | 10866.7 | 83.1 | 0.00 | 62.09 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.3237 | 14041.0 | 69.3 | 0.00 | 59.93 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.1955 | 13544.6 | 734.1 | 133.21 | 62.77 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 15 | 60, 120 | 10k, 100k | 0.0224 | 402.6 | 72.0 | 2.59 | 61.41 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5423 | 9728.0 | 122.9 | 29.02 | 62.09 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.5082 | 19340.4 | 74.6 | 0.00 | 61.52 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4361 | 13154.4 | 337.8 | 125.89 | 62.09 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.2806 | 14112.3 | 399.7 | 98.26 | 61.41 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0584 | 1667.0 | 167.2 | 10.67 | 61.86 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5948 | 9124.2 | 38.3 | 0.00 | 62.09 |
| `U4_CongestionHotspot_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.5685 | 8815.4 | 136.5 | 36.81 | 59.93 |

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

Hotspot corridors visible in heatmaps; overhead spikes under hub/burst TPs. U4 is the family's primary **corridor-contention** scenario.

## U5 — Workday Short {#u5-workday-short}

**Narrative:** a **short working day** — half-day shifts, morning-only economy, or cities where activity is concentrated in a few hours (markets, tourism, events).

**What it simulates:** `workDayLength = 14400` (4 h of office activity); simulation still runs 12 h but after the work window nodes return home and **stop generating work-related contacts**. BT range 7 m.

**Expected routing behaviour:** much lower baseline delivery (~15%) — less useful contact time. Shorter mean latencies (~2 h) because the active window is smaller; late messages find few relays.

**Contrast:** separates **how long the network is active** from density effects. Relevant for fairs, partial recovery, or scheduled-event DTN.

**Main lever:** `workDayLength=14400`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 81 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U5_WorkdayShort_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.1504 | 7343.5 | 72.6 | 0.00 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.1875 | 6676.7 | 65.4 | 0.00 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.1592 | 8237.7 | 73.8 | 0.00 | 62.54 |
| `U5_WorkdayShort_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.1508 | 7042.5 | 371.8 | 47.70 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0000 | nan | nan | 1.18 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.3485 | 4165.4 | 64.9 | 0.47 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.3497 | 8414.5 | 77.2 | 0.00 | 64.81 |
| `U5_WorkdayShort_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.2196 | 7949.0 | 49.0 | 0.00 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.1378 | 7818.2 | 307.2 | 34.14 | 62.66 |
| `U5_WorkdayShort_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0445 | 1716.7 | 146.7 | 7.42 | 60.84 |
| `U5_WorkdayShort_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.3649 | 5141.7 | 28.3 | 0.00 | 61.18 |
| `U5_WorkdayShort_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.3599 | 4205.1 | 70.7 | 0.79 | 61.29 |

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

Reduced active window lowers late-sim contacts; latency distribution shifts. U5 is the family's **temporal-window** stress scenario.

## U6 — Office Wait Heavy Tail {#u6-office-wait-heavy-tail}

**Narrative:** workers who **stay in the office a long time** with highly irregular durations — some remain for hours, others briefly (heavy-tailed **Pareto** wait distribution).

**What it simulates:** office waits `600–2400 s`, Pareto coefficient 1.1 (heavier tail than default 1.4); only 6 offices but long co-location; BT range 6 m; large buffer (`62M`), high TTL.

**Expected routing behaviour:** longer in-office contacts → relatively better delivery (~36% baseline) for protocols that exploit **sustained co-location**; lower road coverage (~58%) because nodes stay still longer.

**Contrast with U5:** U5 shortens the workday; U6 keeps a long day but changes **how idle time is distributed** inside offices.

**Main lever:** Pareto office waits (`officeMinWaitTime=600`, `officeMaxWaitTime=2400`, `officeWaitTimeParetoCoeff=1.1`)

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 81 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.3638 | 12408.3 | 75.5 | 0.00 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.3333 | 13464.8 | 90.9 | 0.00 | 59.70 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.3282 | 13178.3 | 68.6 | 0.00 | 57.89 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.2570 | 12269.6 | 437.0 | 97.82 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 15 | 60, 120 | 10k, 100k | 0.0183 | 257.7 | 97.1 | 2.76 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5412 | 8360.5 | 73.7 | 0.00 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.4781 | 18892.2 | 76.7 | 0.00 | 59.48 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.2825 | 11219.0 | 88.9 | 0.00 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.3146 | 12555.1 | 304.6 | 79.43 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0625 | 1672.5 | 56.1 | 4.41 | 57.78 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.5588 | 8024.2 | 35.9 | 0.00 | 57.66 |
| `U6_OfficeWaitHeavyTail_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.5501 | 8163.3 | 77.5 | 0.00 | 57.66 |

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

Long office stays increase co-location duration; delivery can improve under baseline TP. U6 tests **contact duration** rather than contact count.

## U7 — High Time Variance {#u7-high-time-variance}

**Narrative:** a city where **schedules do not align** — mixed remote/office work, rotating shifts, flex time. Morning and evening rushes are **smeared out**.

**What it simulates:** high `timeDiffSTD` (5400 s in settings) desynchronises departure/arrival times; ~8.25 h workday; BT range 11 m — easier pairwise contact but **less predictable** in time.

**Expected routing behaviour:** diffuse heatmaps without sharp rush peaks; delivery ~39% baseline; high variable latency. KPI spread across TPs is wider — prediction-based protocols (PRoPHET, MaxProp) suffer more than blind epidemic forwarding.

**Contrast with U1:** U1 has synchronised rush hours; U7 asks “what if there is **no clear peak**?”.

**Main lever:** `timeDiffSTD=3600` (high variance; see base settings for exact value)

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 81 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `U7_HighTimeVariance_HelsinkiDowntown__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.3923 | 14080.5 | 77.4 | 0.00 | 64.59 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.4271 | 10522.8 | 75.6 | 0.00 | 64.25 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.3837 | 14253.5 | 68.6 | 0.00 | 62.32 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.2961 | 12766.4 | 394.8 | 105.37 | 64.25 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0081 | 88.3 | 118.8 | 1.96 | 64.59 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6247 | 8821.5 | 149.6 | 49.61 | 62.43 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.4536 | 22055.3 | 80.1 | 0.00 | 61.52 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4052 | 14834.1 | 215.3 | 63.61 | 62.43 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.3316 | 14186.2 | 316.2 | 89.67 | 65.95 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0891 | 1672.6 | 100.8 | 9.86 | 66.17 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6330 | 9529.0 | 38.4 | 0.00 | 62.43 |
| `U7_HighTimeVariance_HelsinkiDowntown__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.6462 | 8701.7 | 81.8 | 2.70 | 62.66 |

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

Diffuse rush timing; KPI spread across TPs reflects timing uncertainty. U7 is the family's **schedule-entropy** scenario.

## Validation status

```bash
python3 scenarios/setup/regenerate_family_routes.py --map HelsinkiDowntown --apply --install
```

Report: `scenarios/analysis/reports/maps/map_assets_final_validation.md`  
  
QA figure (wiki): [validation](assets/urban/HelsinkiDowntown_validation.png)

## Notes for the paper

The urban family uses one Helsinki downtown OSM extract for all scenarios. Within-family differences reflect commuter density, office timing, buffer stress, and traffic profiles — not map swaps.

## Corpus size

7 base × 12 TP = **84** corpus settings in `corpus_v1/01_urban/` (plus 7 base files in `base_scenarios/01_urban/`).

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
  --settings scenarios/corpus_v1/01_urban/U1_CBD_Commuting_HelsinkiDowntown__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 01_urban \
  --zoom-mode roads
```

**Regenerate this wiki page:** `venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 01_urban`

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](08-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
