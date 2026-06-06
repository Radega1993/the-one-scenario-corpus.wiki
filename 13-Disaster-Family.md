# Disaster family (`05_disaster`)

Degraded urban mobility on a single HelsinkiDisrupted OSM extract (Kalasatama / Sörnäinen).

## Role in the benchmark

The disaster family models **disrupted urban response**: shelter areas, partitions, emergency routes, UAV/mule carriers, and critical TTL controls. It targets **constrained mobility**, hotspots, and low connectivity as methodological outcomes.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `05_disaster` |
| Map | `HelsinkiDisrupted` |
| Map type | OSM industrial / disrupted urban area |
| `worldSize` | 2067 × 2206 m |
| Main movement models | ShortestPathMapBasedMovement, MapRouteMovement |
| Corpus role | Environmental corpus |

![HelsinkiDisrupted map](assets/maps/HelsinkiDisrupted.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Industrial / harbour fabric, partial connectivity |
| Mobility compatibility | Shelter SPMM + MapRoute emergency/mule |
| Expected DTN/OppNet behaviour | Partitioning, low delivery, latency spikes |
| Main limitation | Synthetic disaster narrative, not post-disaster survey |

## Methodological note

Low delivery, high latency, and partitioning can be **expected outcomes** and should not be read as map errors by default.

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `D1_ShelterHotspots_EmergencyMobility` | Shelters + emergency routes | 80 | SPMM + MapRoute | [D1](#d1-shelter-hotspots-emergency-mobility) |
| `D2_PartitionedCity_MuleBridge` | Partitioned city | 71 | Partitions | [D2](#d2-partitioned-city-mule-bridge) |
| `D3_Aftershock_ErraticMobility` | Erratic mobility | 54 | SPMM erratic | [D3](#d3-aftershock-erratic-mobility) |
| `D4_MedicalTriage_TwoClasses` | Medical triage | 50 | Two classes | [D4](#d4-medical-triage-two-classes) |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted` | UAV mule route | 62 | `A_emergency_route.wkt` | [D5](#d5-uavmule-fast-route-helsinki-disrupted) |
| `D6_ShortTtlCritical_5to10min` | Short TTL critical | 54 | TTL 5–10 min | [D6](#d6-short-ttl-critical-5to10min) |
| `D7_HighLoad_TrafficStorm` | Traffic storm | 70 | High event rate | [D7](#d7-high-load-traffic-storm) |
| `D8_EmergencyBackbone_IntermittentBridges` | Emergency backbone | 80 | Intermittent CONN | [D8](#d8-emergency-backbone-intermittent-bridges) |
| `D9_Critical_1minTTL` | 1 min TTL | 44 | TTL 1 min | [D9](#d9-critical-1minttl) |

## Design intent — what each scenario simulates

All disaster scenarios share the **same map** (`HelsinkiDisrupted`: degraded OSM extract of Kalasatama / Sörnäinen, `worldSize` ~1711 × 1874 m). Differences between D1–D9 come from **mobility model, partitioning, carrier types, TTL policy, traffic load, and scheduled infrastructure events** — not from swapping cities. Each base is expanded with **12 traffic profiles (TP01–TP12)** that vary message load, TTL, and traffic patterns without changing mobility.

### Common mobility and communication model

Three mobility patterns appear across the family:

1. **Shelter / street SPMM** (`ShortestPathMapBasedMovement`): civilians near shelters (D1), erratic movement (D3), triage classes (D4), TTL/load stress (D6–D9).
2. **Fixed emergency carriers** (`MapRouteMovement`): responders/mules on `A_emergency_route.wkt` or `B_mule_route.wkt` (D1, D5).
3. **Partitioned clusters** (`ClusterMovement` + optional bridges): isolated groups (D2 mule, D8 intermittent `bb0` CONN events).

Communication is **opportunistic Bluetooth** on `bt0` (range 6–20 m depending on scenario). D8 adds logical interface `bb0` (`transmitRange = 0`) activated only by **`ExternalEventsQueue` CONN up/down** windows — modelling partial backbone restoration.

Low delivery, high latency, partitioning, and buffer drops are **often intentional** stress outcomes, not misconfiguration.

### Research questions by scenario

| Scenario | Primary research question |
|----------|---------------------------|
| **D1** | Can **shelter hotspots + emergency mules** sustain DTN in a disrupted city? |
| **D2** | Does a **single mobile mule** bridge two partitioned clusters? |
| **D3** | How does **erratic post-disaster movement** affect contact stability? |
| **D4** | Can routing distinguish **critical vs routine traffic** (two TTL classes)? |
| **D5** | Can **fast UAV mules** on an emergency route improve delivery? |
| **D6** | What happens with **5–10 minute critical TTL** messages? |
| **D7** | Can protocols survive a **traffic storm** (tiny buffers, extreme event rate)? |
| **D8** | Does **intermittent backbone restoration** (scheduled CONN windows) enable cross-partition relay? |
| **D9** | What is the failure mode at **1-minute TTL** (radical disaster control)? |

### Benchmark usage

- **Reference disaster:** D1 TP01 (shelters + carriers).
- **Partition / bridge:** D2 (mule) vs **D8** (intermittent infrastructure).
- **TTL axis:** D6 → D9 (escalating TTL stress); TP05 on any base.
- **Carrier stress:** D5 (UAV), D7 (buffer storm).
- **Controls:** TP12 (cross-group), TP04/TP10 (load extremes).

Per-scenario detail below; KPI tables and heatmaps follow the narrative in each section.

## Movement models

- **ShortestPathMapBasedMovement:** civilians near shelters (D1), erratic/disrupted movement (D3), triage classes (D4).
- **MapRouteMovement:** D1 mule/emergency routes, D5 UAV on `A_emergency_route.wkt`.
- **Partition / CONN events:** D2 mule bridge; D8 intermittent `bb0` backbone via `ExternalEventsQueue`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Urban graph |
| `A_emergency_route.wkt` | D5 UAV / emergency waypoints |
| `B_mule_route.wkt` | D1 secondary mule route |

Canonical: `scenarios/maps/wkt/HelsinkiDisrupted/`. Runtime: `data/HelsinkiDisrupted/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/05_disaster/` — 9 scenarios.
- **Corpus:** `scenarios/corpus_v1/05_disaster/` — × 12 TP → **108** settings.

Routing and spatial metrics use overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base has **12 traffic-profile variants**. Tables: manifest traffic params, **delivery / latency / overhead / drop** (`output_metrics.csv`), **`coverage_road_cells_pct`** (`spatial_occupancy_metrics.csv`). Heatmaps: analysis pipeline (`--zoom-mode roads`).

## D1 — Shelter Hotspots Emergency Mobility {#d1-shelter-hotspots-emergency-mobility}

**Narrative:** **Post-disaster shelters** — civilians cluster near three shelter zones while emergency responders and aid mules follow fixed routes between hotspots.

**What it simulates:** 80 hosts: 70 civilians in 3 shelter SPMM groups + 4 on `A_emergency_route.wkt` + 6 mules on `B_mule_route.wkt`, 12 h sim, BT range 10 m.

**Expected routing behaviour:** Good delivery (~86% TP01), latency ~38 min, high coverage ~89%. Shelter clustering plus mule corridors create local mixing with emergency relay paths.

**Contrast:** D1 = shelter + mule reference; D2 = **partitions without shelters**; D5 = **UAV instead of ground mules**.

**Main lever:** SPMM shelter groups + dual MapRoute carriers

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 80 |
| Groups | 3 shelters + emergency + mule |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D1_ShelterHotspots_EmergencyMobility__TP01_Baseline` | TP01 | 80 | 7200 | 60, 120 | 50k, 150k | 0.8580 | 2301.3 | 77.7 | 0.00 | 89.08 |
| `D1_ShelterHotspots_EmergencyMobility__TP02_LowLoad` | TP02 | 80 | 21600 | 300, 600 | 10k, 100k | 0.8333 | 2249.3 | 81.0 | 0.00 | 89.08 |
| `D1_ShelterHotspots_EmergencyMobility__TP03_ManySmall` | TP03 | 80 | 7200 | 10, 30 | 1k, 10k | 0.8479 | 2403.8 | 78.1 | 0.00 | 89.01 |
| `D1_ShelterHotspots_EmergencyMobility__TP04_FewLarge` | TP04 | 80 | 14400 | 180, 300 | 500k, 2M | 0.5642 | 3128.0 | 773.9 | 420.27 | 89.08 |
| `D1_ShelterHotspots_EmergencyMobility__TP05_CriticalTTL` | TP05 | 80 | 5 | 60, 120 | 10k, 100k | 0.0206 | 149.9 | 58.8 | 2.20 | 89.08 |
| `D1_ShelterHotspots_EmergencyMobility__TP06_OneToMany` | TP06 | 80 | 7200 | 30, 60 | 10k, 100k | 0.8969 | 2421.6 | 86.8 | 9.63 | 90.61 |
| `D1_ShelterHotspots_EmergencyMobility__TP07_BurstWindow` | TP07 | 80 | 7200 | 5, 15 | 50k, 150k | 0.9093 | 2392.4 | 78.2 | 0.00 | 89.74 |
| `D1_ShelterHotspots_EmergencyMobility__TP08_HubTarget` | TP08 | 80 | 7200 | 30, 60 | 50k, 150k | 0.7897 | 2776.0 | 488.9 | 346.83 | 90.61 |
| `D1_ShelterHotspots_EmergencyMobility__TP09_Bimodal` | TP09 | 80 | 7200 | 60, 120 | 10k, 50k | 0.6048 | 3710.8 | 635.8 | 364.96 | 88.65 |
| `D1_ShelterHotspots_EmergencyMobility__TP10_Storm` | TP10 | 80 | 60 | 5, 10 | 100k, 500k | 0.5767 | 2170.3 | 80.3 | 46.08 | 89.01 |
| `D1_ShelterHotspots_EmergencyMobility__TP11_ManyToOne` | TP11 | 80 | 7200 | 30, 60 | 10k, 100k | 0.8763 | 2458.8 | 75.6 | 0.00 | 90.61 |
| `D1_ShelterHotspots_EmergencyMobility__TP12_GroupToGroup` | TP12 | 80 | 7200 | 60, 120 | 50k, 150k | 0.9489 | 2389.4 | 73.7 | 0.00 | 89.37 |

### Spatial heatmaps

**TP01 — Baseline**

![D1_ShelterHotspots_EmergencyMobility__TP01_Baseline](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP01_Baseline.png)

**TP02 — LowLoad**

![D1_ShelterHotspots_EmergencyMobility__TP02_LowLoad](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP02_LowLoad.png)

**TP03 — ManySmall**

![D1_ShelterHotspots_EmergencyMobility__TP03_ManySmall](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP03_ManySmall.png)

**TP04 — FewLarge**

![D1_ShelterHotspots_EmergencyMobility__TP04_FewLarge](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D1_ShelterHotspots_EmergencyMobility__TP05_CriticalTTL](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D1_ShelterHotspots_EmergencyMobility__TP06_OneToMany](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D1_ShelterHotspots_EmergencyMobility__TP07_BurstWindow](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D1_ShelterHotspots_EmergencyMobility__TP08_HubTarget](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP08_HubTarget.png)

**TP09 — Bimodal**

![D1_ShelterHotspots_EmergencyMobility__TP09_Bimodal](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP09_Bimodal.png)

**TP10 — Storm**

![D1_ShelterHotspots_EmergencyMobility__TP10_Storm](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP10_Storm.png)

**TP11 — ManyToOne**

![D1_ShelterHotspots_EmergencyMobility__TP11_ManyToOne](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D1_ShelterHotspots_EmergencyMobility__TP12_GroupToGroup](assets/disaster/heatmaps/D1_ShelterHotspots_EmergencyMobility/D1_ShelterHotspots_EmergencyMobility__TP12_GroupToGroup.png)

### Interpretation

Heatmaps cluster at shelter zones and emergency corridors; post-repair map-aware mobility.

## D2 — Partitioned City Mule Bridge {#d2-partitioned-city-mule-bridge}

**Narrative:** **City cut in two** — two refugee clusters with a single fast mule roaming the full map as the only bridge.

**What it simulates:** 71 hosts: 35+35 in `ClusterMovement` partitions + 1 mule SPMM (2–4 m/s), 12 h sim.

**Expected routing behaviour:** Moderate delivery (~50% TP01), low latency (~10 min), **low coverage ~32%** (two lobes). Cross-partition delivery depends entirely on the lone mule.

**Contrast:** D2 = continuous mule; D8 = **scheduled backbone windows** instead of always-on bridge.

**Main lever:** ClusterMovement partitions + single mule

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 71 |
| Partitions | 2 × 35 + 1 mule |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D2_PartitionedCity_MuleBridge__TP01_Baseline` | TP01 | 71 | 7200 | 60, 120 | 50k, 150k | 0.5010 | 602.9 | 66.9 | 0.00 | 31.59 |
| `D2_PartitionedCity_MuleBridge__TP02_LowLoad` | TP02 | 71 | 21600 | 300, 600 | 10k, 100k | 0.4842 | 605.7 | 69.8 | 0.00 | 30.42 |
| `D2_PartitionedCity_MuleBridge__TP03_ManySmall` | TP03 | 71 | 7200 | 10, 30 | 1k, 10k | 0.4801 | 581.1 | 69.9 | 0.00 | 29.77 |
| `D2_PartitionedCity_MuleBridge__TP04_FewLarge` | TP04 | 71 | 14400 | 180, 300 | 500k, 2M | 0.3791 | 867.1 | 2147.0 | 800.09 | 30.35 |
| `D2_PartitionedCity_MuleBridge__TP05_CriticalTTL` | TP05 | 71 | 5 | 60, 120 | 10k, 100k | 0.0903 | 161.3 | 57.7 | 6.21 | 31.59 |
| `D2_PartitionedCity_MuleBridge__TP06_OneToMany` | TP06 | 71 | 7200 | 30, 60 | 10k, 100k | 0.4918 | 623.2 | 180.5 | 56.68 | 31.59 |
| `D2_PartitionedCity_MuleBridge__TP07_BurstWindow` | TP07 | 71 | 7200 | 5, 15 | 50k, 150k | 0.4866 | 558.6 | 69.9 | 0.00 | 31.00 |
| `D2_PartitionedCity_MuleBridge__TP08_HubTarget` | TP08 | 71 | 7200 | 30, 60 | 50k, 150k | 0.4381 | 552.2 | 199.0 | 54.79 | 31.59 |
| `D2_PartitionedCity_MuleBridge__TP09_Bimodal` | TP09 | 71 | 7200 | 60, 120 | 10k, 50k | 0.4175 | 901.0 | 1614.9 | 659.55 | 32.46 |
| `D2_PartitionedCity_MuleBridge__TP10_Storm` | TP10 | 71 | 60 | 5, 10 | 100k, 500k | 0.4442 | 766.6 | 306.5 | 135.42 | 31.66 |
| `D2_PartitionedCity_MuleBridge__TP11_ManyToOne` | TP11 | 71 | 7200 | 30, 60 | 10k, 100k | 0.4959 | 627.1 | 67.5 | 0.00 | 31.59 |
| `D2_PartitionedCity_MuleBridge__TP12_GroupToGroup` | TP12 | 71 | 7200 | 60, 120 | 50k, 150k | 0.0000 | nan | nan | 0.00 | 31.59 |

### Spatial heatmaps

**TP01 — Baseline**

![D2_PartitionedCity_MuleBridge__TP01_Baseline](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP01_Baseline.png)

**TP02 — LowLoad**

![D2_PartitionedCity_MuleBridge__TP02_LowLoad](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP02_LowLoad.png)

**TP03 — ManySmall**

![D2_PartitionedCity_MuleBridge__TP03_ManySmall](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP03_ManySmall.png)

**TP04 — FewLarge**

![D2_PartitionedCity_MuleBridge__TP04_FewLarge](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D2_PartitionedCity_MuleBridge__TP05_CriticalTTL](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D2_PartitionedCity_MuleBridge__TP06_OneToMany](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D2_PartitionedCity_MuleBridge__TP07_BurstWindow](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D2_PartitionedCity_MuleBridge__TP08_HubTarget](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP08_HubTarget.png)

**TP09 — Bimodal**

![D2_PartitionedCity_MuleBridge__TP09_Bimodal](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP09_Bimodal.png)

**TP10 — Storm**

![D2_PartitionedCity_MuleBridge__TP10_Storm](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP10_Storm.png)

**TP11 — ManyToOne**

![D2_PartitionedCity_MuleBridge__TP11_ManyToOne](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D2_PartitionedCity_MuleBridge__TP12_GroupToGroup](assets/disaster/heatmaps/D2_PartitionedCity_MuleBridge/D2_PartitionedCity_MuleBridge__TP12_GroupToGroup.png)

### Interpretation

Low cross-partition delivery by design; spatial coverage split by partition.

## D3 — Aftershock Erratic Mobility {#d3-aftershock-erratic-mobility}

**Narrative:** **Aftershock chaos** — civilians move unpredictably with very wide speed and wait ranges after initial disruption.

**What it simulates:** 54 hosts, SPMM, speed 0.1–3.5 m/s, `waitTime` 0–900 s, base `msgTtl = 30` min, BT range 8 m.

**Expected routing behaviour:** High delivery (~94% TP01), latency ~43 min, coverage ~84%. Erratic movement still yields frequent contacts on the urban graph.

**Contrast:** D3 = mobility randomness; D6/D9 = **TTL randomness** with calmer movement.

**Main lever:** Wide SPMM speed/wait ranges

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 54 |
| Speed | 0.1–3.5 m/s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D3_Aftershock_ErraticMobility__TP01_Baseline` | TP01 | 54 | 7200 | 60, 120 | 50k, 150k | 0.9427 | 2603.4 | 51.9 | 0.00 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP02_LowLoad` | TP02 | 54 | 21600 | 300, 600 | 10k, 100k | 0.9175 | 2644.8 | 53.0 | 0.00 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP03_ManySmall` | TP03 | 54 | 7200 | 10, 30 | 1k, 10k | 0.9270 | 3037.6 | 51.7 | 0.00 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP04_FewLarge` | TP04 | 54 | 14400 | 180, 300 | 500k, 2M | 0.6851 | 3863.4 | 222.5 | 141.85 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP05_CriticalTTL` | TP05 | 54 | 5 | 60, 120 | 10k, 100k | 0.0204 | 133.6 | 36.1 | 1.73 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP06_OneToMany` | TP06 | 54 | 7200 | 30, 60 | 10k, 100k | 0.9443 | 2560.8 | 55.5 | 4.45 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP07_BurstWindow` | TP07 | 54 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 3153.7 | 52.0 | 0.00 | 84.50 |
| `D3_Aftershock_ErraticMobility__TP08_HubTarget` | TP08 | 54 | 7200 | 30, 60 | 50k, 150k | 0.8351 | 3251.4 | 184.3 | 127.61 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP09_Bimodal` | TP09 | 54 | 7200 | 60, 120 | 10k, 50k | 0.6934 | 4566.5 | 179.6 | 110.38 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP10_Storm` | TP10 | 54 | 60 | 5, 10 | 100k, 500k | 0.4528 | 2179.3 | 33.4 | 15.62 | 84.28 |
| `D3_Aftershock_ErraticMobility__TP11_ManyToOne` | TP11 | 54 | 7200 | 30, 60 | 10k, 100k | 0.9433 | 2727.0 | 57.0 | 6.48 | 84.21 |
| `D3_Aftershock_ErraticMobility__TP12_GroupToGroup` | TP12 | 54 | 7200 | 60, 120 | 50k, 150k | 0.9346 | 2745.4 | 52.6 | 0.00 | 84.86 |

### Spatial heatmaps

**TP01 — Baseline**

![D3_Aftershock_ErraticMobility__TP01_Baseline](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP01_Baseline.png)

**TP02 — LowLoad**

![D3_Aftershock_ErraticMobility__TP02_LowLoad](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP02_LowLoad.png)

**TP03 — ManySmall**

![D3_Aftershock_ErraticMobility__TP03_ManySmall](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP03_ManySmall.png)

**TP04 — FewLarge**

![D3_Aftershock_ErraticMobility__TP04_FewLarge](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D3_Aftershock_ErraticMobility__TP05_CriticalTTL](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D3_Aftershock_ErraticMobility__TP06_OneToMany](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D3_Aftershock_ErraticMobility__TP07_BurstWindow](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D3_Aftershock_ErraticMobility__TP08_HubTarget](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP08_HubTarget.png)

**TP09 — Bimodal**

![D3_Aftershock_ErraticMobility__TP09_Bimodal](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP09_Bimodal.png)

**TP10 — Storm**

![D3_Aftershock_ErraticMobility__TP10_Storm](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP10_Storm.png)

**TP11 — ManyToOne**

![D3_Aftershock_ErraticMobility__TP11_ManyToOne](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D3_Aftershock_ErraticMobility__TP12_GroupToGroup](assets/disaster/heatmaps/D3_Aftershock_ErraticMobility/D3_Aftershock_ErraticMobility__TP12_GroupToGroup.png)

### Interpretation

Diffuse occupancy; unstable contact graphs across TPs.

## D4 — Medical Triage Two Classes {#d4-medical-triage-two-classes}

**Narrative:** **Medical triage** — small responder team sends critical short-TTL messages; civilians carry routine long-TTL traffic.

**What it simulates:** 50 hosts: 10 medics (`msgTtl = 10` min) + 40 civilians (`msgTtl = 720` min), dual event generators (`C` critical, `R` routine).

**Expected routing behaviour:** High delivery (~94% TP01), latency ~46 min, coverage ~86%. Two TTL classes create bimodal latency in KPI tables.

**Contrast:** D4 = two message classes; D6 = **all critical TTL**; D9 = **extreme 1 min TTL**.

**Main lever:** Dual group `msgTtl` + dual generators

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 50 |
| Medics / civilians | 10 / 40 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D4_MedicalTriage_TwoClasses__TP01_Baseline` | TP01 | 50 | 7200 | 60, 120 | 50k, 150k | 0.9412 | 2766.4 | 48.0 | 0.00 | 86.03 |
| `D4_MedicalTriage_TwoClasses__TP02_LowLoad` | TP02 | 50 | 21600 | 300, 600 | 10k, 100k | 0.9167 | 3049.9 | 49.2 | 0.00 | 85.66 |
| `D4_MedicalTriage_TwoClasses__TP03_ManySmall` | TP03 | 50 | 7200 | 10, 30 | 1k, 10k | 0.9362 | 2772.2 | 48.0 | 0.00 | 85.66 |
| `D4_MedicalTriage_TwoClasses__TP04_FewLarge` | TP04 | 50 | 14400 | 180, 300 | 500k, 2M | 0.6243 | 4179.9 | 327.9 | 194.48 | 85.66 |
| `D4_MedicalTriage_TwoClasses__TP05_CriticalTTL` | TP05 | 50 | 5 | 60, 120 | 10k, 100k | 0.0084 | 169.6 | 85.2 | 1.71 | 86.03 |
| `D4_MedicalTriage_TwoClasses__TP06_OneToMany` | TP06 | 50 | 7200 | 30, 60 | 10k, 100k | 0.9392 | 2540.7 | 62.7 | 14.48 | 86.32 |
| `D4_MedicalTriage_TwoClasses__TP07_BurstWindow` | TP07 | 50 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 2877.5 | 48.0 | 0.00 | 86.46 |
| `D4_MedicalTriage_TwoClasses__TP08_HubTarget` | TP08 | 50 | 7200 | 30, 60 | 50k, 150k | 0.8309 | 2881.1 | 231.8 | 168.40 | 86.32 |
| `D4_MedicalTriage_TwoClasses__TP09_Bimodal` | TP09 | 50 | 7200 | 60, 120 | 10k, 50k | 0.6637 | 3940.6 | 253.2 | 156.52 | 86.03 |
| `D4_MedicalTriage_TwoClasses__TP10_Storm` | TP10 | 50 | 60 | 5, 10 | 100k, 500k | 0.5272 | 2165.8 | 40.6 | 21.77 | 85.95 |
| `D4_MedicalTriage_TwoClasses__TP11_ManyToOne` | TP11 | 50 | 7200 | 30, 60 | 10k, 100k | 0.9258 | 2354.1 | 62.6 | 14.26 | 86.32 |
| `D4_MedicalTriage_TwoClasses__TP12_GroupToGroup` | TP12 | 50 | 7200 | 60, 120 | 50k, 150k | 0.9468 | 2530.0 | 47.9 | 0.00 | 85.66 |

### Spatial heatmaps

**TP01 — Baseline**

![D4_MedicalTriage_TwoClasses__TP01_Baseline](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP01_Baseline.png)

**TP02 — LowLoad**

![D4_MedicalTriage_TwoClasses__TP02_LowLoad](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP02_LowLoad.png)

**TP03 — ManySmall**

![D4_MedicalTriage_TwoClasses__TP03_ManySmall](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP03_ManySmall.png)

**TP04 — FewLarge**

![D4_MedicalTriage_TwoClasses__TP04_FewLarge](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D4_MedicalTriage_TwoClasses__TP05_CriticalTTL](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D4_MedicalTriage_TwoClasses__TP06_OneToMany](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D4_MedicalTriage_TwoClasses__TP07_BurstWindow](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D4_MedicalTriage_TwoClasses__TP08_HubTarget](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP08_HubTarget.png)

**TP09 — Bimodal**

![D4_MedicalTriage_TwoClasses__TP09_Bimodal](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP09_Bimodal.png)

**TP10 — Storm**

![D4_MedicalTriage_TwoClasses__TP10_Storm](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP10_Storm.png)

**TP11 — ManyToOne**

![D4_MedicalTriage_TwoClasses__TP11_ManyToOne](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D4_MedicalTriage_TwoClasses__TP12_GroupToGroup](assets/disaster/heatmaps/D4_MedicalTriage_TwoClasses/D4_MedicalTriage_TwoClasses__TP12_GroupToGroup.png)

### Interpretation

Bimodal contact behaviour; KPI spread between student-like fast and staff-like slow layers.

## D5 — UAV Mule Fast Route {#d5-uavmule-fast-route-helsinki-disrupted}

**Narrative:** **UAV relay** — two fast aerial mules loop on `A_emergency_route.wkt` while civilians move on streets below.

**What it simulates:** 62 hosts: 60 SPMM civilians + 2 UAV `MapRouteMovement` at 12–18 m/s, buffer 200M on UAV group.

**Expected routing behaviour:** Very high delivery (~97% TP01), low latency (~19 min), coverage ~91%. Bright corridor along emergency WKT in heatmaps.

**Contrast:** D5 = aerial fast carrier; D1/D2 = **ground mules**; D8 = **infrastructure link** not mobile UAV.

**Main lever:** MapRoute UAV high speed on `A_emergency_route.wkt`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 62 |
| UAV speed | 12–18 m/s |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP01_Baseline` | TP01 | 62 | 7200 | 60, 120 | 50k, 150k | 0.9729 | 1113.2 | 60.0 | 0.00 | 90.68 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP02_LowLoad` | TP02 | 62 | 21600 | 300, 600 | 10k, 100k | 0.9684 | 1149.3 | 60.3 | 0.00 | 89.96 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP03_ManySmall` | TP03 | 62 | 7200 | 10, 30 | 1k, 10k | 0.9706 | 1201.3 | 60.0 | 0.00 | 89.01 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP04_FewLarge` | TP04 | 62 | 14400 | 180, 300 | 500k, 2M | 0.7956 | 1866.8 | 431.9 | 329.49 | 89.59 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP05_CriticalTTL` | TP05 | 62 | 5 | 60, 120 | 10k, 100k | 0.0522 | 154.3 | 46.3 | 3.41 | 90.68 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP06_OneToMany` | TP06 | 62 | 7200 | 30, 60 | 10k, 100k | 0.9742 | 1161.6 | 84.9 | 26.62 | 91.41 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP07_BurstWindow` | TP07 | 62 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1279.6 | 60.0 | 0.00 | 92.29 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP08_HubTarget` | TP08 | 62 | 7200 | 30, 60 | 50k, 150k | 0.8990 | 1640.4 | 366.9 | 298.80 | 91.41 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP09_Bimodal` | TP09 | 62 | 7200 | 60, 120 | 10k, 50k | 0.7979 | 2160.1 | 383.9 | 287.74 | 90.39 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP10_Storm` | TP10 | 62 | 60 | 5, 10 | 100k, 500k | 0.7931 | 1884.7 | 50.5 | 40.01 | 90.47 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP11_ManyToOne` | TP11 | 62 | 7200 | 30, 60 | 10k, 100k | 0.9629 | 1140.8 | 95.3 | 36.67 | 91.41 |
| `D5_UAVMule_FastRoute_HelsinkiDisrupted__TP12_GroupToGroup` | TP12 | 62 | 7200 | 60, 120 | 50k, 150k | 0.9877 | 723.1 | 59.2 | 0.00 | 89.08 |

### Spatial heatmaps

**TP01 — Baseline**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP01_Baseline](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP01_Baseline.png)

**TP02 — LowLoad**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP02_LowLoad](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP02_LowLoad.png)

**TP03 — ManySmall**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP03_ManySmall](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP03_ManySmall.png)

**TP04 — FewLarge**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP04_FewLarge](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP05_CriticalTTL](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP06_OneToMany](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP07_BurstWindow](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP08_HubTarget](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP08_HubTarget.png)

**TP09 — Bimodal**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP09_Bimodal](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP09_Bimodal.png)

**TP10 — Storm**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP10_Storm](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP10_Storm.png)

**TP11 — ManyToOne**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP11_ManyToOne](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D5_UAVMule_FastRoute_HelsinkiDisrupted__TP12_GroupToGroup](assets/disaster/heatmaps/D5_UAVMule_FastRoute_HelsinkiDisrupted/D5_UAVMule_FastRoute_HelsinkiDisrupted__TP12_GroupToGroup.png)

### Interpretation

Bright corridor along emergency WKT; UAV-dominated spatial replay.

## D6 — Short TTL Critical {#d6-short-ttl-critical-5to10min}

**Narrative:** **Critical alerts** — small messages with 5–10 minute TTL in a 4 h disaster window.

**What it simulates:** 54 hosts, SPMM, base `msgTtl = 7` min, messages 0.5–5 kB, 4 h sim, BT range 8 m.

**Expected routing behaviour:** High delivery (~95% TP01 under profile TTL), latency ~12 min. **TP05 collapses delivery** — TTL stress benchmark.

**Contrast:** D6 = short TTL all hosts; D4 = **mixed classes**; D9 = **1 min radical TTL**.

**Main lever:** Base `msgTtl` 7 min, small event sizes

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 54 |
| Simulation | 4 h |
| Base msgTtl | 7 min |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D6_ShortTtlCritical_5to10min__TP01_Baseline` | TP01 | 54 | 7200 | 60, 120 | 50k, 150k | 0.9503 | 739.3 | 51.8 | 0.00 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP02_LowLoad` | TP02 | 54 | 21600 | 300, 600 | 10k, 100k | 0.9688 | 864.4 | 51.5 | 0.00 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP03_ManySmall` | TP03 | 54 | 7200 | 10, 30 | 1k, 10k | 0.9427 | 752.6 | 52.1 | 0.00 | 79.33 |
| `D6_ShortTtlCritical_5to10min__TP04_FewLarge` | TP04 | 54 | 14400 | 180, 300 | 500k, 2M | 0.8000 | 929.4 | 599.2 | 448.80 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP05_CriticalTTL` | TP05 | 54 | 5 | 60, 120 | 10k, 100k | 0.1553 | 162.2 | 34.8 | 6.31 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP06_OneToMany` | TP06 | 54 | 7200 | 30, 60 | 10k, 100k | 0.9508 | 729.3 | 52.2 | 0.00 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP07_BurstWindow` | TP07 | 54 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 817.1 | 52.0 | 0.00 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP08_HubTarget` | TP08 | 54 | 7200 | 30, 60 | 50k, 150k | 0.9508 | 691.9 | 51.6 | 0.00 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP09_Bimodal` | TP09 | 54 | 7200 | 60, 120 | 10k, 50k | 0.8177 | 869.2 | 480.4 | 360.10 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP10_Storm` | TP10 | 54 | 60 | 5, 10 | 100k, 500k | 0.6781 | 1084.7 | 213.1 | 141.81 | 78.82 |
| `D6_ShortTtlCritical_5to10min__TP11_ManyToOne` | TP11 | 54 | 7200 | 30, 60 | 10k, 100k | 0.9446 | 713.8 | 51.8 | 0.00 | 77.00 |
| `D6_ShortTtlCritical_5to10min__TP12_GroupToGroup` | TP12 | 54 | 7200 | 60, 120 | 50k, 150k | 0.9308 | 725.9 | 53.2 | 0.00 | 77.00 |

### Spatial heatmaps

**TP01 — Baseline**

![D6_ShortTtlCritical_5to10min__TP01_Baseline](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP01_Baseline.png)

**TP02 — LowLoad**

![D6_ShortTtlCritical_5to10min__TP02_LowLoad](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP02_LowLoad.png)

**TP03 — ManySmall**

![D6_ShortTtlCritical_5to10min__TP03_ManySmall](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP03_ManySmall.png)

**TP04 — FewLarge**

![D6_ShortTtlCritical_5to10min__TP04_FewLarge](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D6_ShortTtlCritical_5to10min__TP05_CriticalTTL](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D6_ShortTtlCritical_5to10min__TP06_OneToMany](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D6_ShortTtlCritical_5to10min__TP07_BurstWindow](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D6_ShortTtlCritical_5to10min__TP08_HubTarget](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP08_HubTarget.png)

**TP09 — Bimodal**

![D6_ShortTtlCritical_5to10min__TP09_Bimodal](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP09_Bimodal.png)

**TP10 — Storm**

![D6_ShortTtlCritical_5to10min__TP10_Storm](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP10_Storm.png)

**TP11 — ManyToOne**

![D6_ShortTtlCritical_5to10min__TP11_ManyToOne](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D6_ShortTtlCritical_5to10min__TP12_GroupToGroup](assets/disaster/heatmaps/D6_ShortTtlCritical_5to10min/D6_ShortTtlCritical_5to10min__TP12_GroupToGroup.png)

### Interpretation

TP05/TP09 drive delivery collapse; heatmaps similar to D3 but routing fails earlier.

## D7 — High Load Traffic Storm {#d7-high-load-traffic-storm}

**Narrative:** **Traffic storm** — extremely frequent message generation stresses tiny buffers during disaster response.

**What it simulates:** 70 hosts, SPMM, `bufferSize = 16M`, event interval 2–8 s, 4 h sim, BT range 6 m.

**Expected routing behaviour:** High delivery (~96% TP01), low latency (~10 min), coverage ~81%. Drops rise under TP04/TP10 despite moderate spatial coverage.

**Contrast:** D7 = **load/buffer** stress; D6/D9 = **TTL** stress; D3 = mobility stress.

**Main lever:** Tiny `Events1.interval` (2–8 s), small buffer

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 70 |
| Buffer | 16M |
| Simulation | 4 h |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D7_HighLoad_TrafficStorm__TP01_Baseline` | TP01 | 70 | 7200 | 60, 120 | 50k, 150k | 0.9565 | 627.2 | 94.6 | 25.60 | 81.30 |
| `D7_HighLoad_TrafficStorm__TP02_LowLoad` | TP02 | 70 | 21600 | 300, 600 | 10k, 100k | 0.9697 | 668.8 | 66.2 | 0.00 | 81.51 |
| `D7_HighLoad_TrafficStorm__TP03_ManySmall` | TP03 | 70 | 7200 | 10, 30 | 1k, 10k | 0.9542 | 641.1 | 68.3 | 0.00 | 81.00 |
| `D7_HighLoad_TrafficStorm__TP04_FewLarge` | TP04 | 70 | 14400 | 180, 300 | 500k, 2M | 0.4483 | 899.5 | 1422.6 | 620.22 | 81.51 |
| `D7_HighLoad_TrafficStorm__TP05_CriticalTTL` | TP05 | 70 | 5 | 60, 120 | 10k, 100k | 0.1242 | 122.5 | 59.7 | 8.20 | 81.30 |
| `D7_HighLoad_TrafficStorm__TP06_OneToMany` | TP06 | 70 | 7200 | 30, 60 | 10k, 100k | 0.9323 | 569.1 | 256.0 | 177.48 | 82.46 |
| `D7_HighLoad_TrafficStorm__TP07_BurstWindow` | TP07 | 70 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 815.4 | 68.0 | 0.00 | 81.51 |
| `D7_HighLoad_TrafficStorm__TP08_HubTarget` | TP08 | 70 | 7200 | 30, 60 | 50k, 150k | 0.6585 | 697.9 | 1533.3 | 977.23 | 82.46 |
| `D7_HighLoad_TrafficStorm__TP09_Bimodal` | TP09 | 70 | 7200 | 60, 120 | 10k, 50k | 0.7760 | 723.0 | 1091.5 | 798.85 | 81.08 |
| `D7_HighLoad_TrafficStorm__TP10_Storm` | TP10 | 70 | 60 | 5, 10 | 100k, 500k | 0.4470 | 1002.0 | 355.6 | 158.03 | 81.30 |
| `D7_HighLoad_TrafficStorm__TP11_ManyToOne` | TP11 | 70 | 7200 | 30, 60 | 10k, 100k | 0.9231 | 575.1 | 251.5 | 171.53 | 82.46 |
| `D7_HighLoad_TrafficStorm__TP12_GroupToGroup` | TP12 | 70 | 7200 | 60, 120 | 50k, 150k | 0.9560 | 648.2 | 69.6 | 1.50 | 81.88 |

### Spatial heatmaps

**TP01 — Baseline**

![D7_HighLoad_TrafficStorm__TP01_Baseline](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP01_Baseline.png)

**TP02 — LowLoad**

![D7_HighLoad_TrafficStorm__TP02_LowLoad](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP02_LowLoad.png)

**TP03 — ManySmall**

![D7_HighLoad_TrafficStorm__TP03_ManySmall](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP03_ManySmall.png)

**TP04 — FewLarge**

![D7_HighLoad_TrafficStorm__TP04_FewLarge](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D7_HighLoad_TrafficStorm__TP05_CriticalTTL](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D7_HighLoad_TrafficStorm__TP06_OneToMany](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D7_HighLoad_TrafficStorm__TP07_BurstWindow](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D7_HighLoad_TrafficStorm__TP08_HubTarget](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP08_HubTarget.png)

**TP09 — Bimodal**

![D7_HighLoad_TrafficStorm__TP09_Bimodal](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP09_Bimodal.png)

**TP10 — Storm**

![D7_HighLoad_TrafficStorm__TP10_Storm](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP10_Storm.png)

**TP11 — ManyToOne**

![D7_HighLoad_TrafficStorm__TP11_ManyToOne](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D7_HighLoad_TrafficStorm__TP12_GroupToGroup](assets/disaster/heatmaps/D7_HighLoad_TrafficStorm/D7_HighLoad_TrafficStorm__TP12_GroupToGroup.png)

### Interpretation

High drop under storm/burst TPs despite moderate spatial coverage.

## D8 — Emergency Backbone Intermittent Bridges {#d8-emergency-backbone-intermittent-bridges}

**Narrative:** **Partial infrastructure return** — two isolated refugee partitions stay disconnected for 6 h, then **intermittent backbone gateways** (`bb0` CONN up/down) open scheduled cross-partition windows.

**What it simulates:** 80 hosts: 40+40 in `ClusterMovement` partitions, dual interfaces (`bt0` + logical `bb0` with `transmitRange = 0`). `ExternalEventsQueue` from `D8_emergency_backbone_events.txt` — 600 s up windows from t=21600 s. Validated: **0 inter-partition contacts before backbone, 12 after**.

**Expected routing behaviour:** High delivery (~98% TP01), latency ~57 min, **low coverage ~3.4%** (cluster-bound mobility). Intermittent bridges enable epidemic relay; TP05 drops to ~19%; TP07 reaches 100%.

**Contrast:** D8 = scheduled infrastructure; D2 = **single mobile mule**; replaces legacy `D8_InfrastructureReturns` (~49% delivery).

**Main lever:** ExternalEventsQueue CONN up/down on `bb0`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 80 |
| Backbone start | 21600 s (6 h) |
| Inter-partition contacts post-backbone | 12 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D8_EmergencyBackbone_IntermittentBridges__TP01_Baseline` | TP01 | 80 | 7200 | 60, 120 | 50k, 150k | 0.9815 | 3430.5 | 77.5 | 0.00 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP02_LowLoad` | TP02 | 80 | 21600 | 300, 600 | 10k, 100k | 0.9688 | 3689.5 | 78.8 | 0.00 | 3.52 |
| `D8_EmergencyBackbone_IntermittentBridges__TP03_ManySmall` | TP03 | 80 | 7200 | 10, 30 | 1k, 10k | 0.9737 | 3450.8 | 78.1 | 0.00 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP04_FewLarge` | TP04 | 80 | 14400 | 180, 300 | 500k, 2M | 0.6257 | 5914.5 | 2486.5 | 96.20 | 3.48 |
| `D8_EmergencyBackbone_IntermittentBridges__TP05_CriticalTTL` | TP05 | 80 | 5 | 60, 120 | 10k, 100k | 0.1893 | 160.7 | 65.7 | 106.14 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP06_OneToMany` | TP06 | 80 | 7200 | 30, 60 | 10k, 100k | 0.9608 | 3390.7 | 328.5 | 76.80 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP07_BurstWindow` | TP07 | 80 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 6136.7 | 78.0 | 0.00 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP08_HubTarget` | TP08 | 80 | 7200 | 30, 60 | 50k, 150k | 0.8082 | 4665.0 | 2388.9 | 97.91 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP09_Bimodal` | TP09 | 80 | 7200 | 60, 120 | 10k, 50k | 0.7216 | 5829.8 | 2148.4 | 97.72 | 3.52 |
| `D8_EmergencyBackbone_IntermittentBridges__TP10_Storm` | TP10 | 80 | 60 | 5, 10 | 100k, 500k | 0.5512 | 958.2 | 499.1 | 98.98 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP11_ManyToOne` | TP11 | 80 | 7200 | 30, 60 | 10k, 100k | 0.9608 | 3163.8 | 266.9 | 71.89 | 3.44 |
| `D8_EmergencyBackbone_IntermittentBridges__TP12_GroupToGroup` | TP12 | 80 | 7200 | 60, 120 | 50k, 150k | 0.9632 | 6254.1 | 79.2 | 0.00 | 3.40 |

### Spatial heatmaps

**TP01 — Baseline**

![D8_EmergencyBackbone_IntermittentBridges__TP01_Baseline](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP01_Baseline.png)

**TP02 — LowLoad**

![D8_EmergencyBackbone_IntermittentBridges__TP02_LowLoad](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP02_LowLoad.png)

**TP03 — ManySmall**

![D8_EmergencyBackbone_IntermittentBridges__TP03_ManySmall](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP03_ManySmall.png)

**TP04 — FewLarge**

![D8_EmergencyBackbone_IntermittentBridges__TP04_FewLarge](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D8_EmergencyBackbone_IntermittentBridges__TP05_CriticalTTL](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D8_EmergencyBackbone_IntermittentBridges__TP06_OneToMany](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D8_EmergencyBackbone_IntermittentBridges__TP07_BurstWindow](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D8_EmergencyBackbone_IntermittentBridges__TP08_HubTarget](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP08_HubTarget.png)

**TP09 — Bimodal**

![D8_EmergencyBackbone_IntermittentBridges__TP09_Bimodal](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP09_Bimodal.png)

**TP10 — Storm**

![D8_EmergencyBackbone_IntermittentBridges__TP10_Storm](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP10_Storm.png)

**TP11 — ManyToOne**

![D8_EmergencyBackbone_IntermittentBridges__TP11_ManyToOne](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D8_EmergencyBackbone_IntermittentBridges__TP12_GroupToGroup](assets/disaster/heatmaps/D8_EmergencyBackbone_IntermittentBridges/D8_EmergencyBackbone_IntermittentBridges__TP12_GroupToGroup.png)

### Interpretation

Two partition lobes in heatmaps; delivery enabled by sparse scheduled bridging (12 inter-partition contacts after t=6 h), not a permanent mesh. Re-simulation May 2026: all 13 scenarios PASS backbone validation.

## D9 — Critical 1 min TTL {#d9-critical-1minttl}

**Narrative:** **Radical disaster control** — all messages expire after **1 minute** in base settings; tests protocol failure floor.

**What it simulates:** 44 hosts, SPMM, base `msgTtl = 1` min, BT range 20 m, speed 0.2–1.2 m/s, 12 h sim.

**Expected routing behaviour:** High delivery (~93% TP01) when traffic profiles override TTL; **TP05 (~3% delivery)** shows native 1 min TTL failure mode.

**Contrast:** D9 = TTL floor; D6 = 7 min; D4 = **class-based TTL**.

**Main lever:** Base `msgTtl` 1 min

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 44 |
| Base msgTtl | 1 min |
| BT range | 20 m |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `D9_Critical_1minTTL__TP01_Baseline` | TP01 | 44 | 7200 | 60, 120 | 50k, 150k | 0.9281 | 2917.7 | 42.0 | 0.00 | 81.44 |
| `D9_Critical_1minTTL__TP02_LowLoad` | TP02 | 44 | 21600 | 300, 600 | 10k, 100k | 0.9474 | 2858.3 | 41.8 | 0.00 | 81.44 |
| `D9_Critical_1minTTL__TP03_ManySmall` | TP03 | 44 | 7200 | 10, 30 | 1k, 10k | 0.9302 | 2986.9 | 41.9 | 0.00 | 81.44 |
| `D9_Critical_1minTTL__TP04_FewLarge` | TP04 | 44 | 14400 | 180, 300 | 500k, 2M | 0.5889 | 3963.8 | 553.1 | 312.42 | 81.44 |
| `D9_Critical_1minTTL__TP05_CriticalTTL` | TP05 | 44 | 5 | 60, 120 | 10k, 100k | 0.0267 | 109.1 | 26.2 | 1.69 | 81.44 |
| `D9_Critical_1minTTL__TP06_OneToMany` | TP06 | 44 | 7200 | 30, 60 | 10k, 100k | 0.9443 | 2869.9 | 41.9 | 0.00 | 81.44 |
| `D9_Critical_1minTTL__TP07_BurstWindow` | TP07 | 44 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 3009.6 | 42.0 | 0.00 | 83.04 |
| `D9_Critical_1minTTL__TP08_HubTarget` | TP08 | 44 | 7200 | 30, 60 | 50k, 150k | 0.8216 | 3102.5 | 221.5 | 152.32 | 81.44 |
| `D9_Critical_1minTTL__TP09_Bimodal` | TP09 | 44 | 7200 | 60, 120 | 10k, 50k | 0.7005 | 3631.2 | 443.3 | 292.53 | 81.44 |
| `D9_Critical_1minTTL__TP10_Storm` | TP10 | 44 | 60 | 5, 10 | 100k, 500k | 0.5276 | 2146.1 | 43.9 | 23.41 | 79.18 |
| `D9_Critical_1minTTL__TP11_ManyToOne` | TP11 | 44 | 7200 | 30, 60 | 10k, 100k | 0.9247 | 2972.5 | 42.1 | 0.00 | 81.44 |
| `D9_Critical_1minTTL__TP12_GroupToGroup` | TP12 | 44 | 7200 | 60, 120 | 50k, 150k | 0.9366 | 2980.1 | 41.6 | 0.00 | 80.13 |

### Spatial heatmaps

**TP01 — Baseline**

![D9_Critical_1minTTL__TP01_Baseline](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP01_Baseline.png)

**TP02 — LowLoad**

![D9_Critical_1minTTL__TP02_LowLoad](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP02_LowLoad.png)

**TP03 — ManySmall**

![D9_Critical_1minTTL__TP03_ManySmall](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP03_ManySmall.png)

**TP04 — FewLarge**

![D9_Critical_1minTTL__TP04_FewLarge](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![D9_Critical_1minTTL__TP05_CriticalTTL](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![D9_Critical_1minTTL__TP06_OneToMany](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP06_OneToMany.png)

**TP07 — BurstWindow**

![D9_Critical_1minTTL__TP07_BurstWindow](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP07_BurstWindow.png)

**TP08 — HubTarget**

![D9_Critical_1minTTL__TP08_HubTarget](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP08_HubTarget.png)

**TP09 — Bimodal**

![D9_Critical_1minTTL__TP09_Bimodal](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP09_Bimodal.png)

**TP10 — Storm**

![D9_Critical_1minTTL__TP10_Storm](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP10_Storm.png)

**TP11 — ManyToOne**

![D9_Critical_1minTTL__TP11_ManyToOne](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![D9_Critical_1minTTL__TP12_GroupToGroup](assets/disaster/heatmaps/D9_Critical_1minTTL/D9_Critical_1minTTL__TP12_GroupToGroup.png)

### Interpretation

Near-zero delivery under native TTL (TP05); documents extreme TTL failure mode.

## Validation status

```bash
python3 scenarios/setup/regenerate_family_routes.py --map HelsinkiDisrupted --apply --install
```

Report: `scenarios/analysis/reports/maps/HelsinkiDisrupted_final_decision.md`  
  
QA figure (wiki): [validation](assets/disaster/HelsinkiDisrupted_validation.png)

## Notes for the paper

The disaster family uses one degraded urban OSM extract for all scenarios. It supports evaluation under **emergency mobility narratives** while holding map topology fixed; poor connectivity in partition/TTL scenarios is an intended stress dimension.

## Corpus size

9 base × 12 TP = **108** corpus settings in `corpus_v1/05_disaster/` (plus 9 base files in `base_scenarios/05_disaster/`).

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
  --settings scenarios/corpus_v1/05_disaster/D1_ShelterHotspots_EmergencyMobility__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 05_disaster \
  --zoom-mode roads
```

**Regenerate this wiki page:** `venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 05_disaster`

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](08-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
