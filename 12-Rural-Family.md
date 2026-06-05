# Rural family (`04_rural`)

Sparse trail mobility on a single Nuuksio National Park OSM extract.

## Role in the benchmark

The rural family models **low-density trail networks**: sparse SPMM, inter-village routes, wildlife dispersion, ranger patrol, and resource/control extremes (R6–R12). It targets **low contact opportunities**, long delays, and partitions — as expected outcomes, not errors.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `04_rural` |
| Map | `NuuksioSparseTrails` |
| Map type | OSM sparse trail network |
| `worldSize` | 2848 × 2945 m |
| Main movement models | ShortestPathMapBasedMovement, MapRouteMovement |
| Corpus role | Environmental corpus |

![NuuksioSparseTrails map](assets/maps/NuuksioSparseTrails.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Sparse forest trails, large `worldSize`, low coverage |
| Mobility compatibility | SPMM, MapRoute villages/patrol |
| Expected DTN/OppNet behaviour | Low delivery and encounter rates by design |
| Main limitation | Single park extract; heatmaps may look sparse |

## Methodological note

Low spatial coverage, low encounter rates, and low delivery ratios are **expected** in this family.

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `R1_Rural_SparseSPMM` | Sparse SPMM trails | 25 | Few hosts | [R1](#r1-rural-sparse-spmm) |
| `R2_VillagesTrails_InterVillage` | Villages + patrol | 36 | MapRoute villages | [R2](#r2-villages-trails-inter-village) |
| `R3_WildlifeTracking` | Wildlife dispersion | 20 | SPMM roam | [R3](#r3-wildlife-tracking) |
| `R4_ParkRangers_NuuksioSparseTrails` | Ranger patrol | 3 | `A_ranger_patrol.wkt` | [R4](#r4-park-rangers-nuuksio-sparse-trails) |
| `R5_MountainRescue` | Mountain rescue | 26 | Short TTL narrative | [R5](#r5-mountain-rescue) |
| `R6_SparseLongRange` | Sparse + long range | 18 | High `transmitRange` | [R6](#r6-sparse-long-range) |
| `R7_SparseTinyBuffer` | Tiny buffer stress | 38 | Small buffer | [R7](#r7-sparse-tiny-buffer) |
| `R8_IntermittentPower` | Intermittent power | 35 | `activeTimes` | [R8](#r8-intermittent-power) |
| `R9_ExtremeRange_200m` | 200 m range | 40 | Quasi-connected | [R9](#r9-extreme-range-200m) |
| `R10_TinyRange_5m` | 5 m range | 32 | Partition stress | [R10](#r10-tiny-range-5m) |
| `R11_SpeedExtremeLow` | Very slow | 28 | Low speed | [R11](#r11-speed-extreme-low) |
| `R12_SpeedExtremeHigh` | Very fast | 40 | High speed | [R12](#r12-speed-extreme-high) |

## Movement models

- **SPMM:** trail walking (R1, R5, R6–R12 controls).
- **MapRouteMovement:** R2 village loops + inter-village patrol; R4 ranger patrol on `A_ranger_patrol.wkt`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Trail graph |
| `A_ranger_patrol.wkt` | R4 `routeFile` |
| Village / patrol routes | R2 map-aware routes on trails |

Canonical: `scenarios/maps/wkt/NuuksioSparseTrails/`. Runtime: `data/NuuksioSparseTrails/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/04_rural/` — 12 scenarios.
- **Corpus:** `scenarios/corpus_v1/04_rural/` — × 12 TP → **144** settings.

Routing and spatial metrics use overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base has **12 traffic-profile variants**. Tables: manifest traffic params, **delivery / latency / overhead / drop** (`output_metrics.csv`), **`coverage_road_cells_pct`** (`spatial_occupancy_metrics.csv`). Heatmaps: analysis pipeline (`--zoom-mode roads`).

## R1 — Rural Sparse SPMM {#r1-rural-sparse-spmm}

Large world, few hosts on sparse trails.

**Main lever:** Low `nrofHosts`, SPMM

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 25 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R1_Rural_SparseSPMM__TP01_Baseline` | TP01 | 25 | 7200 | 60, 120 | 50k, 150k | 0.9652 | 1528.3 | 23.0 | 0.00 | 96.95 |
| `R1_Rural_SparseSPMM__TP02_LowLoad` | TP02 | 25 | 21600 | 300, 600 | 10k, 100k | 0.9684 | 1445.1 | 23.0 | 0.00 | 96.95 |
| `R1_Rural_SparseSPMM__TP03_ManySmall` | TP03 | 25 | 7200 | 10, 30 | 1k, 10k | 0.9650 | 1516.4 | 23.0 | 0.00 | 96.95 |
| `R1_Rural_SparseSPMM__TP04_FewLarge` | TP04 | 25 | 14400 | 180, 300 | 500k, 2M | 0.6519 | 1691.0 | 524.2 | 336.55 | 96.95 |
| `R1_Rural_SparseSPMM__TP05_CriticalTTL` | TP05 | 25 | 5 | 60, 120 | 10k, 100k | 0.0758 | 137.0 | 20.1 | 2.51 | 96.95 |
| `R1_Rural_SparseSPMM__TP06_OneToMany` | TP06 | 25 | 7200 | 30, 60 | 10k, 100k | 0.9680 | 1411.3 | 32.4 | 9.49 | 96.95 |
| `R1_Rural_SparseSPMM__TP07_BurstWindow` | TP07 | 25 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1489.7 | 23.0 | 0.00 | 96.95 |
| `R1_Rural_SparseSPMM__TP08_HubTarget` | TP08 | 25 | 7200 | 30, 60 | 50k, 150k | 0.7649 | 1744.4 | 443.6 | 327.67 | 96.95 |
| `R1_Rural_SparseSPMM__TP09_Bimodal` | TP09 | 25 | 7200 | 60, 120 | 10k, 50k | 0.7993 | 1872.9 | 518.5 | 401.81 | 96.95 |
| `R1_Rural_SparseSPMM__TP10_Storm` | TP10 | 25 | 60 | 5, 10 | 100k, 500k | 0.7433 | 1536.1 | 59.1 | 44.39 | 96.95 |
| `R1_Rural_SparseSPMM__TP11_ManyToOne` | TP11 | 25 | 7200 | 30, 60 | 10k, 100k | 0.9485 | 1355.5 | 66.3 | 41.79 | 96.95 |
| `R1_Rural_SparseSPMM__TP12_GroupToGroup` | TP12 | 25 | 7200 | 60, 120 | 50k, 150k | 0.9611 | 1479.3 | 23.1 | 0.00 | 96.95 |

### Spatial heatmaps

**TP01 — Baseline**

![R1_Rural_SparseSPMM__TP01_Baseline](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP01_Baseline.png)

**TP02 — LowLoad**

![R1_Rural_SparseSPMM__TP02_LowLoad](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP02_LowLoad.png)

**TP03 — ManySmall**

![R1_Rural_SparseSPMM__TP03_ManySmall](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP03_ManySmall.png)

**TP04 — FewLarge**

![R1_Rural_SparseSPMM__TP04_FewLarge](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R1_Rural_SparseSPMM__TP05_CriticalTTL](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R1_Rural_SparseSPMM__TP06_OneToMany](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R1_Rural_SparseSPMM__TP07_BurstWindow](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R1_Rural_SparseSPMM__TP08_HubTarget](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP08_HubTarget.png)

**TP09 — Bimodal**

![R1_Rural_SparseSPMM__TP09_Bimodal](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP09_Bimodal.png)

**TP10 — Storm**

![R1_Rural_SparseSPMM__TP10_Storm](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP10_Storm.png)

**TP11 — ManyToOne**

![R1_Rural_SparseSPMM__TP11_ManyToOne](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R1_Rural_SparseSPMM__TP12_GroupToGroup](assets/rural/heatmaps/R1_Rural_SparseSPMM/R1_Rural_SparseSPMM__TP12_GroupToGroup.png)

### Interpretation

Very low road-cell coverage; baseline delivery often near zero — structural sparsity.

## R2 — Villages Trails Inter-Village {#r2-villages-trails-inter-village}

Three village loops + inter-village patrol (map-aware).

**Main lever:** MapRouteMovement per village + patrol

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 36 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R2_VillagesTrails_InterVillage__TP01_Baseline` | TP01 | 36 | 7200 | 60, 120 | 50k, 150k | 0.7197 | 5095.4 | 33.8 | 0.00 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP02_LowLoad` | TP02 | 36 | 21600 | 300, 600 | 10k, 100k | 0.6804 | 5234.9 | 34.1 | 0.00 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP03_ManySmall` | TP03 | 36 | 7200 | 10, 30 | 1k, 10k | 0.7040 | 5286.4 | 34.3 | 0.00 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP04_FewLarge` | TP04 | 36 | 14400 | 180, 300 | 500k, 2M | 0.5083 | 5566.2 | 324.0 | 157.85 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP05_CriticalTTL` | TP05 | 36 | 5 | 60, 120 | 10k, 100k | 0.0272 | 118.4 | 30.0 | 1.80 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP06_OneToMany` | TP06 | 36 | 7200 | 30, 60 | 10k, 100k | 0.8041 | 4376.8 | 35.0 | 0.96 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP07_BurstWindow` | TP07 | 36 | 7200 | 5, 15 | 50k, 150k | 0.8235 | 5158.0 | 34.3 | 0.00 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP08_HubTarget` | TP08 | 36 | 7200 | 30, 60 | 50k, 150k | 0.7165 | 4054.7 | 205.1 | 130.95 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP09_Bimodal` | TP09 | 36 | 7200 | 60, 120 | 10k, 50k | 0.5486 | 5182.2 | 263.7 | 135.50 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP10_Storm` | TP10 | 36 | 60 | 5, 10 | 100k, 500k | 0.3111 | 1715.4 | 42.4 | 13.72 | 59.26 |
| `R2_VillagesTrails_InterVillage__TP11_ManyToOne` | TP11 | 36 | 7200 | 30, 60 | 10k, 100k | 0.8196 | 3996.9 | 30.2 | 0.00 | 59.48 |
| `R2_VillagesTrails_InterVillage__TP12_GroupToGroup` | TP12 | 36 | 7200 | 60, 120 | 50k, 150k | 0.8732 | 4149.9 | 31.5 | 0.00 | 59.48 |

### Spatial heatmaps

**TP01 — Baseline**

![R2_VillagesTrails_InterVillage__TP01_Baseline](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP01_Baseline.png)

**TP02 — LowLoad**

![R2_VillagesTrails_InterVillage__TP02_LowLoad](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP02_LowLoad.png)

**TP03 — ManySmall**

![R2_VillagesTrails_InterVillage__TP03_ManySmall](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP03_ManySmall.png)

**TP04 — FewLarge**

![R2_VillagesTrails_InterVillage__TP04_FewLarge](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R2_VillagesTrails_InterVillage__TP05_CriticalTTL](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R2_VillagesTrails_InterVillage__TP06_OneToMany](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R2_VillagesTrails_InterVillage__TP07_BurstWindow](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R2_VillagesTrails_InterVillage__TP08_HubTarget](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP08_HubTarget.png)

**TP09 — Bimodal**

![R2_VillagesTrails_InterVillage__TP09_Bimodal](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP09_Bimodal.png)

**TP10 — Storm**

![R2_VillagesTrails_InterVillage__TP10_Storm](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP10_Storm.png)

**TP11 — ManyToOne**

![R2_VillagesTrails_InterVillage__TP11_ManyToOne](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R2_VillagesTrails_InterVillage__TP12_GroupToGroup](assets/rural/heatmaps/R2_VillagesTrails_InterVillage/R2_VillagesTrails_InterVillage__TP12_GroupToGroup.png)

### Interpretation

Heatmaps show three trail clusters linked by patrol path; higher local coverage than R1.

## R3 — Wildlife Tracking {#r3-wildlife-tracking}

Dispersed nodes with wide roaming on trails.

**Main lever:** SPMM dispersion

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 20 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R3_WildlifeTracking__TP01_Baseline` | TP01 | 20 | 7200 | 60, 120 | 50k, 150k | 0.4066 | 14959.0 | 18.8 | 0.00 | 75.16 |
| `R3_WildlifeTracking__TP02_LowLoad` | TP02 | 20 | 21600 | 300, 600 | 10k, 100k | 0.4271 | 14333.0 | 17.9 | 0.00 | 75.16 |
| `R3_WildlifeTracking__TP03_ManySmall` | TP03 | 20 | 7200 | 10, 30 | 1k, 10k | 0.4428 | 15332.0 | 17.2 | 0.00 | 75.16 |
| `R3_WildlifeTracking__TP04_FewLarge` | TP04 | 20 | 14400 | 180, 300 | 500k, 2M | 0.3333 | 13220.3 | 34.6 | 8.34 | 75.16 |
| `R3_WildlifeTracking__TP05_CriticalTTL` | TP05 | 20 | 5 | 60, 120 | 10k, 100k | 0.0021 | 45.0 | 44.0 | 1.09 | 75.16 |
| `R3_WildlifeTracking__TP06_OneToMany` | TP06 | 20 | 7200 | 30, 60 | 10k, 100k | 0.5979 | 13213.5 | 16.8 | 0.08 | 75.16 |
| `R3_WildlifeTracking__TP07_BurstWindow` | TP07 | 20 | 7200 | 5, 15 | 50k, 150k | 0.7065 | 16799.8 | 18.0 | 0.00 | 75.16 |
| `R3_WildlifeTracking__TP08_HubTarget` | TP08 | 20 | 7200 | 30, 60 | 50k, 150k | 0.4000 | 10198.5 | 18.2 | 0.22 | 75.16 |
| `R3_WildlifeTracking__TP09_Bimodal` | TP09 | 20 | 7200 | 60, 120 | 10k, 50k | 0.3281 | 13364.0 | 34.8 | 7.82 | 75.16 |
| `R3_WildlifeTracking__TP10_Storm` | TP10 | 20 | 60 | 5, 10 | 100k, 500k | 0.0550 | 1750.8 | 16.6 | 1.80 | 75.16 |
| `R3_WildlifeTracking__TP11_ManyToOne` | TP11 | 20 | 7200 | 30, 60 | 10k, 100k | 0.4443 | 9388.6 | 16.5 | 0.00 | 75.16 |
| `R3_WildlifeTracking__TP12_GroupToGroup` | TP12 | 20 | 7200 | 60, 120 | 50k, 150k | 0.4213 | 17801.0 | 20.0 | 0.00 | 75.16 |

### Spatial heatmaps

**TP01 — Baseline**

![R3_WildlifeTracking__TP01_Baseline](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP01_Baseline.png)

**TP02 — LowLoad**

![R3_WildlifeTracking__TP02_LowLoad](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP02_LowLoad.png)

**TP03 — ManySmall**

![R3_WildlifeTracking__TP03_ManySmall](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP03_ManySmall.png)

**TP04 — FewLarge**

![R3_WildlifeTracking__TP04_FewLarge](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R3_WildlifeTracking__TP05_CriticalTTL](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R3_WildlifeTracking__TP06_OneToMany](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R3_WildlifeTracking__TP07_BurstWindow](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R3_WildlifeTracking__TP08_HubTarget](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP08_HubTarget.png)

**TP09 — Bimodal**

![R3_WildlifeTracking__TP09_Bimodal](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP09_Bimodal.png)

**TP10 — Storm**

![R3_WildlifeTracking__TP10_Storm](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP10_Storm.png)

**TP11 — ManyToOne**

![R3_WildlifeTracking__TP11_ManyToOne](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R3_WildlifeTracking__TP12_GroupToGroup](assets/rural/heatmaps/R3_WildlifeTracking/R3_WildlifeTracking__TP12_GroupToGroup.png)

### Interpretation

Diffuse, low-intensity occupancy across large bbox; contacts are rare.

## R4 — Park Rangers {#r4-park-rangers-nuuksio-sparse-trails}

Few mules on long `A_ranger_patrol.wkt` route.

**Main lever:** MapRouteMovement, 3 hosts

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 3 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R4_ParkRangers_NuuksioSparseTrails__TP01_Baseline` | TP01 | 3 | 7200 | 60, 120 | 50k, 150k | 0.9148 | 4241.1 | 1.0 | 0.00 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP02_LowLoad` | TP02 | 3 | 21600 | 300, 600 | 10k, 100k | 0.8958 | 4158.8 | 1.0 | 0.00 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP03_ManySmall` | TP03 | 3 | 7200 | 10, 30 | 1k, 10k | 0.6119 | 11044.6 | 0.0 | 0.00 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP04_FewLarge` | TP04 | 3 | 14400 | 180, 300 | 500k, 2M | 0.7845 | 7867.3 | 0.3 | 0.64 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP05_CriticalTTL` | TP05 | 3 | 5 | 60, 120 | 10k, 100k | 0.0437 | 122.0 | 0.6 | 1.02 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP06_OneToMany` | TP06 | 3 | 7200 | 30, 60 | 10k, 100k | 0.7897 | 9721.0 | 0.3 | 0.08 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP07_BurstWindow` | TP07 | 3 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 11729.6 | 1.0 | 0.00 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP08_HubTarget` | TP08 | 3 | 7200 | 30, 60 | 50k, 150k | 0.9082 | 6288.1 | 0.5 | 0.09 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP09_Bimodal` | TP09 | 3 | 7200 | 60, 120 | 10k, 50k | 0.6166 | 6487.3 | 0.2 | 0.69 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP10_Storm` | TP10 | 3 | 60 | 5, 10 | 100k, 500k | 0.1174 | 1542.4 | 0.1 | 0.93 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP11_ManyToOne` | TP11 | 3 | 7200 | 30, 60 | 10k, 100k | 0.7938 | 10996.6 | 0.5 | 0.00 | 42.05 |
| `R4_ParkRangers_NuuksioSparseTrails__TP12_GroupToGroup` | TP12 | 3 | 7200 | 60, 120 | 50k, 150k | 0.9407 | 5312.3 | 0.7 | 0.00 | 42.05 |

### Spatial heatmaps

**TP01 — Baseline**

![R4_ParkRangers_NuuksioSparseTrails__TP01_Baseline](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP01_Baseline.png)

**TP02 — LowLoad**

![R4_ParkRangers_NuuksioSparseTrails__TP02_LowLoad](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP02_LowLoad.png)

**TP03 — ManySmall**

![R4_ParkRangers_NuuksioSparseTrails__TP03_ManySmall](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP03_ManySmall.png)

**TP04 — FewLarge**

![R4_ParkRangers_NuuksioSparseTrails__TP04_FewLarge](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R4_ParkRangers_NuuksioSparseTrails__TP05_CriticalTTL](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R4_ParkRangers_NuuksioSparseTrails__TP06_OneToMany](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R4_ParkRangers_NuuksioSparseTrails__TP07_BurstWindow](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R4_ParkRangers_NuuksioSparseTrails__TP08_HubTarget](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP08_HubTarget.png)

**TP09 — Bimodal**

![R4_ParkRangers_NuuksioSparseTrails__TP09_Bimodal](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP09_Bimodal.png)

**TP10 — Storm**

![R4_ParkRangers_NuuksioSparseTrails__TP10_Storm](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP10_Storm.png)

**TP11 — ManyToOne**

![R4_ParkRangers_NuuksioSparseTrails__TP11_ManyToOne](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R4_ParkRangers_NuuksioSparseTrails__TP12_GroupToGroup](assets/rural/heatmaps/R4_ParkRangers_NuuksioSparseTrails/R4_ParkRangers_NuuksioSparseTrails__TP12_GroupToGroup.png)

### Interpretation

Thin lines along patrol WKT; minimal coverage by design.

## R5 — Mountain Rescue {#r5-mountain-rescue}

Critical small messages, short TTL rescue narrative.

**Main lever:** Low `msgTtl`, small event sizes

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 26 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R5_MountainRescue__TP01_Baseline` | TP01 | 26 | 7200 | 60, 120 | 50k, 150k | 0.7578 | 3115.3 | 23.0 | 0.00 | 83.22 |
| `R5_MountainRescue__TP02_LowLoad` | TP02 | 26 | 21600 | 300, 600 | 10k, 100k | 0.7879 | 3354.1 | 23.0 | 0.00 | 83.22 |
| `R5_MountainRescue__TP03_ManySmall` | TP03 | 26 | 7200 | 10, 30 | 1k, 10k | 0.7401 | 3239.5 | 23.8 | 0.00 | 83.22 |
| `R5_MountainRescue__TP04_FewLarge` | TP04 | 26 | 14400 | 180, 300 | 500k, 2M | 0.6724 | 3318.5 | 51.2 | 20.43 | 83.22 |
| `R5_MountainRescue__TP05_CriticalTTL` | TP05 | 26 | 5 | 60, 120 | 10k, 100k | 0.0186 | 93.3 | 34.0 | 1.61 | 83.22 |
| `R5_MountainRescue__TP06_OneToMany` | TP06 | 26 | 7200 | 30, 60 | 10k, 100k | 0.7723 | 3223.7 | 23.4 | 0.00 | 83.22 |
| `R5_MountainRescue__TP07_BurstWindow` | TP07 | 26 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 3523.9 | 24.0 | 0.00 | 83.22 |
| `R5_MountainRescue__TP08_HubTarget` | TP08 | 26 | 7200 | 30, 60 | 50k, 150k | 0.7385 | 3246.7 | 23.5 | 0.00 | 83.22 |
| `R5_MountainRescue__TP09_Bimodal` | TP09 | 26 | 7200 | 60, 120 | 10k, 50k | 0.6477 | 3096.0 | 55.9 | 24.41 | 83.22 |
| `R5_MountainRescue__TP10_Storm` | TP10 | 26 | 60 | 5, 10 | 100k, 500k | 0.3618 | 1851.2 | 26.9 | 9.56 | 83.22 |
| `R5_MountainRescue__TP11_ManyToOne` | TP11 | 26 | 7200 | 30, 60 | 10k, 100k | 0.7077 | 3508.2 | 24.5 | 0.00 | 83.22 |
| `R5_MountainRescue__TP12_GroupToGroup` | TP12 | 26 | 7200 | 60, 120 | 50k, 150k | 0.7421 | 3378.2 | 24.1 | 0.00 | 83.22 |

### Spatial heatmaps

**TP01 — Baseline**

![R5_MountainRescue__TP01_Baseline](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP01_Baseline.png)

**TP02 — LowLoad**

![R5_MountainRescue__TP02_LowLoad](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP02_LowLoad.png)

**TP03 — ManySmall**

![R5_MountainRescue__TP03_ManySmall](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP03_ManySmall.png)

**TP04 — FewLarge**

![R5_MountainRescue__TP04_FewLarge](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R5_MountainRescue__TP05_CriticalTTL](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R5_MountainRescue__TP06_OneToMany](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R5_MountainRescue__TP07_BurstWindow](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R5_MountainRescue__TP08_HubTarget](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP08_HubTarget.png)

**TP09 — Bimodal**

![R5_MountainRescue__TP09_Bimodal](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP09_Bimodal.png)

**TP10 — Storm**

![R5_MountainRescue__TP10_Storm](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP10_Storm.png)

**TP11 — ManyToOne**

![R5_MountainRescue__TP11_ManyToOne](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R5_MountainRescue__TP12_GroupToGroup](assets/rural/heatmaps/R5_MountainRescue/R5_MountainRescue__TP12_GroupToGroup.png)

### Interpretation

SPMM rescue mobility; TP05/TP09 show TTL-sensitive delivery collapse.

## R6 — Sparse Long Range {#r6-sparse-long-range}

Sparse nodes with extended radio range.

**Main lever:** `transmitRange` high

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 18 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R6_SparseLongRange__TP01_Baseline` | TP01 | 18 | 7200 | 60, 120 | 50k, 150k | 0.9155 | 4102.1 | 16.1 | 0.00 | 90.41 |
| `R6_SparseLongRange__TP02_LowLoad` | TP02 | 18 | 21600 | 300, 600 | 10k, 100k | 0.9063 | 3781.2 | 16.0 | 0.00 | 90.41 |
| `R6_SparseLongRange__TP03_ManySmall` | TP03 | 18 | 7200 | 10, 30 | 1k, 10k | 0.9144 | 3890.3 | 16.0 | 0.00 | 90.41 |
| `R6_SparseLongRange__TP04_FewLarge` | TP04 | 18 | 14400 | 180, 300 | 500k, 2M | 0.6429 | 3955.6 | 113.5 | 69.80 | 90.41 |
| `R6_SparseLongRange__TP05_CriticalTTL` | TP05 | 18 | 5 | 60, 120 | 10k, 100k | 0.0660 | 28.7 | 17.1 | 2.12 | 90.41 |
| `R6_SparseLongRange__TP06_OneToMany` | TP06 | 18 | 7200 | 30, 60 | 10k, 100k | 0.9196 | 3873.1 | 20.0 | 3.80 | 90.41 |
| `R6_SparseLongRange__TP07_BurstWindow` | TP07 | 18 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 3454.2 | 16.0 | 0.00 | 90.41 |
| `R6_SparseLongRange__TP08_HubTarget` | TP08 | 18 | 7200 | 30, 60 | 50k, 150k | 0.7340 | 3903.1 | 129.9 | 87.59 | 90.41 |
| `R6_SparseLongRange__TP09_Bimodal` | TP09 | 18 | 7200 | 60, 120 | 10k, 50k | 0.7050 | 4674.2 | 124.9 | 81.05 | 90.41 |
| `R6_SparseLongRange__TP10_Storm` | TP10 | 18 | 60 | 5, 10 | 100k, 500k | 0.3952 | 1649.5 | 20.0 | 8.56 | 90.41 |
| `R6_SparseLongRange__TP11_ManyToOne` | TP11 | 18 | 7200 | 30, 60 | 10k, 100k | 0.9052 | 3660.6 | 22.7 | 6.19 | 90.41 |
| `R6_SparseLongRange__TP12_GroupToGroup` | TP12 | 18 | 7200 | 60, 120 | 50k, 150k | 0.9284 | 3927.5 | 15.9 | 0.00 | 90.41 |

### Spatial heatmaps

**TP01 — Baseline**

![R6_SparseLongRange__TP01_Baseline](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP01_Baseline.png)

**TP02 — LowLoad**

![R6_SparseLongRange__TP02_LowLoad](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP02_LowLoad.png)

**TP03 — ManySmall**

![R6_SparseLongRange__TP03_ManySmall](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP03_ManySmall.png)

**TP04 — FewLarge**

![R6_SparseLongRange__TP04_FewLarge](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R6_SparseLongRange__TP05_CriticalTTL](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R6_SparseLongRange__TP06_OneToMany](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R6_SparseLongRange__TP07_BurstWindow](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R6_SparseLongRange__TP08_HubTarget](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP08_HubTarget.png)

**TP09 — Bimodal**

![R6_SparseLongRange__TP09_Bimodal](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP09_Bimodal.png)

**TP10 — Storm**

![R6_SparseLongRange__TP10_Storm](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP10_Storm.png)

**TP11 — ManyToOne**

![R6_SparseLongRange__TP11_ManyToOne](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R6_SparseLongRange__TP12_GroupToGroup](assets/rural/heatmaps/R6_SparseLongRange/R6_SparseLongRange__TP12_GroupToGroup.png)

### Interpretation

Low spatial coverage but routing can improve vs R1 when range compensates sparsity.

## R7 — Sparse Tiny Buffer {#r7-sparse-tiny-buffer}

Small buffers under moderate traffic — buffer stress.

**Main lever:** Small `bufferSize`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 38 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R7_SparseTinyBuffer__TP01_Baseline` | TP01 | 38 | 7200 | 60, 120 | 50k, 150k | 0.2220 | 3253.9 | 75.5 | 17.34 | 96.51 |
| `R7_SparseTinyBuffer__TP02_LowLoad` | TP02 | 38 | 21600 | 300, 600 | 10k, 100k | 0.3711 | 3392.6 | 296.4 | 105.46 | 96.51 |
| `R7_SparseTinyBuffer__TP03_ManySmall` | TP03 | 38 | 7200 | 10, 30 | 1k, 10k | 0.3575 | 4185.8 | 243.0 | 86.05 | 96.51 |
| `R7_SparseTinyBuffer__TP04_FewLarge` | TP04 | 38 | 14400 | 180, 300 | 500k, 2M | 0.0000 | nan | nan | 0.00 | 96.51 |
| `R7_SparseTinyBuffer__TP05_CriticalTTL` | TP05 | 38 | 5 | 60, 120 | 10k, 100k | 0.0332 | 125.4 | 20.2 | 1.66 | 96.51 |
| `R7_SparseTinyBuffer__TP06_OneToMany` | TP06 | 38 | 7200 | 30, 60 | 10k, 100k | 0.1320 | 3872.8 | 140.2 | 18.86 | 96.51 |
| `R7_SparseTinyBuffer__TP07_BurstWindow` | TP07 | 38 | 7200 | 5, 15 | 50k, 150k | 0.1611 | 3892.5 | 95.1 | 15.56 | 96.51 |
| `R7_SparseTinyBuffer__TP08_HubTarget` | TP08 | 38 | 7200 | 30, 60 | 50k, 150k | 0.1588 | 3093.2 | 50.3 | 8.79 | 96.51 |
| `R7_SparseTinyBuffer__TP09_Bimodal` | TP09 | 38 | 7200 | 60, 120 | 10k, 50k | 0.2699 | 3778.3 | 185.5 | 49.69 | 96.51 |
| `R7_SparseTinyBuffer__TP10_Storm` | TP10 | 38 | 60 | 5, 10 | 100k, 500k | 0.0211 | 310.7 | 24.1 | 1.50 | 96.51 |
| `R7_SparseTinyBuffer__TP11_ManyToOne` | TP11 | 38 | 7200 | 30, 60 | 10k, 100k | 0.1649 | 3142.0 | 84.7 | 14.54 | 96.51 |
| `R7_SparseTinyBuffer__TP12_GroupToGroup` | TP12 | 38 | 7200 | 60, 120 | 50k, 150k | 0.2270 | 3540.8 | 64.4 | 15.19 | 96.51 |

### Spatial heatmaps

**TP01 — Baseline**

![R7_SparseTinyBuffer__TP01_Baseline](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP01_Baseline.png)

**TP02 — LowLoad**

![R7_SparseTinyBuffer__TP02_LowLoad](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP02_LowLoad.png)

**TP03 — ManySmall**

![R7_SparseTinyBuffer__TP03_ManySmall](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP03_ManySmall.png)

**TP04 — FewLarge**

![R7_SparseTinyBuffer__TP04_FewLarge](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R7_SparseTinyBuffer__TP05_CriticalTTL](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R7_SparseTinyBuffer__TP06_OneToMany](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R7_SparseTinyBuffer__TP07_BurstWindow](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R7_SparseTinyBuffer__TP08_HubTarget](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP08_HubTarget.png)

**TP09 — Bimodal**

![R7_SparseTinyBuffer__TP09_Bimodal](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP09_Bimodal.png)

**TP10 — Storm**

![R7_SparseTinyBuffer__TP10_Storm](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP10_Storm.png)

**TP11 — ManyToOne**

![R7_SparseTinyBuffer__TP11_ManyToOne](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R7_SparseTinyBuffer__TP12_GroupToGroup](assets/rural/heatmaps/R7_SparseTinyBuffer/R7_SparseTinyBuffer__TP12_GroupToGroup.png)

### Interpretation

Drop ratios rise under TP04/TP10 while heatmaps stay sparse.

## R8 — Intermittent Power {#r8-intermittent-power}

Nodes active only in scheduled time windows.

**Main lever:** `activeTimes` windows

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 35 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R8_IntermittentPower__TP01_Baseline` | TP01 | 35 | 7200 | 60, 120 | 50k, 150k | 0.7963 | 6327.0 | 31.9 | 0.00 | 94.12 |
| `R8_IntermittentPower__TP02_LowLoad` | TP02 | 35 | 21600 | 300, 600 | 10k, 100k | 0.8229 | 5742.6 | 31.4 | 0.00 | 94.12 |
| `R8_IntermittentPower__TP03_ManySmall` | TP03 | 35 | 7200 | 10, 30 | 1k, 10k | 0.7733 | 6590.6 | 32.6 | 0.00 | 94.12 |
| `R8_IntermittentPower__TP04_FewLarge` | TP04 | 35 | 14400 | 180, 300 | 500k, 2M | 0.4749 | 6404.5 | 141.9 | 61.84 | 94.12 |
| `R8_IntermittentPower__TP05_CriticalTTL` | TP05 | 35 | 5 | 60, 120 | 10k, 100k | 0.0125 | 70.7 | 27.8 | 1.34 | 94.12 |
| `R8_IntermittentPower__TP06_OneToMany` | TP06 | 35 | 7200 | 30, 60 | 10k, 100k | 0.7907 | 6248.6 | 36.9 | 4.68 | 94.12 |
| `R8_IntermittentPower__TP07_BurstWindow` | TP07 | 35 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 8031.1 | 33.0 | 0.00 | 94.12 |
| `R8_IntermittentPower__TP08_HubTarget` | TP08 | 35 | 7200 | 30, 60 | 50k, 150k | 0.6845 | 6268.0 | 106.2 | 58.81 | 94.12 |
| `R8_IntermittentPower__TP09_Bimodal` | TP09 | 35 | 7200 | 60, 120 | 10k, 50k | 0.5608 | 7019.2 | 94.1 | 47.22 | 94.12 |
| `R8_IntermittentPower__TP10_Storm` | TP10 | 35 | 60 | 5, 10 | 100k, 500k | 0.2017 | 1847.5 | 33.0 | 7.57 | 94.12 |
| `R8_IntermittentPower__TP11_ManyToOne` | TP11 | 35 | 7200 | 30, 60 | 10k, 100k | 0.7969 | 6260.9 | 34.4 | 2.59 | 94.12 |
| `R8_IntermittentPower__TP12_GroupToGroup` | TP12 | 35 | 7200 | 60, 120 | 50k, 150k | 0.7791 | 6563.8 | 33.8 | 0.18 | 94.12 |

### Spatial heatmaps

**TP01 — Baseline**

![R8_IntermittentPower__TP01_Baseline](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP01_Baseline.png)

**TP02 — LowLoad**

![R8_IntermittentPower__TP02_LowLoad](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP02_LowLoad.png)

**TP03 — ManySmall**

![R8_IntermittentPower__TP03_ManySmall](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP03_ManySmall.png)

**TP04 — FewLarge**

![R8_IntermittentPower__TP04_FewLarge](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R8_IntermittentPower__TP05_CriticalTTL](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R8_IntermittentPower__TP06_OneToMany](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R8_IntermittentPower__TP07_BurstWindow](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R8_IntermittentPower__TP08_HubTarget](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP08_HubTarget.png)

**TP09 — Bimodal**

![R8_IntermittentPower__TP09_Bimodal](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP09_Bimodal.png)

**TP10 — Storm**

![R8_IntermittentPower__TP10_Storm](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP10_Storm.png)

**TP11 — ManyToOne**

![R8_IntermittentPower__TP11_ManyToOne](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R8_IntermittentPower__TP12_GroupToGroup](assets/rural/heatmaps/R8_IntermittentPower/R8_IntermittentPower__TP12_GroupToGroup.png)

### Interpretation

Temporal sparsity lowers effective contacts even when spatial paths are reused.

## R9 — Extreme Range 200m {#r9-extreme-range-200m}

Quasi fully connected via 200 m range.

**Main lever:** `transmitRange=200`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 40 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R9_ExtremeRange_200m__TP01_Baseline` | TP01 | 40 | 7200 | 60, 120 | 50k, 150k | 0.9748 | 1166.2 | 37.8 | 0.00 | 98.04 |
| `R9_ExtremeRange_200m__TP02_LowLoad` | TP02 | 40 | 21600 | 300, 600 | 10k, 100k | 0.9792 | 1119.1 | 37.5 | 0.00 | 98.04 |
| `R9_ExtremeRange_200m__TP03_ManySmall` | TP03 | 40 | 7200 | 10, 30 | 1k, 10k | 0.9766 | 1177.9 | 37.9 | 0.00 | 98.04 |
| `R9_ExtremeRange_200m__TP04_FewLarge` | TP04 | 40 | 14400 | 180, 300 | 500k, 2M | 0.5196 | 1413.7 | 3806.9 | 1969.12 | 98.04 |
| `R9_ExtremeRange_200m__TP05_CriticalTTL` | TP05 | 40 | 5 | 60, 120 | 10k, 100k | 0.1723 | 70.7 | 36.5 | 7.28 | 98.04 |
| `R9_ExtremeRange_200m__TP06_OneToMany` | TP06 | 40 | 7200 | 30, 60 | 10k, 100k | 0.9526 | 1145.6 | 172.5 | 128.57 | 98.04 |
| `R9_ExtremeRange_200m__TP07_BurstWindow` | TP07 | 40 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1422.2 | 38.0 | 0.00 | 98.04 |
| `R9_ExtremeRange_200m__TP08_HubTarget` | TP08 | 40 | 7200 | 30, 60 | 50k, 150k | 0.7216 | 1488.5 | 2116.7 | 1508.22 | 98.04 |
| `R9_ExtremeRange_200m__TP09_Bimodal` | TP09 | 40 | 7200 | 60, 120 | 10k, 50k | 0.7404 | 1680.7 | 3017.9 | 2213.23 | 98.04 |
| `R9_ExtremeRange_200m__TP10_Storm` | TP10 | 40 | 60 | 5, 10 | 100k, 500k | 0.6899 | 1379.3 | 309.5 | 213.48 | 98.04 |
| `R9_ExtremeRange_200m__TP11_ManyToOne` | TP11 | 40 | 7200 | 30, 60 | 10k, 100k | 0.9454 | 1108.8 | 193.9 | 148.41 | 98.04 |
| `R9_ExtremeRange_200m__TP12_GroupToGroup` | TP12 | 40 | 7200 | 60, 120 | 50k, 150k | 0.9632 | 1153.4 | 38.2 | 0.00 | 98.04 |

### Spatial heatmaps

**TP01 — Baseline**

![R9_ExtremeRange_200m__TP01_Baseline](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP01_Baseline.png)

**TP02 — LowLoad**

![R9_ExtremeRange_200m__TP02_LowLoad](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP02_LowLoad.png)

**TP03 — ManySmall**

![R9_ExtremeRange_200m__TP03_ManySmall](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP03_ManySmall.png)

**TP04 — FewLarge**

![R9_ExtremeRange_200m__TP04_FewLarge](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R9_ExtremeRange_200m__TP05_CriticalTTL](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R9_ExtremeRange_200m__TP06_OneToMany](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R9_ExtremeRange_200m__TP07_BurstWindow](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R9_ExtremeRange_200m__TP08_HubTarget](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP08_HubTarget.png)

**TP09 — Bimodal**

![R9_ExtremeRange_200m__TP09_Bimodal](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP09_Bimodal.png)

**TP10 — Storm**

![R9_ExtremeRange_200m__TP10_Storm](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP10_Storm.png)

**TP11 — ManyToOne**

![R9_ExtremeRange_200m__TP11_ManyToOne](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R9_ExtremeRange_200m__TP12_GroupToGroup](assets/rural/heatmaps/R9_ExtremeRange_200m/R9_ExtremeRange_200m__TP12_GroupToGroup.png)

### Interpretation

Spatial coverage still trail-limited; delivery can be high despite low movement area.

## R10 — Tiny Range 5m {#r10-tiny-range-5m}

Extreme partition — 5 m radio range.

**Main lever:** `transmitRange=5`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 32 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R10_TinyRange_5m__TP01_Baseline` | TP01 | 32 | 7200 | 60, 120 | 50k, 150k | 0.8631 | 6519.9 | 29.6 | 0.00 | 94.12 |
| `R10_TinyRange_5m__TP02_LowLoad` | TP02 | 32 | 21600 | 300, 600 | 10k, 100k | 0.8750 | 6614.1 | 29.5 | 0.00 | 94.12 |
| `R10_TinyRange_5m__TP03_ManySmall` | TP03 | 32 | 7200 | 10, 30 | 1k, 10k | 0.8457 | 6984.7 | 29.6 | 0.00 | 94.12 |
| `R10_TinyRange_5m__TP04_FewLarge` | TP04 | 32 | 14400 | 180, 300 | 500k, 2M | 0.6089 | 7027.6 | 97.0 | 53.26 | 94.12 |
| `R10_TinyRange_5m__TP05_CriticalTTL` | TP05 | 32 | 5 | 60, 120 | 10k, 100k | 0.0145 | 139.2 | 17.1 | 1.24 | 94.12 |
| `R10_TinyRange_5m__TP06_OneToMany` | TP06 | 32 | 7200 | 30, 60 | 10k, 100k | 0.8340 | 7475.7 | 29.7 | 0.08 | 94.12 |
| `R10_TinyRange_5m__TP07_BurstWindow` | TP07 | 32 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 7215.5 | 30.0 | 0.00 | 94.12 |
| `R10_TinyRange_5m__TP08_HubTarget` | TP08 | 32 | 7200 | 30, 60 | 50k, 150k | 0.7742 | 7189.1 | 78.4 | 45.56 | 94.12 |
| `R10_TinyRange_5m__TP09_Bimodal` | TP09 | 32 | 7200 | 60, 120 | 10k, 50k | 0.5845 | 7693.4 | 79.6 | 40.67 | 94.12 |
| `R10_TinyRange_5m__TP10_Storm` | TP10 | 32 | 60 | 5, 10 | 100k, 500k | 0.2047 | 1983.4 | 25.7 | 5.97 | 94.12 |
| `R10_TinyRange_5m__TP11_ManyToOne` | TP11 | 32 | 7200 | 30, 60 | 10k, 100k | 0.7320 | 6761.7 | 35.7 | 0.66 | 94.12 |
| `R10_TinyRange_5m__TP12_GroupToGroup` | TP12 | 32 | 7200 | 60, 120 | 50k, 150k | 0.8793 | 6551.9 | 28.9 | 0.00 | 94.12 |

### Spatial heatmaps

**TP01 — Baseline**

![R10_TinyRange_5m__TP01_Baseline](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP01_Baseline.png)

**TP02 — LowLoad**

![R10_TinyRange_5m__TP02_LowLoad](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP02_LowLoad.png)

**TP03 — ManySmall**

![R10_TinyRange_5m__TP03_ManySmall](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP03_ManySmall.png)

**TP04 — FewLarge**

![R10_TinyRange_5m__TP04_FewLarge](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R10_TinyRange_5m__TP05_CriticalTTL](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R10_TinyRange_5m__TP06_OneToMany](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R10_TinyRange_5m__TP07_BurstWindow](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R10_TinyRange_5m__TP08_HubTarget](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP08_HubTarget.png)

**TP09 — Bimodal**

![R10_TinyRange_5m__TP09_Bimodal](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP09_Bimodal.png)

**TP10 — Storm**

![R10_TinyRange_5m__TP10_Storm](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP10_Storm.png)

**TP11 — ManyToOne**

![R10_TinyRange_5m__TP11_ManyToOne](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R10_TinyRange_5m__TP12_GroupToGroup](assets/rural/heatmaps/R10_TinyRange_5m/R10_TinyRange_5m__TP12_GroupToGroup.png)

### Interpretation

Near-zero delivery under most TPs; heatmaps unchanged but routing graph effectively disconnected.

## R11 — Speed Extreme Low {#r11-speed-extreme-low}

Very slow movement on trails.

**Main lever:** Minimal SPMM speed

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 28 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R11_SpeedExtremeLow__TP01_Baseline` | TP01 | 28 | 7200 | 60, 120 | 50k, 150k | 0.9317 | 2437.1 | 26.1 | 0.00 | 96.08 |
| `R11_SpeedExtremeLow__TP02_LowLoad` | TP02 | 28 | 21600 | 300, 600 | 10k, 100k | 0.9271 | 2489.3 | 26.4 | 0.00 | 96.08 |
| `R11_SpeedExtremeLow__TP03_ManySmall` | TP03 | 28 | 7200 | 10, 30 | 1k, 10k | 0.9407 | 2519.0 | 25.9 | 0.00 | 96.08 |
| `R11_SpeedExtremeLow__TP04_FewLarge` | TP04 | 28 | 14400 | 180, 300 | 500k, 2M | 0.5810 | 2870.6 | 430.2 | 244.15 | 96.08 |
| `R11_SpeedExtremeLow__TP05_CriticalTTL` | TP05 | 28 | 5 | 60, 120 | 10k, 100k | 0.0435 | 125.8 | 20.3 | 1.88 | 96.08 |
| `R11_SpeedExtremeLow__TP06_OneToMany` | TP06 | 28 | 7200 | 30, 60 | 10k, 100k | 0.9402 | 2323.1 | 34.7 | 8.44 | 96.08 |
| `R11_SpeedExtremeLow__TP07_BurstWindow` | TP07 | 28 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 2756.1 | 26.0 | 0.00 | 96.08 |
| `R11_SpeedExtremeLow__TP08_HubTarget` | TP08 | 28 | 7200 | 30, 60 | 50k, 150k | 0.7268 | 2744.8 | 341.2 | 234.95 | 96.08 |
| `R11_SpeedExtremeLow__TP09_Bimodal` | TP09 | 28 | 7200 | 60, 120 | 10k, 50k | 0.7678 | 2953.5 | 371.1 | 271.86 | 96.08 |
| `R11_SpeedExtremeLow__TP10_Storm` | TP10 | 28 | 60 | 5, 10 | 100k, 500k | 0.5996 | 1835.0 | 43.3 | 26.42 | 96.08 |
| `R11_SpeedExtremeLow__TP11_ManyToOne` | TP11 | 28 | 7200 | 30, 60 | 10k, 100k | 0.9464 | 2497.3 | 41.5 | 15.49 | 96.08 |
| `R11_SpeedExtremeLow__TP12_GroupToGroup` | TP12 | 28 | 7200 | 60, 120 | 50k, 150k | 0.9407 | 2446.9 | 26.0 | 0.00 | 96.08 |

### Spatial heatmaps

**TP01 — Baseline**

![R11_SpeedExtremeLow__TP01_Baseline](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP01_Baseline.png)

**TP02 — LowLoad**

![R11_SpeedExtremeLow__TP02_LowLoad](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP02_LowLoad.png)

**TP03 — ManySmall**

![R11_SpeedExtremeLow__TP03_ManySmall](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP03_ManySmall.png)

**TP04 — FewLarge**

![R11_SpeedExtremeLow__TP04_FewLarge](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R11_SpeedExtremeLow__TP05_CriticalTTL](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R11_SpeedExtremeLow__TP06_OneToMany](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R11_SpeedExtremeLow__TP07_BurstWindow](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R11_SpeedExtremeLow__TP08_HubTarget](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP08_HubTarget.png)

**TP09 — Bimodal**

![R11_SpeedExtremeLow__TP09_Bimodal](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP09_Bimodal.png)

**TP10 — Storm**

![R11_SpeedExtremeLow__TP10_Storm](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP10_Storm.png)

**TP11 — ManyToOne**

![R11_SpeedExtremeLow__TP11_ManyToOne](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R11_SpeedExtremeLow__TP12_GroupToGroup](assets/rural/heatmaps/R11_SpeedExtremeLow/R11_SpeedExtremeLow__TP12_GroupToGroup.png)

### Interpretation

Low coverage growth over sim time; latency grows when contacts occur.

## R12 — Speed Extreme High {#r12-speed-extreme-high}

Very fast movement along trails.

**Main lever:** High SPMM speed

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 40 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `R12_SpeedExtremeHigh__TP01_Baseline` | TP01 | 40 | 7200 | 60, 120 | 50k, 150k | 0.9958 | 176.6 | 38.0 | 0.00 | 98.91 |
| `R12_SpeedExtremeHigh__TP02_LowLoad` | TP02 | 40 | 21600 | 300, 600 | 10k, 100k | 0.9896 | 191.7 | 38.1 | 0.00 | 98.26 |
| `R12_SpeedExtremeHigh__TP03_ManySmall` | TP03 | 40 | 7200 | 10, 30 | 1k, 10k | 0.9951 | 183.9 | 38.0 | 0.00 | 99.13 |
| `R12_SpeedExtremeHigh__TP04_FewLarge` | TP04 | 40 | 14400 | 180, 300 | 500k, 2M | 0.8156 | 674.6 | 312.8 | 245.12 | 99.35 |
| `R12_SpeedExtremeHigh__TP05_CriticalTTL` | TP05 | 40 | 5 | 60, 120 | 10k, 100k | 0.8067 | 141.5 | 34.0 | 28.35 | 98.91 |
| `R12_SpeedExtremeHigh__TP06_OneToMany` | TP06 | 40 | 7200 | 30, 60 | 10k, 100k | 0.9887 | 194.2 | 64.2 | 27.66 | 99.35 |
| `R12_SpeedExtremeHigh__TP07_BurstWindow` | TP07 | 40 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 194.8 | 38.0 | 0.00 | 99.35 |
| `R12_SpeedExtremeHigh__TP08_HubTarget` | TP08 | 40 | 7200 | 30, 60 | 50k, 150k | 0.9691 | 323.3 | 275.9 | 248.11 | 99.35 |
| `R12_SpeedExtremeHigh__TP09_Bimodal` | TP09 | 40 | 7200 | 60, 120 | 10k, 50k | 0.9251 | 614.6 | 257.7 | 212.22 | 99.13 |
| `R12_SpeedExtremeHigh__TP10_Storm` | TP10 | 40 | 60 | 5, 10 | 100k, 500k | 0.9643 | 520.4 | 36.4 | 35.13 | 99.13 |
| `R12_SpeedExtremeHigh__TP11_ManyToOne` | TP11 | 40 | 7200 | 30, 60 | 10k, 100k | 0.9876 | 190.8 | 74.8 | 39.03 | 99.35 |
| `R12_SpeedExtremeHigh__TP12_GroupToGroup` | TP12 | 40 | 7200 | 60, 120 | 50k, 150k | 0.9939 | 189.8 | 38.1 | 0.00 | 99.35 |

### Spatial heatmaps

**TP01 — Baseline**

![R12_SpeedExtremeHigh__TP01_Baseline](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP01_Baseline.png)

**TP02 — LowLoad**

![R12_SpeedExtremeHigh__TP02_LowLoad](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP02_LowLoad.png)

**TP03 — ManySmall**

![R12_SpeedExtremeHigh__TP03_ManySmall](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP03_ManySmall.png)

**TP04 — FewLarge**

![R12_SpeedExtremeHigh__TP04_FewLarge](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![R12_SpeedExtremeHigh__TP05_CriticalTTL](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![R12_SpeedExtremeHigh__TP06_OneToMany](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP06_OneToMany.png)

**TP07 — BurstWindow**

![R12_SpeedExtremeHigh__TP07_BurstWindow](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP07_BurstWindow.png)

**TP08 — HubTarget**

![R12_SpeedExtremeHigh__TP08_HubTarget](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP08_HubTarget.png)

**TP09 — Bimodal**

![R12_SpeedExtremeHigh__TP09_Bimodal](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP09_Bimodal.png)

**TP10 — Storm**

![R12_SpeedExtremeHigh__TP10_Storm](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP10_Storm.png)

**TP11 — ManyToOne**

![R12_SpeedExtremeHigh__TP11_ManyToOne](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![R12_SpeedExtremeHigh__TP12_GroupToGroup](assets/rural/heatmaps/R12_SpeedExtremeHigh/R12_SpeedExtremeHigh__TP12_GroupToGroup.png)

### Interpretation

Broader spatial sampling along trails vs R11; contacts more frequent but still sparse globally.

## Validation status

```bash
python3 scenarios/setup/regenerate_family_routes.py --map NuuksioSparseTrails --apply --install
```

Report: `scenarios/analysis/reports/maps/NuuksioSparseTrails_final_decision.md`  
  
QA figure (wiki): [validation](assets/rural/NuuksioSparseTrails_validation.png)

## Notes for the paper

The rural family uses a sparse OSM trail map to represent **challenging DTN conditions** with infrequent contacts. Low KPIs should be interpreted as structural properties of sparse mobility, not misconfiguration.

## Corpus size

12 base × 12 TP = **144** corpus settings in `corpus_v1/04_rural/` (plus 12 base files in `base_scenarios/04_rural/`).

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
  --settings scenarios/corpus_v1/04_rural/R1_Rural_SparseSPMM__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 04_rural \
  --zoom-mode roads
```

**Regenerate this wiki page:** `venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 04_rural`

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](08-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
